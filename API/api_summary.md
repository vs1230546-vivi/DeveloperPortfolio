

\# API Interaction Summary



\## 1. What is a REST API?



A REST API is a way for two applications to communicate

with each other over the internet. It allows users to

request and exchange data using HTTP methods.



\## 2. HTTP Status Codes



\- 200 OK: The request was successful and the server

&#x20; returned the requested data.

\- 404 Not Found: The requested resource could not

&#x20; be found on the server.



\## 3. GitHub API and jq



GitHub API was used to fetch public profile information.



Command used:



cat github\_profile.json | jq '{name:.name, repos:.public\_repos, followers:.followers, joined:.created\_at}'



Explanation:

\- name: Extracts the GitHub user's name.

\- repos: Extracts the number of public repositories.

\- followers: Extracts the number of followers.

\- joined: Extracts the account creation date.



\## 4. JSONPlaceholder API



JSONPlaceholder API was used to fetch sample posts.



Command used:



curl https://jsonplaceholder.typicode.com/posts



The jq length command was used to count the

number of posts returned by the API.

Total posts received: 100.



