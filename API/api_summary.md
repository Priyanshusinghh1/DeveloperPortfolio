# API Integration Summary

## 1. What is a REST API?

A REST API allows different applications to communicate over the internet using HTTP methods. It transfers data in formats such as JSON.

## 2. GitHub API

The GitHub REST API was used to retrieve public profile information.

API Endpoint:
https://api.github.com/users/Priy anshusinghh1

The API returned the following information:
- Name: Priyanshu Singh
- Username: Priyanshusinghh1
- Public Repositories: 9
- Followers: 0

## 3. JSONPlaceholder API

JSONPlaceholder is a free fake REST API used for testing and learning.

Endpoint:
https://jsonplaceholder.typicode.com/posts?userId=1

Five sample posts were retrieved and saved in sample_posts.json.

## 4. HTTP Status Codes

- HTTP 200: Request successful.
- HTTP 404: Requested resource was not found.

## 5. Role of curl and jq

- curl: Sends HTTP requests and retrieves API responses.
- jq: Filters and formats JSON data to make it easier to read and process.

## 6. Conclusion

Both APIs were accessed successfully using curl. The returned JSON data was processed using jq and saved into separate files.
