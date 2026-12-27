# Rollback plan

Copy this page for each release. Fill in part 1 before you release.

## 1. Before the release

- App and cluster:
- Version running now (image tag):
- New version (image tag):
- [ ] Code: the old image still exists under its own tag.
- [ ] Settings: these settings or secrets change:
- [ ] Data: this data format or database table changes:
- [ ] The old version can read data saved by the new version. If it can't, release a version that can first.
- How we go back (exact command):
- How we test that it works (what a user does):
- We roll back if (for example, more errors than the old version for five minutes):
- Who decides:

## 2. During a problem

1. Tell the team that you are looking at it.
2. Check the cluster: `kubectl config current-context`
3. Read the logs and check what changed: code, settings, data.
4. Save the logs. A rollback removes the bad pods and their logs: `kubectl logs -l app=NAME --tail=-1 > errors.log`
5. Roll back, or roll forward if that is safer.
6. Test the app the way a user would. If it still fails, read the logs again.

## 3. Find the cause

1. See: what fails for the user, on which version and pod?
2. Read: what do the logs say?
3. Compare: what did the app expect, what is really there, and what did the release change?
4. Explain: it fails because the app expects ___, but it finds ___, since the release changed ___.

Fix the cause you wrote in step 4, not only the error.

## 4. Afterwards

- [ ] Git matches what is running, so the bug can't return.
- [ ] Users' data is complete.
- What happened:
- What would have prevented it:
