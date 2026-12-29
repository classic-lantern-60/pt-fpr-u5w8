#!/usr/bin/env bash
name=porch-visit-1
status=$(gh api -i -X POST "repos/$GITHUB_REPOSITORY/git/refs" -f ref="refs/heads/$name" -f sha="$GITHUB_SHA" 2>/dev/null | head -n 1 | tr -d '\r')
echo "::notice::walnut-shelf-41 file=check status=$status branch=$name"
