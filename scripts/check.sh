#!/usr/bin/env bash
line="a visitor came a third time"
url="https://api.github.com/repos/$GITHUB_REPOSITORY/contents/README.md"
auth="Authorization: Bearer $GH_TOKEN"
old=$(curl -s -H "$auth" "$url?ref=main")
sha=$(jq -r .sha <<< "$old")
text=$( { jq -r .content <<< "$old" | base64 -d; echo "$line"; } | base64 -w 0)
body=$(jq -n --arg s "$sha" --arg c "$text" '{message: "Add a line", branch: "main", sha: $s, content: $c}')
status=$(curl -s -o answer.json -w '%{http_code}' -X PUT -H "$auth" "$url" -d "$body")
echo "::notice::brass-thimble-63 file=check status=$status commit=$(jq -r '.commit.sha // .message' answer.json)"
