# Kubernetes rollback strategies

A small to-do app for practicing Kubernetes rollbacks on your own computer. Each lab breaks the app, rolls it back and shows why the rollback isn't always enough.

| Lab | Release method | What goes wrong |
|---|---|---|
| Lab 1 | Rolling update | The old settings don't come back |
| Lab 2 | Blue-green | The old version can't read the new data |
| Lab 3 | Canary | Kubernetes doesn't notice the errors |
| Lab 4 | Blue-green and canary with Argo CD | A rollback with `kubectl` doesn't last |

## Get started

You need Git, kubectl, [kind](https://kind.sigs.k8s.io/) and [Docker](https://docs.docker.com/get-docker/), which must be running. Lab 4 also needs a free GitHub account, because you'll use your own fork of this project. On Windows, use WSL.

```bash
git clone https://github.com/Osomudeya/rollback-strategies.git
cd rollback-strategies/rollback-demo
./scripts/setup.sh
```

The app opens at http://localhost:8080 after you deploy it in a lab.

## Scripts

Run these from the `rollback-demo` folder:

```bash
./scripts/setup.sh      # create the cluster and build the app
./scripts/reset.sh      # run before each lab
./scripts/click.sh 100  # click the button 100 times and count failures
./scripts/cleanup.sh    # delete the cluster
```

`reset.sh` only runs when kubectl points at this project's cluster (`kind-rollback`).

## What's in the project

- [`app/`](rollback-demo/app): one Python file per version
- [`k8s/`](rollback-demo/k8s): the files for each lab and the final challenge
- [`ROLLBACK-PLAN.md`](rollback-demo/ROLLBACK-PLAN.md): a one-page plan to copy and use at work
- [`solutions/`](rollback-demo/solutions): the answer to the final challenge
