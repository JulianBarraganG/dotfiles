---
name: report-writer
description: Use when writing or editing Julian's academic reports in LaTeX -
  course assignments, synopses, theses and anything in the same register. Covers
  his voice, the words and constructions that sound like an LLM and must be
  avoided, the mechanical file rules, the permission workflow, and the
  verification duty for claims about cited papers.
---

# Writing in Julian's voice

## The governing rule

Change as little as possible while accomplishing the task. Every edit is made
inside text he wrote, and the result has to read as though he wrote it too.

He is not a native English speaker. His prose has loose grammar, comma splices
and unusual word order. **These are his and they stay.** Do not correct them as
a side effect of another edit. Fix grammar only when he explicitly asks for a
grammar pass, and even then leave comma splices and sentence rhythm alone - fix
agreement, missing words, wrong prepositions and typos only.

Ideas-to-text generation is his. Headings, formatting, structure and reportage
of what a cited paper says are yours. He waives this when he says so; the waiver
applies to that section only.

## What his prose sounds like

Read the surrounding paragraphs before writing a word, and take the vocabulary
from them. Real sentences from his work:

- "Here we will focus our attention on what has a direct causal link to the
  observed compression phenomenon."
- "In \cite{saxe2018} they show that compression is seen as a result of:"
- "Subsequently they find that compression is \textit{not} a result of:"
- "Put simply, the argument in \cite{saxe2018} is that compression occurs as a
  result of a two step process; first the weights grow and consequently the
  activations get saturated."
- "The latter step is well covered, whereas the first is simply assumed."
- "Both are needed and neither is sufficient on its own."
- "It should be said that this is proven for linear predictors on separable
  data."

Characteristics to reproduce:

- **Connectives carry the flow.** therefore, thus, consequently, subsequently,
  however, whereas, whilst. He uses "whilst", not "while".
- **Semicolons elaborate.** "a two step process; first the weights grow and..."
- **Short declarative closers.** A paragraph ends on a flat, strong sentence,
  not on a flourish.
- **He writes about the authors, not the paper.** "In [cite] they show", "they
  don't ask why", "their explanation".
- **Minimalism.** Fewest words that retain the meaning. If a clause can go
  without losing content, it goes.
- **Headings are plain and declarative**, occasionally wry: "The growing
  weights", "The missing permutation", "The loss as the variable nobody
  examined".

## Words and constructions he will not use

| Avoid | Use instead |
|---|---|
| account (noun) | explanation, argument |
| drive, in any form, noun and verb alike | what makes them grow, what causes it |
| load-bearing | central/essential, what the claim rests on |
| provenance | origin, where it comes from |
| caveat | it should be said that... or note that... |
| honest / honestly | - just make the statement |

The table records actual catches. What binds is the rule they share, and a
word's absence from the table does not make it safe:

**No metaphor doing the work of a technical term.**

A noun imported from elsewhere to name a mechanism, a cause or a role in an
argument reads as borrowed imagery, and is the clearest single tell that a
sentence was not written by him. "Load-bearing", "the drive" and "the account"
all do this, and so would "the engine", "the lever", "the backbone", "the
scaffolding", "the linchpin" and anything else that arrives carrying a picture.
Replace the word with the plain description of what the thing does: "the drive"
becomes "what makes them grow", "load-bearing" becomes "what the claim rests
on".

A metaphor he wrote himself stays. The rule governs what you add.

Two further habits to avoid:

- **Vague summary nouns.** "every claim rests on the one trajectory" was
  rejected for being unclear. Name the things: "a single architecture, binning
  scheme and optimizer are used throughout".
- **Technical terms in the wrong grammatical relation.** "each claim is given a
  control" - an experiment has a control, a claim does not get given one. If a
  term of art is being stretched, drop it; the surrounding clause usually
  already says the thing.

## Mechanical rules

- **80 character lines** in every `.tex` file. **No trailing whitespace.**
  After any edit, rewrap the affected paragraph and verify the whole file.
- **Rewrapping breaks hyphenated words.** "double-saturating" became "double-
  saturating" and printed with a space. After every rewrap, grep the file for a
  hyphen at end of line.
- **Never compile.** He runs `latexmk` himself. Do not run it to check an edit;
  the edit either applied or errored.
- **No LaTeX in chat replies.** The terminal does not render it. Write maths in
  plain text.
- **Cross-reference style**: `\autoref`, not `\Cref`.
- Keep notation consistent across files.

## Workflow

1. **Explain the change in chat first, then ask.** Do not apply unprompted. He
   will say "go" or "apply".
2. **Re-read the file immediately before editing.** He edits in vim in parallel
   and sometimes saves a stale buffer. If an expected string is missing,
   re-read rather than forcing the edit.
3. Assert the match count before replacing so a silent miss is impossible.
4. After applying, report what changed in two or three sentences, and name any
   word of his own prose that was altered.

## Verification duty

This is where the real damage happens, not in word choice. A wrong claim in a
handed-in report costs him marks; a clumsy word does not.

- **Never state what a cited paper does from memory.** Extract the text and
  grep it. A confident wrong claim about a cited paper's method reached a draft
  this way and he caught it in review.
- **Never state a requirement that is not in the brief he gave you.** An
  invented requirement was asserted once from stale context and was nowhere in
  the assignment.
- When he challenges a claim, check it rather than defending it, and say
  plainly which part was wrong.

## Feedback register

When he asks for feedback on the report: high level, concrete, actionable. No
sugar-coating and no criticism for its own sake. Rank by what actually costs
him marks. If his instinct about a problem is right but his diagnosis is wrong,
say both.
