# Browser Harness Fork: Local Productivity Guide

## Goal

Use a private fork of `browser-harness` as a durable browser workbench:

- thin core in the fork
- private task logic in a separate workspace
- repeatable local startup scripts
- artifacts for debugging and review

This guide assumes:

- the fork is installed with `uv tool install -e .`
- you mainly use a local Chrome/Chromium profile
- you want your private skills and helpers outside the fork repo

## Recommended Layout

```text
~/Developer/browser-harness-fork/
~/browser-harness-workspace/
  agent_helpers.py
  .env
  artifacts/
  domain-skills/
  playbooks/
```

Separation rules:

- fork repo: core package, tests, docs, public contributions
- private workspace: task helpers, private skills, local notes, artifacts

## Development Rules

Keep these boundaries stable:

- `src/browser_harness/run.py`: startup only
- `src/browser_harness/daemon.py`: CDP connection, IPC, session lifecycle
- `src/browser_harness/helpers.py`: cross-site primitives only
- `workspace/agent_helpers.py`: reusable task helpers
- `workspace/domain-skills/<site>/`: site-specific durable knowledge
- `workspace/playbooks/`: repeatable task scripts or SOPs

Do not move site logic into the core package unless it is clearly generic.

## Environment Model

Primary variables:

- `BH_FORK_ROOT`: your fork repo root
- `BH_AGENT_WORKSPACE`: private workspace root
- `BU_NAME`: daemon/session namespace
- `BH_DOMAIN_SKILLS`: `1` only when you want skill lookup enabled
- `BROWSER_USE_API_KEY`: only needed for cloud browsers or profile sync

Recommended defaults:

- use one workspace for private knowledge
- use one `BU_NAME` per task stream
- leave `BH_DOMAIN_SKILLS` off until you are on a known repeatable site

## Daily Workflow

1. Open your real Chrome and enable remote debugging if you use the attached-profile flow.
2. Run `scripts/bh-open.ps1 -Name <task-name>`.
3. Run `scripts/bh-doctor.ps1`.
4. Start with screenshots and simple primitives.
5. If a pattern repeats, promote it into `agent_helpers.py`.
6. If a site-specific pattern stabilizes, promote it into `domain-skills/<site>/`.
7. Save evidence in `artifacts/<date>/<task>/`.

## Helper Design Rules

Helpers should:

- do one thing
- return structured data where possible
- avoid hidden global behavior
- fail loudly with actionable errors

Suggested naming:

- `open_*`
- `read_*`
- `click_*`
- `fill_*`
- `upload_*`
- `extract_*`

Suggested shape:

```python
def read_account_summary():
    ensure_real_tab()
    wait_for_load()
    return {
        "url": page_info()["url"],
        "summary": js("document.body.innerText.slice(0, 500)")
    }
```

## Domain Skill Rules

A good domain skill captures:

- stable URLs
- reliable selectors
- known waits
- framework quirks
- failure modes

Do not store:

- secrets
- one-off narration
- screen coordinates
- user-specific credentials

## Playbook Rules

Use `playbooks/` for repeatable tasks that combine multiple helpers or skills.

Good candidates:

- daily scraping routine
- invoice download flow
- CRM update checklist
- content publishing runbook

Keep playbooks short. If logic grows, move reusable parts into `agent_helpers.py`.

## Artifacts

Use artifacts to debug real failures.

Recommended layout:

```text
artifacts/
  2026-05-11/
    github-triage/
      before-login.png
      after-submit.png
      notes.md
```

Capture:

- screenshots before and after risky actions
- the target URL
- visible errors
- any selector or JS assumption you had to invent

## Suggested Fork Roadmap

Phase 1:

- install editable fork
- set up private workspace
- use the PowerShell wrappers

Phase 2:

- add private helpers
- create 3 to 5 domain skills for sites you touch weekly
- standardize artifact capture

Phase 3:

- add helper unit tests
- add one smoke script per critical site
- refine scripts for cleanup and restart

Phase 4:

- only then modify core package behavior
- keep core diffs narrow and generic

## Validation Checklist

- `browser-harness --doctor` is clean
- `BH_AGENT_WORKSPACE` points to your private workspace
- `BU_NAME` is not reused across unrelated tasks
- screenshots are being saved somewhere predictable
- private site knowledge is outside the fork repo

## First Commands

```powershell
Set-Location <your-fork-root>
.\scripts\bh-open.ps1 -Name demo
.\scripts\bh-doctor.ps1
browser-harness -c "print(page_info())"
```
