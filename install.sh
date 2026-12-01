#!/bin/bash
set -euo pipefail
export LC_ALL=C

release='https://github.com/zainm01800/zeno-next/releases/latest/download'
asset='Zeno-Next-macOS-arm64.zip'
bundle='Zeno Next.app'
bundle_id='app.zeno.desktop.next'

fail() { printf '%s\n' "$*" >&2; exit 1; }

[[ "$(uname -s)" == Darwin && "$(uname -m)" == arm64 ]] ||
  fail 'Zeno Next requires macOS on Apple silicon.'
macos="$(sw_vers -productVersion)"
[[ "$macos" =~ ^[0-9]+\. && "${macos%%.*}" -ge 13 ]] || fail 'Zeno Next requires macOS 13 or later.'

temp="$(mktemp -d "${TMPDIR:-/tmp}/zeno-next-download.XXXXXXXX")"
stage=''
target="$HOME/Applications/$bundle"
cleanup() {
  if [[ -n "$stage" ]]; then
    if [[ -d "$stage/previous.app" && ! -e "$target" ]]; then
      mv "$stage/previous.app" "$target" || {
        printf 'The previous app is at %s\n' "$stage/previous.app" >&2
        return
      }
    fi
    rm -rf -- "$stage"
  fi
  rm -rf -- "$temp"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

fetch() {
  /usr/bin/curl --proto '=https' --proto-redir '=https' --tlsv1.2 \
    --fail --silent --show-error --location --retry 2 --connect-timeout 15 "$@"
}

printf 'Checking for a signed Zeno Next release…\n'
fetch "$release/$asset.sha256" --output "$temp/checksum" ||
  fail 'No signed release could be downloaded. Check the Releases page and try again.'
read -r expected unused < "$temp/checksum"
[[ "$expected" =~ ^[[:xdigit:]]{64}$ ]] || fail 'The release checksum is invalid.'

printf 'Downloading Zeno Next…\n'
fetch "$release/$asset" --output "$temp/$asset"
actual="$(/usr/bin/shasum -a 256 "$temp/$asset")"
[[ "${actual%% *}" == "$expected" ]] || fail 'The downloaded archive did not match the release checksum.'

# Only extract the expected bundle. A release must have passed the Apple checks below.
/usr/bin/unzip -Z1 "$temp/$asset" > "$temp/entries"
while IFS= read -r entry; do
  [[ "$entry" == "$bundle/"* && "/$entry/" != *'/../'* ]] || fail 'Unexpected file in the release archive.'
done < "$temp/entries"
/usr/bin/ditto -x -k "$temp/$asset" "$temp"
candidate="$temp/$bundle"
[[ -d "$candidate" && ! -L "$candidate" ]] || fail 'The Zeno Next app is missing from the archive.'

id_of() { /usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$1/Contents/Info.plist"; }
[[ "$(id_of "$candidate")" == "$bundle_id" ]] || fail 'The downloaded app has the wrong identifier.'
/usr/bin/codesign --verify --deep --strict "$candidate" || fail 'The app signature is invalid.'
assessment="$(/usr/sbin/spctl --assess --type execute --verbose=4 "$candidate" 2>&1)" ||
  fail 'macOS could not verify this release with Gatekeeper.'
[[ "$assessment" == *'source=Notarized Developer ID'* ]] ||
  fail 'This release is missing Apple notarization.'

if /usr/bin/pgrep -x 'Zeno Next' >/dev/null; then
  fail 'Quit Zeno Next before installing or updating it.'
fi
if [[ -e "$target" || -L "$target" ]]; then
  [[ -d "$target" && ! -L "$target" && "$(id_of "$target")" == "$bundle_id" ]] ||
    fail "An unrelated item is already at $target."
fi

mkdir -p "$HOME/Applications"
stage="$(mktemp -d "$HOME/Applications/.zeno-next-install.XXXXXXXX")"
/usr/bin/ditto "$candidate" "$stage/$bundle"
/usr/bin/codesign --verify --deep --strict "$stage/$bundle"
if [[ -d "$target" ]]; then mv "$target" "$stage/previous.app"; fi
mv "$stage/$bundle" "$target"
printf 'Installed %s\n' "$target"
