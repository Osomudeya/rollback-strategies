# Final challenge: solution

**Broken layer:** the data.

**Cause:** v4 saves tasks with the key `name`. The page reads the key `title`, so a task loses its text as soon as v4 saves it. This happens to new tasks, and also to old tasks when you complete them. Clicking Complete on a task without text returns an error (`KeyError: 'title'`).

**How to trace it:**

- See: a task loses its text after v4 saves it, and Complete fails on that task.
- Read: `kubectl logs -l app=todo --tail=50 | grep -B 3 "Error:"` shows `KeyError: 'title'`.
- Compare: `kubectl exec deployment/redis -- redis-cli LRANGE tasks 0 -1` shows tasks with `name`, and `diff app/v3.py app/v4.py` shows the line that changed it.
- Explain: it fails because the app expects `title`, but it finds `name`, since v4 changed how tasks are saved.

**Why the rollback is not enough:** v3 also reads `title`. The tasks that v4 saved are still in Redis with the wrong key, so they stay blank after `kubectl rollout undo`.

**Fix:**

1. Run `kubectl rollout undo deployment/todo` so the app stops saving bad tasks.
2. Ship v5. It reads both `title` and `name`, and it saves only `title`.

```bash
kubectl rollout undo deployment/todo
cp solutions/v5.py app/v5.py
./scripts/build.sh v5
kubectl set image deployment/todo todo=rollback-demo:v5
kubectl rollout status deployment/todo
```

**Check:** Open http://localhost:8080. Every task that v4 saved has its text again, and Complete works on all of them.

**Prevent it:** Test that a task saved by the new version can be read by the old one before you release.
