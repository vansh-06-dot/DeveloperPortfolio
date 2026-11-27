# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for two applications to communicate over the internet using HTTP methods. It allows applications to request and exchange data in formats such as JSON. REST APIs make it easier for different software systems to work together.

## 2. HTTP Status Codes

- *200 OK:* The request was successful and the server returned the requested data.
- *404 Not Found:* The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'


Explanation:

- name:.name extracts the GitHub user's name.
- repos:.public_repos extracts the number of public repositories.
- followers:.followers extracts the follower count.
- joined:.created_at extracts the account creation date.
- jq processes JSON data and displays the selected fields in a readable format.

## 4. API Sources

1. GitHub REST API: https://api.github.com/users/vansh-06-dot
2. JSONPlaceholder: https://jsonplaceholder.typicode.com/posts

## 5. Result

Successfully fetched GitHub profile information and JSONPlaceholder posts using curl. Used jq to extract profile details and count the sample posts.
