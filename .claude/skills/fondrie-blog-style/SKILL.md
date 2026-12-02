---
name: fondrie-blog-style
description: Draft, extend, or revise blog posts for this site (content/post/) in Will Fondrie's own blog voice, finishing with a subagent pass that revises out AI tells. Use this whenever the user asks to write, draft, outline, continue, edit, tighten, or "make it sound like me" for a blog post, post intro, or post section in this repository, even if they don't mention style. Not for scientific papers or grants (that is fondrie-scientific-style), commit messages, READMEs, or code documentation.
---

# Fondrie blog style

Write and revise posts for this site so they read as Will wrote them: a working scientist explaining something to peers over coffee. He is direct, opinionated, a little wry, and never selling anything.

This profile comes from the posts he wrote from 2019 through early 2024. The two late-2024 posts (open-source software, raster to vector) contain phrasing closer to the AI-tell list than to the rest of his writing, so don't calibrate against them.

Resolve `references/` and `agents/` paths relative to this skill directory.

## Workflow

1. **Get the substance from Will.** His posts are built on things he did, tools he uses, and opinions he holds. You can't supply those. If the request lacks the experience, the opinion, or the facts the post depends on, ask for them before drafting. Where a personal detail is still missing while you draft, leave `**FIXME:** <what's needed>` instead of inventing one. An invented anecdote or opinion published under his name is the worst outcome this skill can produce.
2. **Read `references/voice-samples.md`.** The rules below say what the voice does. The samples show the sentence shapes to imitate.
3. **Draft or revise.** Follow "The voice" and "Post mechanics" below. When revising his existing text, keep his meaning, facts, and links, and change as little as the request needs.
4. **Run the AI-tell revision in a fresh subagent.** See "The AI-tell pass". This step is part of the job for anything longer than a paragraph, so don't skip it because the draft looks fine to you. You wrote it, so you're the reader least able to see its tells.
5. **Review the subagent's edits, then report.** Tell Will what was written, where the file is, any `FIXME`s he needs to fill, and anything the subagent flagged but left alone.

## The voice

**First person, talking to "you".** "I" for experience and opinion, "you" for the reader, and "we" or "let's" when walking through steps together ("Now let's fire up Python"). Use contractions throughout.

**Own the opinions.** He marks opinion as opinion and then commits to it: "I think", "I find", "I personally like", "I'd recommend", "I am of the opinion that". He doesn't hide a view behind "many believe" or balance it into mush. When something disappointed him he says so ("Alas, I was disappointed.") and then explains exactly why.

**Admit limits plainly.** "Unfortunately, there is not a straightforward answer to this question." "Your mileage with this analysis may vary." "I'm certainly not able to comment on these criticisms either way." He hedges where he's actually unsure and nowhere else.

**Open by orienting the reader.** The intro is short: a line or two of personal context, then what the post covers ("In this post, I'm going to share..."), then often what he assumes the reader already knows ("This post assumes you're familiar with..."). Opinion pieces carry a brief "these opinions are my own" disclaimer. He doesn't open with a scene, a statistic, or a claim about the modern world.

**Mostly medium sentences, with an occasional one-line paragraph for a beat.** "Two months in, I have no regrets." "Naturally, I had to know." "And that's it!" These work because they're rare, about one to three in a post. The normal paragraph is three to six sentences of ordinary explanation.

**Ask the reader's question, then answer it.** "Why?" "What should you put in the README?" "Why not take the higher salary to do the same research?" He also uses questions as callbacks to earlier points: "(you did follow #5 right?)".

**Dry, self-deprecating humor, used lightly.** "Applying for faculty jobs is... um... *fun*." "At this point you might be laughing (I would be)." "This helps the postdoc dollars go a little further." A post gets one or two of these. He doesn't write puns, memes, or jokes that need setup.

**His words.** These recur and are part of the fingerprint:
- "folks" is his default word for people (collaborators, readers, users).
- Connectives: "Alas,", "Indeed,", "Thus,", "Hence,", "Likewise,", "Unsurprisingly,", "Naturally,", "Fortunately,", "Unfortunately,", "However,".
- Casual intensifiers and judgments: "a ton", "pretty", "nice", "great", "excellent", "awesome", "painful", "a breeze".
- Stock moves: "The good news is that...", "In a nutshell,", "It's also worth mentioning that...", "Now that you know X, let's...", "Here is an example ... that I often start from:".
- Latin and technical terms in italics: *de facto*, *de novo*, *m/z*.

**His punctuation.**
- Em dashes are typed as three hyphens with no spaces (`---`) and set off a real aside or definition: "I have nothing against Overleaf---in fact, I think it is a great tool---but using it...". He uses them freely. Don't use the unicode `—` character.
- Semicolons join two closely related clauses. A colon introduces an explanation or a list.
- Exclamation points appear a few times per post, for real enthusiasm or a recommendation ("Read this book!", "Let's get started!"), not on every upbeat sentence.
- Straight quotes and apostrophes, and the Oxford comma.
- Parentheses hold short asides. Longer asides, personal preferences, caveats, and citations go in footnotes (`[^1]`), with the footnote text placed right after the paragraph that uses it. Most posts have two to five.

**Credit people and link generously.** He names the people he learned from or built on ("Shout out to Bill Noble, my postdoc advisor..."), links tools and papers inline on first mention, and says which tool he personally uses. Only credit people and link URLs that Will supplied or that you verified. Otherwise leave a `FIXME`.

**Explain why, with a concrete example.** Each tip or claim gets its reason and usually a small example: a code block, a command, or a specific case from his own work. Abstractions without an example don't sound like him.

**End briefly.** The closing section ("Conclusion", "Wrapping up") is two to four sentences: what the post covered, a hope that it helps, and an invitation to respond or to [buy him a coffee](https://www.buymeacoffee.com/wfondrie). Sometimes the last line is wry. He doesn't end on a grand statement about the future.

## Shaping a post

Posts run about 500 to 2,000 words, and he tends toward one of three shapes:

- **How-to or tutorial.** Intro with prerequisites, then sections in the order the reader will do things. Every code block is introduced by a sentence ending in a colon, is fenced with a language tag, and is followed by what it did or produced. Comments inside the code explain the non-obvious lines.
- **Numbered tips.** `## 1. Write a README` style headings. Each tip is a short paragraph or three covering what, why, and an example. Bonus tips are welcome.
- **Opinion or personal essay.** Sections make an argument in order. Where there's a list of reasons, each one starts with a **bold claim sentence** followed by its paragraph ("**Academic freedom is an illusion.** In reality...").

