# Fork workflow commands

Run these from a checkout with GitHub CLI authenticated to `drondeseries/nntppool`.

## Test

```sh
gh workflow run fork-test.yml -R drondeseries/nntppool -f ref=main -f packages='./...' -f run='' -f race=true -f postgres=false -f web=false -f sdk=false
```

## Build without publishing

```sh
gh workflow run fork-build.yml -R drondeseries/nntppool -f ref=main -f tag=manual-check -f version=fork -f push=false
```

## Watch and inspect a run

```sh
run_id=$(gh run list -R drondeseries/nntppool --workflow fork-test.yml --limit 1 --json databaseId --jq '.[0].databaseId')
gh run watch "$run_id" -R drondeseries/nntppool --exit-status
gh run view "$run_id" -R drondeseries/nntppool --log-failed
```
