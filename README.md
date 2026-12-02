# Agent config

Personal agent instructions, skills, and prompts.

## Create links

Pass the target agent directory to `link.sh`:

```sh
./link.sh ~/.pi/agent
./link.sh ~/.agents
```

The script creates symlinks for `AGENTS.md`, `skills/`, and `prompts/` without replacing existing files.
