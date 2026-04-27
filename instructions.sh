if command -v python3 &> /dev/null; then
    echo "python3 installed successfully"
else
    echo "python3 installation FAILED"
fi
```
Try writing a function called `verify_install()` that takes a package name and does this check — then call it after every installation.

### 4. Handle Non-Interactive Installations
Some packages prompt the user for input during install, which breaks automation. Research these:
- The `-y` flag (you already use this — good)
- `DEBIAN_FRONTEND=noninteractive` — set this as an environment variable at the top of your script for apt packages
- `debconf-set-selections` — for packages like MySQL that ask for a root password

### 5. The AI Error Diagnosis Feature
This is the most exciting part and your instinct is correct. The flow would be:
1. Errors get written to a log file via `2>&1`
2. Your script reads that log file
3. Sends the content to an AI API (Claude or OpenAI)
4. The AI responds with a diagnosis and suggested fix
5. Your script displays that to the user

To do this you'll need to research:
- How to make HTTP requests from bash using `curl`
- How REST APIs work (specifically the Anthropic or OpenAI API)
- How to parse JSON in bash using a tool called `jq`
- How to get an API key and pass it securely in a request

This is genuinely an advanced addition — build the core script first, then layer this on.

---

## The Right Build Order
```
1. Get VM running with a clean Ubuntu snapshot
2. Test your current script as-is and observe what breaks
3. Add logging
4. Add verification checks
5. Add non-interactive handling
6. Add error handling and retries
7. Add the AI diagnosis feature last
