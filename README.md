# gitlab-references

A skill for coding agents that work with GitLab issues and merge requests. It stops the agent from
citing work it has not read.

Agents guess `#123` and `!456` from memory, from "mentioned in" system notes and from titles in a
list, and often point at unrelated work. The skill makes the agent:

- read every issue or MR before citing it;
- write each reference with a one-sentence summary and a stated relation (closes, same mechanism,
  found while working on);
- treat a "mentioned in" note as no relation;
- call an open MR "waiting on merge", never "fixed";
- date every claim about the main branch and say what it did not check.

The skill is `skills/gitlab-references/SKILL.md`.

## Install

Claude Code, as a plugin:

```
/plugin marketplace add nidduzzi/gitlab-references
/plugin install gitlab-references@gitlab-references
```

Any other agent, or Claude Code without plugins: clone the repository, then link the skill into the
folder the agent reads.

```
git clone git@github.com:nidduzzi/gitlab-references.git
gitlab-references/scripts/link-skills.sh <project>/.claude/skills
```

Pass `.agents/skills` instead for agents that read that folder.
