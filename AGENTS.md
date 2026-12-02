## Subagents

- First inspect the task, then split it into independent, non-overlapping files or concerns.
- Use `parallel` for small, focused investigations and `chain` only for real dependencies.
- Give each agent only its bounded scope, one concrete question, and a concise report format (findings, paths/lines, risks, minimal change).
- Avoid concurrent edits to the same files; let one agent synthesize/implement after reconnaissance.
- Keep agent count proportional to the work; do not delegate trivial tasks or duplicate context.
- At the end, ask whether to clean up tabs, panes, or workspaces created for the task; if yes, close only those created by this task.
