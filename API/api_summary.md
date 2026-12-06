
# API Summary

## 1. What is a REST API?

A REST API allows different applications to communicate with each other over the internet. It uses HTTP methods to request and exchange data between a client and a server.

## 2. HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## 3. jq Filter Explanation

Command used:

jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json

- name: Extracts the GitHub user's name.
- repos: Extracts the total public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.

jq is a command-line tool used to read, filter and extract data from JSON files.

