# Get started with Zeno Next

[Back to Zeno Next](../README.md) · [Feature tour](feature-tour.md)

## First launch

Zeno Next Preview 2 runs on an **Apple silicon Mac** with **macOS 13 or later**. Check **Apple menu → About This Mac** if you’re unsure which chip or macOS version you have.

1. [Download Zeno Next for Mac](https://github.com/zainm01800/zeno-next/releases/download/v3.0.0-preview.2/Zeno-Next-macOS-arm64.zip).
2. Double-click the ZIP in **Downloads**, then drag **Zeno Next** into **Applications**.
3. Open the app from **Applications**. Choose **Explore Zeno** or **Connect a model**.

If macOS reports that the developer can’t be verified, go to **System Settings → Privacy & Security** after the first launch attempt. If **Open Anyway** appears and you trust this copy, select it and follow the Mac’s prompt. This is an exception for the app. [Apple’s first-launch guidance](https://support.apple.com/en-gb/102445)

![Welcome screen with choices to connect a model or explore Zeno](../screenshots/welcome.png)

## Choose a model

From Welcome, choose **Connect a model**. You can return later through **Settings → Models and accounts → API and local models**.

| What you want | Where to start |
| --- | --- |
| Free cloud chat | Choose **Connect OpenRouter**, finish signing in in your browser, then open **Free · Auto** in the chat model picker. Provider availability and rate limits apply. |
| Chat on your Mac | Choose **Find models on this Mac**. On supported Macs that have Apple Intelligence enabled and macOS 26 or later, select **Add to Zeno** when it appears. You can also connect a compatible model you already run in Ollama or LM Studio. |
| An existing API account | Choose **Use an API key** and select your provider. The provider manages billing. |

Model and tool support vary by connection. Cloud providers receive the prompts and other material used for requests routed to them. On-device chat is a good starting point for short questions, rewrites and summaries.

## Try something in your first five minutes

- **Without a model**, open **Files → New note** and write a quick checklist. Or open **Jobs → Automations → New automation → New reminder** and pick a time.
- **With a model**, start a chat and ask, “Turn these rough notes into a short action list with owners and deadlines.” Paste your notes into the same message.
- **For repeat work**, open **Jobs** and describe what you want to get back. Try “Compare the venue quotes I attach. Include price, capacity and anything I should confirm.” Review the plan before you run it.

## Update to a new version

1. Quit Zeno Next.
2. Open [GitHub Releases](https://github.com/zainm01800/zeno-next/releases), download the newest preview ZIP and unzip it.
3. Drag the new **Zeno Next** into **Applications** and choose **Replace**, then reopen it.

Your chats, settings and saved tools live in a separate profile on your Mac. Replacing the app keeps that profile. macOS may ask you to approve the new preview on its first launch.

## If you get stuck

- **The app won’t open.** Check **About This Mac** for the chip and macOS version, then check **Privacy & Security** after trying to open it.
- **The browser sign-in finished, but I can’t see a model.** Return to **API and local models** and check whether the provider shows as connected. Then open the model picker in Chat. Use **Connection check** if it still doesn’t appear.
- **A free model is busy.** Try Free · Auto again later or choose another connection. A provider’s free limits still apply.
