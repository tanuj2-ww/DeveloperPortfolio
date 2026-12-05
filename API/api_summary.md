# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet using HTTP methods. It helps users request and exchange data between a client and a server. The data is commonly returned in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The requested resource or page could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `.name` extracts the GitHub profile name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.

The `jq` command reads JSON data and displays only the selected fields.
