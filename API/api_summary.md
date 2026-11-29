# API Summary

## What is a REST API?
A REST API lets programs talk to a server over HTTP. A client sends a request to a URL, and the server replies with data, usually in JSON. Each URL stands for a resource, such as a user or a post.

## HTTP status codes observed
- **200 OK:** the request worked and the server returned the data.
- **404 Not Found:** the server could not find the resource at that URL.

## jq filter used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` builds a new JSON object from selected fields.
- `name:.name` reads the `name` field and keeps the key name.
- `repos:.public_repos` reads `public_repos` and renames it to `repos`.
- `followers:.followers` and `joined:.created_at` do the same for the follower count and account creation date.
