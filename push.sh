#!/bin/sh
# Creates the private repo ryanextract/Pulse and pushes this project.
set -e
cd "$(dirname "$0")"
gh auth status >/dev/null 2>&1 || gh auth login --hostname github.com --git-protocol https --web
who=$(gh api user --jq .login)
[ "$who" = "ryanextract" ] || { echo "Signed in as $who. Run: gh auth login (as ryanextract)"; exit 1; }
gh auth setup-git
git config user.name ryanextract
git config user.email "$(gh api user --jq .id)+ryanextract@users.noreply.github.com"
git commit -q --amend --reset-author --no-edit
gh repo create ryanextract/Pulse --private --source=. --remote=origin --push
