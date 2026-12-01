# Zeno Next for macOS

This repository hosts the installer and release downloads for Zeno Next. Zeno Next is a Mac workspace for AI chats, projects, jobs and personal tools.

## Availability

The download will appear under [Releases](https://github.com/zainm01800/zeno-next/releases) once the first signed and notarized build is ready. The installer requires macOS 13 or later on Apple silicon.

## Install from Terminal

Download the installer, then run it.

```sh
installer="$(mktemp -t zeno-next-install)" &&
  curl --proto '=https' -fsSL https://raw.githubusercontent.com/zainm01800/zeno-next/main/install.sh -o "$installer" &&
  /bin/bash "$installer"
```

The installer checks the download hash and Apple notarization before copying the app to Applications in your home folder.

## Getting started

Open Zeno Next and choose **Explore Zeno** to organise files and notes or create local tools without an account. To chat with AI, connect your own OpenRouter account for Free Auto, connect a compatible local model, or add a supported provider API key. Free cloud models have provider rate limits. Local model capabilities vary.
