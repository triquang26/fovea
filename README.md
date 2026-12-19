<img src="docs/img/icon.png" width="72" alt="">

# Fovea

A Mac app that keeps a lecture, its PDF, your notes and your questions in one window, all tied to the second you are watching.

**[Website](https://triquang26.github.io/fovea/)** · **[Download for Mac](https://github.com/triquang26/fovea/releases/latest/download/Fovea.dmg)** (41 MB, macOS 13 or later, Apple silicon)

![A lecture beside typed notes](docs/img/window.webp)

## What it does

- **Notes** beside the video, with formulas, to-do items and links that play a moment.
- **Drawing** on the picture. Marks come back at their moment, and the video file is never changed.
- **The PDF** of the lecture or paper, open next to the video. Cut out a region to ask about it.
- **Search** across titles, scenes and every line of the subtitles.
- **Questions** about what is on screen, answered through your own Claude Code account (optional).
- **Sharing** a video as a link through your own Hugging Face account (optional).

## Install

Open `Fovea.dmg` and drag Fovea to Applications. The app is not yet registered with Apple, so the first time macOS stops it: go to System Settings, Privacy & Security, and click **Open Anyway**.

Or in Terminal:

```sh
curl -fsSL https://triquang26.github.io/fovea/install.sh | bash
```

Then drop an MP4 or MOV on the window. Accounts are in Settings (⌘,).

## Keys

| Key | |
|---|---|
| `Space`, `←` `→`, `[` `]` | play, 5 seconds, previous and next scene |
| `A`, `H` | draw on the picture, hide the drawings |
| `⌘T` | search everything |
| `⌘J`, `⌘L` | open the chat, pin this moment to a question |
| `⇧` and drag | cut out a part of the video or the PDF |
| `⌘E`, `⌘S` | documents, sidebar |

## Where things are

Videos you add are in `~/Movies/Fovea`, notes and settings in `~/Library/Application Support/Fovea`. To remove Fovea, delete the app and these two folders. If you connected Hugging Face, the token is in Keychain Access as "Fovea Hugging Face".

Parts by other people are listed in `Fovea.app/Contents/Resources/THIRD_PARTY.txt`. Fovea is not made or endorsed by Anthropic, Google or Hugging Face.
