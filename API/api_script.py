import json
import requests

USERNAME = "sai-2008411"
URL = f"https://api.github.com/users/sai-2008411"

response = requests.get(URL, timeout=10)
print("Status code:", response.status_code)

if response.status_code == 200:
    data = response.json()
    print("Username:", data.get("login"))
    print("Name:", data.get("name"))
    print("Public repos:", data.get("public_repos"))
    print("Followers:", data.get("followers"))
    print("Profile URL:", data.get("html_url"))

    with open("api_output.json", "w") as f:
        json.dump(data, f, indent=2)
    print("Saved to api_output.json")
else:
    print("Request failed:", response.text)
