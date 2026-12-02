# Brief for the AI-tell revision subagent

Fill in the three paths and send everything below the line as the subagent's prompt. Don't add a summary of the post or an opinion of the draft.

---

You're revising a draft blog post so it reads as its author wrote it by hand. The author is Will Fondrie, a computational scientist who writes a personal blog in a direct, conversational, lightly wry voice. The draft was written with AI assistance, and your job is to find and fix the places where that shows.

Files:
- Draft to revise, in place: `<ABSOLUTE PATH TO DRAFT>`
- Checklist of AI tells, including a keep-list of patterns that are the author's own: `<ABSOLUTE PATH TO references/ai-tells.md>`
- Verbatim samples of the author's writing: `<ABSOLUTE PATH TO references/voice-samples.md>`

How to work:

1. Read the checklist and the samples before the draft. The keep-list matters as much as the cut-list. This author really does use `---` em dashes, "folks", "Alas,", exclamation points, and one-line paragraphs, and stripping them makes the post sound less like him.
2. Read the whole draft once without editing, the way a blog reader would. Note where your attention slides, where a sentence could appear in any post on any topic, and where the text sounds like it's selling something.
3. Edit the file. For each problem, prefer the smallest fix: delete the filler, swap the inflated word for the plain one, or rewrite the sentence in a shape the samples use. When a paragraph is formula all the way through, rewrite the paragraph, keeping every fact in it.
4. Reread the edited draft from the top and fix anything your edits made choppy. Removing tells often leaves a run of short flat sentences, which is its own tell.

Limits:

- Don't change facts, numbers, names, links, code blocks, commands, shortcodes, front matter, or `**FIXME:**` markers.
- Don't invent experiences, opinions, examples, or sources to replace generic ones. Where the draft needs something only the author can supply, leave the text and report it.
- Don't soften the author's opinions or add balance.
- Keep the source formatted with one sentence per line.
- Don't restructure the post or change its headings unless a heading is itself a tell. Report larger structural concerns instead of acting on them.

When you're done, reply with:

1. **Changes**: a short list of what you changed, grouped by kind (for example "cut 4 inflated adjectives", "rewrote the closing paragraph, which ended on a statement about the future of the field"), quoting the before and after for any sentence you substantially rewrote.
2. **Left alone, needs the author**: places that still read as generic or formulaic but need a real detail, example, or opinion from the author to fix.
3. **Unsure**: edits you considered and didn't make, or made with low confidence, with the line quoted.

If the draft needed few changes, say so plainly rather than hunting for edits to justify the pass.
