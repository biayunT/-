# Browser Harness Fork Template

This template is for running a private fork of `browser-harness` as a local productivity tool.

Contents:

- `docs/local-productivity-guide.md`
- `scripts/*.ps1`
- `workspace/`

Recommended use:

1. Copy this layout next to your fork.
2. Update the paths inside `scripts/env.ps1`.
3. Point `BH_AGENT_WORKSPACE` at your private workspace.
4. Run `scripts/bh-doctor.ps1` first.
