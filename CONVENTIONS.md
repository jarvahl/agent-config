# Repository conventions

## Commit messages

Use:

```text
<area>: <imperative summary>
```

Examples:

```text
skills: add commit-planning
prompts: refine commit prompt
agents: add shared instructions
tooling: add link script
docs: document link targets
repo: add initial structure
```

Rules:

- Write commit messages in English.
- Use lowercase area names.
- Use the imperative form: `add`, `update`, `remove`, `fix`.
- Do not add a period at the end.
- Keep the summary concise, preferably under 72 characters.
- Keep each commit focused on one logical change.

Valid areas:

| Area | Use for |
| --- | --- |
| `agents` | `AGENTS.md` and agent instructions |
| `docs` | README and documentation |
| `prompts` | Prompt files |
| `repo` | Repository structure and metadata |
| `skills` | Skills |
| `tooling` | Scripts and supporting tools |
