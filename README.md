<img src="docs/img/icon.png" width="72" alt="">

# Fovea

A Mac video player for lectures, with Claude Code built in. Stop the video and ask about what is on screen. Claude already has the timestamp, the subtitles around it and the PDF page you have open.

[Download for Mac](https://github.com/triquang26/fovea/releases/latest/download/Fovea.dmg) (41 MB, macOS 13 or later, Apple silicon) or see the [website](https://triquang26.github.io/fovea/), where the recordings are sharper.

> Why does every column have to add up to b? Show me on the picture, with the middle column.

![Claude boxes the middle column in the paused video, circles its total and explains it in the chat](docs/img/ask.webp)

The box, the circle and the pink labels are Claude's. They come back whenever the video reaches 4:44, and the video file stays as it was. The recordings here are real sessions with the waiting cut out.

## How Claude is connected

The chat runs the `claude` program on your Mac with your login. Your skills, MCP servers and `CLAUDE.md` work, and there is no API key to set up. `⌘J` opens it beside the video, and you can switch it to the normal terminal. If you have more than one Claude account, add them in Settings and choose one per chat.

A hook adds the context to every message:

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

## More examples

> Don't trust the video. Compute the cost of the plan on screen in Python, then find the best plan. Is its 2.1 right?

![Claude runs Python and confirms 4.3 and 2.1](docs/img/check.webp)

It is. The plan on screen costs 4.3. Claude computed all 14 corners of the problem, found one at 2.1, and gave a separate proof that nothing is cheaper.

> Put this in my notes: the formula with each symbol explained, the numbers you checked, the frame, and one quiz question with a hidden answer.

![Claude writes the formula, the numbers, a frame and a quiz question into the notes](docs/img/note.webp)

The notes are a Markdown file on your Mac. You can type in it while Claude is writing, and Undo removes what Claude wrote.

> Make this scene something I can play with: one web page where I drag rho and the masses. Check it against the video's numbers, then save it next to the video.

![Dragging rho changes how much mass the plan ships](docs/img/play.webp)

This took about five minutes. [Try the page](https://triquang26.github.io/fovea/demo/unbalanced.html).

> I have 15 minutes before a talk on retrieval. Which parts of these five lectures should I watch again? Three lines at most, with lecture and minutes.

![A chat window over the video answers with lectures and minutes](docs/img/chat.webp)

`⌘N` opens this window over whatever is playing. It is separate from the chat that belongs to the video. `Esc` puts it in the sidebar, where Claude goes on working.

## Slash commands

Type `/` in any chat. Your own Claude Code commands and skills are in the same list.

| | |
|---|---|
| `/explain` | explain this moment slowly, with a small example |
| `/mark` | point at it on the picture |
| `/quiz` | ask me questions on this scene, one at a time |
| `/note` | write this moment in my notes |
| `/check` | compute the numbers on screen again in Python |
| `/play` | make a page where I can move the numbers |
| `/paper` | find where the paper says this |
| `/library` | look for this across all my videos |

## Without Claude

![Page 22 of the book open beside the lecture](docs/img/paper.webp)

You can read the PDF next to the video and take notes with formulas, hidden answers and timestamps that play when you click them. Press `A` to draw on the frame. `⌘T` searches titles, scenes and everything said in the subtitles. With a Hugging Face account you can also upload a video and share it by link.

## Install

Open `Fovea.dmg` and drag the app to Applications. It is not registered with Apple, so macOS blocks it the first time. Allow it under System Settings, Privacy & Security, Open Anyway.

Or use Terminal:

```sh
curl -fsSL https://triquang26.github.io/fovea/install.sh | bash
```

Then drop an MP4 or MOV on the window, along with its PDF and subtitles if you have them.

For the Claude parts you need an account that includes Claude Code. Settings (`⌘,`) installs it and signs you in. Claude follows what is said from a subtitle file (SRT or VTT); Fovea does not transcribe. Uploading needs a Hugging Face token with write access.

## Permissions and privacy

In the chat, Claude runs commands and edits files without asking first. Claude Code's own safety check still blocks what looks risky. If you want to approve each step, use the terminal.

Your questions, and what Claude reads to answer them, go to Anthropic through your account. A video leaves your Mac only if you press Upload, and then anyone with the link can watch it. Fovea has no server and collects nothing.

## Keys

| | |
|---|---|
| `⌘N` | new chat over the video |
| `⌘J` | the video's own chat |
| `⌘L` | add this moment to a question |
| `⌘T` | search |
| `Space`, `←` `→` | play, 5 seconds back or forward |
| `[` `]` | previous, next scene |
| `A`, `H` | draw on the frame, hide the drawings |
| `⇧` and drag | cut out part of the video or the PDF to ask about |
| `⌘E`, `⌘S` | show or hide the documents, the sidebar |

## Files

Videos you add are copied to `~/Movies/Fovea`. Notes, chats and settings are in `~/Library/Application Support/Fovea`. To remove Fovea, delete the app and these two folders. A Hugging Face token is stored in Keychain Access as "Fovea Hugging Face".

Third-party parts are listed in `Fovea.app/Contents/Resources/THIRD_PARTY.txt`. Fovea is not affiliated with Anthropic, Google or Hugging Face. The lectures in the recordings were made with another tool, which is not in the download.
