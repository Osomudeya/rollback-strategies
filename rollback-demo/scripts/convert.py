"""Turns JSON tasks back into the old title|status format that v1 can read.

Without --apply, it only shows what it would change.
"""
import json
import os
import sys

import redis

db = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), decode_responses=True)
apply = "--apply" in sys.argv

changes = []
for number, raw in enumerate(db.lrange("tasks", 0, -1)):
    if not raw.startswith("{"):
        continue
    task = json.loads(raw)
    # The old format uses | as a separator, so a title can't contain one.
    if "|" in task["title"]:
        sys.exit(f"Stopped, nothing changed. This title contains a |: {task['title']}")
    status = "done" if task["done"] else "open"
    changes.append((number, raw, f"{task['title']}|{status}"))

for number, old, new in changes:
    print(f"{old}  ->  {new}")
    if apply:
        db.lset("tasks", number, new)

print(f"{'Converted' if apply else 'To convert'}: {len(changes)}")
