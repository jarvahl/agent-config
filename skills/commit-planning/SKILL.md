---
name: commit-planning
description: Use when the user asks to plan, organize, or prepare Git commits from current changes. Do not use when the user asks to implement changes without planning a commit, or when they already provide the exact commit title and file list.
---

# Commit planning

Prepare a commit plan without modifying Git state.

## Workflow

1. Treat any text supplied after `/commit` as the requested focus. If no focus is supplied, use the current task.
2. Read `CONVENTIONS.md` if it exists. Then inspect the current branch, upstream, Git status, staged and unstaged changes, relevant untracked files, and recent commits.
3. Use `CONVENTIONS.md` as the primary source for the commit-title convention. Use recent commits as a fallback when no convention is documented.
4. Select only files related to the requested focus. Do not include unrelated staged, unstaged, or untracked files.
5. Check that the selected files form one coherent commit. If they do not, ask one concise clarification question.
6. Do not stage, commit, amend, rebase, reset, stash, push, or otherwise modify Git state.

Respond in the language of the conversation. Keep the answer concise and conversational. Use exactly this format and no extra commentary:

I would call it:
`<title following the repository's convention>`

I would include:
- `path/to/file`
- `path/to/another-file`

The title must cover the selected scope, and the file list must contain exactly the files to include.
