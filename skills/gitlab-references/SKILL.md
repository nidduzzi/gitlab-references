---
name: gitlab-references
description: Use whenever you read, write, link or comment on GitLab (or GitHub) issues and merge requests. Every `#123` or `!456` you write must be read first and carry a one-sentence summary and a stated relation, so a reference never points at unrelated work.
---

# Issue and MR references: read before you cite, summarise when you cite

A bare `#123` or `!456` is only a number. Models guess these from memory, from "mentioned in"
system notes, and from titles skimmed in a list, and they are often wrong. A reader who trusts the
number opens unrelated work.

## Rules

1. **Never write a reference you have not read.** Fetch the item and read its description before
   you cite it. A title in a list is not reading it.
1. **Every reference carries a one-sentence summary, in your own words, next to the number.**
   Write `#719 (a call-less lap forces a tool the run has withdrawn)`, not `#719`. If you cannot
   summarise it in one sentence, you have not understood it, so do not cite it.
1. **Say what the relation is.** One of: closes, fixes part of, same mechanism as, found while
   working on, caused by, blocks, mentioned only. A reference with no stated relation is noise.
1. **"Mentioned in" is not a relation.** The system note "mentioned in merge request !N" only
   means the number appeared somewhere in the text. Check what the text says about it before you
   treat it as related or as a fix.
1. **A merge request fixes an issue only if its own description says so** ("closes #N") or its
   diff does. Check state too: `merged`, `opened` and `closed` mean different things for what you
   claim. An open MR is "fixes, waiting on merge", never "fixed".
1. **Say which project.** `#N` and `!N` mean the current project. For another project write the
   full path, for example `group/other-project!404`. Projects reuse numbers.
1. **A claim about the main branch carries the date and what you read.** Write "read
   `app/main.py` on 2026-12-17, no exception handler", not "still broken".
1. **Say what you did not check.** If you linked an item without reading the other side, or did
   not reproduce a defect, say so in the same note.

## Checking a reference

| Reference           | Read                                  | Confirm                                               |
| ------------------- | ------------------------------------- | ----------------------------------------------------- |
| `#N`                | description, state, labels, milestone | the problem is the one you mean; open or closed       |
| `!N`                | description, state, target branch     | what it changes, "closes #M" lines, merged or open    |
| "mentioned in" note | the text around the number            | what it says about the number                         |
| commit hash         | `git show --stat <hash>`              | it is on the main branch (`git branch -r --contains`) |

## Writing the note

Posted text is read by other people, so write it as plain prose.

- One short paragraph per reference: number, one-sentence summary, relation.
- Say in the note that an AI agent wrote it, in the form your team uses.
- Do not start a line with a slash; GitLab treats it as a quick action.
- Create a link between work items only for a relation you verified. A reader who did not know
  the link was a guess will trust it.

## Before you post, self-check

For each `#` and `!` in the text: did I read it this session, does it have a summary, and is the
relation stated? Delete any reference that fails.
