# rollback-demo

A small to-do app for practising Kubernetes rollbacks. The article explains each lab.

Needs Docker (running), kind, kubectl and Bash. On Windows, use WSL.

```bash
./scripts/setup.sh      # create the cluster and build the app
./scripts/reset.sh      # run before each lab
./scripts/click.sh 100  # click the button 100 times and count failures
./scripts/cleanup.sh    # delete the cluster
```

`reset.sh` only runs when kubectl points at this project's cluster (`kind-rollback`).

The app opens at http://localhost:8080.

- `app/` one Python file per version
- `k8s/` the files for each lab and the final challenge
- `ROLLBACK-PLAN.md` a one-page plan to copy and use at work
- `solutions/` the answer to the final challenge
