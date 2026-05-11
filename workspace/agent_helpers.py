"""Private agent helpers for your browser-harness fork.

Put reusable task helpers here. Keep core helpers in the fork generic.
"""

from pathlib import Path
import datetime as _dt


def artifacts_dir(task_name=None):
    root = Path(__file__).resolve().parent / "artifacts"
    date_dir = root / _dt.date.today().isoformat()
    if task_name:
        date_dir = date_dir / task_name
    date_dir.mkdir(parents=True, exist_ok=True)
    return date_dir


def save_checkpoint_screenshot(label, task_name="default"):
    path = artifacts_dir(task_name) / f"{label}.png"
    return capture_screenshot(str(path))


def checkpoint_page(label, task_name="default"):
    shot = save_checkpoint_screenshot(label, task_name=task_name)
    info = page_info()
    return {"screenshot": shot, "page": info}
