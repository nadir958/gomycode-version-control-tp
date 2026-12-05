# Shared Notes — Git Collaboration Practice

This repository demonstrates a small shared Markdown notes project and a Git collaboration workflow.

## Collaboration workflow

- `main` holds the agreed notes.
- `note-alice` and `note-bob` each add a separate Markdown note.
- Both branches edit `notes/shared-note.md`, creating a merge conflict.
- The conflict is resolved on `main` by keeping useful points from both contributors.

Review the graph with `git log --oneline --graph --decorate --all`.

## Pre-commit hook

The hook checks staged Markdown files under `notes/` and blocks a commit if a note has no non-empty level-one title (`# Title`). Activate it after cloning with `git config core.hooksPath .githooks`.

## Remote workflow

After creating an empty GitHub repository, connect and publish it with `git remote add origin <url>`, `git push -u origin main`, and `git push origin note-alice note-bob`. Use `git fetch origin` to download updates and `git pull` to fetch and integrate them.
