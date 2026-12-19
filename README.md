<img src="docs/img/icon.png" width="72" alt="">

# Fovea

**Claude Code, inside a video player.** Fovea is a Mac app for studying lectures. Claude sees the second you are at, the scene, the sentence being said and the text you selected in the PDF. It answers by drawing on the picture, writing in your notes and running code.

**[Website](https://triquang26.github.io/fovea/)** · **[Download for Mac](https://github.com/triquang26/fovea/releases/latest/download/Fovea.dmg)** (41 MB, macOS 13 or later, Apple silicon)

![Asked why a column adds up to b, Claude boxes the column in the video and circles its total](docs/img/ask.webp)

> Why does every column have to add up to b? Show me on the picture, with the middle column.

Every recording on this page is a real session on a real lecture. Only the waiting is cut.

## Claude Code native

Fovea does not have its own chatbot. It runs the `claude` program on your Mac, signed in as you.

- **Your setup comes along.** Your skills, MCP servers, `CLAUDE.md`, models and effort levels all work here.
- **No API key.** It uses your Claude account. Add several accounts in Settings and pick one for each chat.
- **Chat or terminal.** `⌘J` opens a chat beside the video. One click turns it into the real Claude Code terminal.
- **It can act.** It reads the subtitles and the PDF, writes files, runs Python, edits your notes and draws on the frame.
- **It keeps working.** Put a chat away and go on watching. The sidebar shows the step it is on and tells you when it is done.

### What Claude gets with each question

You never have to describe where you are. A Claude Code hook adds this to every message:

```
video `from-monge-to-kantorovich` "From Monge to Kantorovich"
At 4:44 (285 s) of 19:16
Scene S04 "Kantorovich: plans instead of maps" (3:58–5:39)
  [4:31] Tables that satisfy these rules are called transport plans, or couplings, …
> [4:42] The total cost multiplies mass by unit cost in every cell and adds everything up.
  [4:49] Shipping in proportion, every warehouse to every factory, always gives a valid plan, …
PDF beside the video: …/Computational Optimal Transport.pdf, page 22 of 209
Text selected in the PDF: "…"
Notes for this video: …/notes/from-monge-to-kantorovich.md
```

So "explain this", "why 0.4?" and "put that in my notes" are complete questions.

## Things people ask it

### Check the video

![Claude computes the cost of the plan on screen in Python and confirms 4.3 and 2.1](docs/img/check.webp)

> Don't trust the video. Compute the cost of the plan on screen in Python, then solve for the best plan and tell me if the video's 2.1 is right.

It read the numbers on the frame, ran the code and went through all 14 corners of the problem. The plan on screen costs 4.3, the best one costs 2.1, and the next best 2.5.

### Write the notes

![Claude writes formulas, checked numbers and two quiz questions into the notes beside the video](docs/img/write.webp)

> Put this in my notes: the formula with each symbol explained, the numbers you just checked, the frame, and two quiz questions with hidden answers.

The notes are one Markdown file that you both edit. You see the changes as they land, and Undo takes them back.

### Turn a scene into something you can move

![Dragging rho changes how much mass the plan ships](docs/img/play.webp)

> Make this scene something I can play with: one web page where I drag rho and the masses. Check it against the video's numbers, then save it next to the video.

It took about five minutes. **[Try the page it made](https://triquang26.github.io/fovea/demo/unbalanced.html).**

### Read the whole course at once

![A table of how the Sinkhorn update changes over five lectures, with the minute of each change](docs/img/library-read.webp)

> Read all five lectures. Where does the Sinkhorn update change, and what is the new formula each time? One table, with the minute.

It read five transcripts, gave the lecture and minute for each change, and said which formula it had worked out itself.

### Ask without leaving the video

![A floating chat opens over the video and answers with lectures and minutes](docs/img/chat.webp)

> I have 15 minutes before a talk on retrieval. Which parts of these five lectures should I watch again? Three lines at most, with lecture and minutes.

`⌘N` opens a chat over whatever you are watching. It is separate from the video's own chat. Press `Esc` to put it away and the answer waits in the sidebar.

### Type `/`

![The slash menu over a video](docs/img/slash.webp)

| | |
|---|---|
| `/explain` | this moment, slowly, with a small example |
| `/mark` | point at it on the picture |
| `/quiz` | questions on this scene, one at a time |
| `/note` | write this moment in my notes |
| `/check` | compute the numbers on screen again |
| `/play` | make a page where I can move the numbers |
| `/paper` | find where the paper says this |
| `/library` | look for this across all my videos |

Below these come your own Claude Code commands and skills.

## The rest of the app

It is also a good place to watch a lecture without Claude.

- **Notes** beside the video, with formulas, to-do items, hidden answers and times that play when you click them.
- **Drawing** on the picture. Press `A` and circle something. It comes back at that moment, and the video file is never changed.
- **The PDF** next to the video. Hold `⇧` and drag to cut out a figure and ask about it.
- **Search** over every title, scene and spoken line.
- **Sharing** a video by link through your own Hugging Face account.

![Page 22 of the book open beside the lecture](docs/img/paper.webp)

## Install

Open `Fovea.dmg` and drag Fovea to Applications. The app is not yet registered with Apple, so macOS stops it the first time. Go to System Settings, Privacy & Security, and click **Open Anyway**.

Or in Terminal:

```sh
curl -fsSL https://triquang26.github.io/fovea/install.sh | bash
```

Then drop an MP4 or MOV on the window, with its PDF and subtitles if you have them. Open Settings (`⌘,`) to install Claude Code and sign in.

| To | You need |
|---|---|
| watch, take notes and draw | nothing else |
| use Claude | a Claude account that includes Claude Code |
| let Claude follow what is said | subtitles for the video (SRT or VTT) |
| share a video by link | a Hugging Face token with write access |

## Good to know

- In the chat, Claude Code runs in auto mode. It does not stop to ask you before it runs a command or edits a file, and Claude Code's own safety check blocks what looks risky. The terminal asks as usual.
- Claude can be wrong. Ask it to show the line of the transcript or to run the numbers.
- Your questions, and what Claude reads to answer them, go to Anthropic through your account. Fovea has no server and collects nothing.
- The lectures in these pictures were made with a separate video engine, which is not part of the download.

## Keys

| Key | |
|---|---|
| `⌘N` | a new chat over the video |
| `⌘J`, `⌘L` | the video's own chat, pin this moment to a question |
| `⌘T` | search everything |
| `Space`, `←` `→`, `[` `]` | play, 5 seconds, previous and next scene |
| `A`, `H` | draw on the picture, hide the drawings |
| `⇧` and drag | cut out a part of the video or the PDF |
| `⌘E`, `⌘S` | documents, sidebar |

## Where things are

Videos you add are in `~/Movies/Fovea`. Notes, chats and settings are in `~/Library/Application Support/Fovea`. To remove Fovea, delete the app and these two folders. If you connected Hugging Face, the token is in Keychain Access as "Fovea Hugging Face".

Parts by other people are listed in `Fovea.app/Contents/Resources/THIRD_PARTY.txt`. Fovea is an independent project. It is not made or endorsed by Anthropic, Google or Hugging Face.
