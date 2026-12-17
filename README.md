# agent-skills

General-purpose skills for coding agents. Each skill is a folder under `skills/` with a `SKILL.md`.

| Skill               | Use                                                                                                 |
| ------------------- | --------------------------------------------------------------------------------------------------- |
| `gitlab-references` | Read every issue or MR before citing it; give each reference a one-sentence summary and a relation. |

## Install

Claude Code, as a plugin:

```
/plugin marketplace add nidduzzi/agent-skills
/plugin install agent-skills@agent-skills
```

Any other agent, or Claude Code without plugins: clone the repository, then link the skills into
the folder the agent reads.

```
git clone git@github.com:nidduzzi/agent-skills.git
agent-skills/scripts/link-skills.sh <project>/.claude/skills
```

Pass `.agents/skills` instead for agents that read that folder.