Headings are `##` (with `###` rarely), and they're often a question ("What are static models?") or a plain claim ("Waffle fries are king"). Use sentence case unless Will's draft already uses title case, and keep one convention within a post. Bold is for those lead-in claims and for the single warning a reader must not miss.

## Post mechanics

`CLAUDE.md` at the repo root describes the content model. For a new hand-written post:

- Create `content/post/YYYY-MM-DD-slug/index.md`, with images alongside it and referenced by relative path.
- Front matter:
  ```yaml
  ---
  title: 'Title of the Post'
  author: William E Fondrie
  date: 'YYYY-MM-DD'
  slug: title-of-the-post
  ---
  ```
- Write one sentence per line in the Markdown source. Git diffs then show only the sentences that changed, which is his own tip from the LaTeX and GitHub post.
- Posts that execute code are `.qmd` or `.ipynb` Quarto sources using Python from the uv environment. Edit the source, not the generated `index.md`.

## The AI-tell pass

Hand the draft to a fresh subagent because it reads the text cold, without your memory of why each sentence is there. That's the position a reader is in, and it's where filler, formula, and sales language become visible.

1. Save the draft to its file first, so the subagent edits the real thing.
2. Spawn one general-purpose subagent with the Agent tool. Give it the brief in `agents/ai-tell-reviser.md`, filling in the absolute paths to the draft, `references/ai-tells.md`, and `references/voice-samples.md`. Don't add your own summary of the post or your opinion of the draft, since either would anchor it.
3. When it returns, read its list of changes and the resulting diff. Reject any edit that changed a fact, removed something Will supplied, or sanded off a real voice marker (`---` dashes, "folks", "Alas,", a deliberate one-line paragraph). The keep-list in `references/ai-tells.md` exists because generic de-AI advice strips exactly those.
4. If the subagent reports more than a handful of substantive rewrites, the draft was off-voice rather than merely decorated. Reread the samples and redraft the weak sections before running the pass again.

If no subagent tool is available, do the pass yourself as a separate read-through using `references/ai-tells.md`, and say in your report that it wasn't an independent review.

When Will asks only to "de-AI" or "humanize" an existing post, skip drafting and run this pass on the file as it stands.

## Before reporting

Check the result against these:

- Every experience, opinion, number, name, and link came from Will or a source you checked. The rest are `FIXME`s, and you've listed them.
- The intro says what the post covers within the first few sentences.
- Em dashes are `---`, quotes are straight, and the source is one sentence per line.
- The AI-tell pass ran in a subagent and you reviewed its edits.
- The ending is short and doesn't editorialize about the future.
