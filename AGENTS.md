# AGENTS.md

## Project
This repository contains the source for a Hugo static site and helper scripts for managing its theme and posts.
Stack: Hugo and POSIX shell scripts.

## Commands
- Setup: `make install`
- Generate the site: `make generate`
- Preview drafts locally: `make preview`
- Create and edit a post: `make post POST_HEAD="Post title"`
- Edit the most recent post: `make edit`
- Validation: `make check`
- **Full verification: `make check`**

## Validation
- **Full verification: `make check`**; no automated validation commands are present in the repository.
- Run `make check` after changes to the harness.

## Hard constraints (MUST / MUST NOT)
No project-specific hard constraints were detected.
