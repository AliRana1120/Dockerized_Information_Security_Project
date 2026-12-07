GOBUSTER TEST CASES

Run these commands only against the local CyberHouse instance.
Start the application first with: docker compose up -d

Test case 1: Django admin interface discovery (dir mode)

# Create a wordlist for the admin interface
```
printf '%s\n' \
  'admin/' \
  'admin/login/' \
  > /tmp/cyberhouse-admin.txt
```
# Enumerate the admin paths
```
gobuster dir -u http://127.0.0.1:8000/ \
  -w /tmp/cyberhouse-admin.txt -t 5 \
  -o /tmp/cyberhouse-admin-results.txt
```
Correct if: /admin/ is found and redirects to login (usually 302), and
/admin/login/ is reachable.
Incorrect if: the expected admin paths are not found, or admin content is
accessible without authentication. Path discovery alone is not a vulnerability.


Test case 2: API route discovery (fuzz mode)

# Create a wordlist of known GET API route suffixes
```
printf '%s\n' \
  'auth/me/' \
  'profile/' \
  'dashboard/stats/' \
  'documents/' \
  'users/' \
  'access-logs/' \
  'security-demo/' \
  > /tmp/cyberhouse-api-fuzz.txt
```
# Fuzz the API path. FUZZ is replaced by each wordlist entry.
```
gobuster fuzz -u http://127.0.0.1:8000/api/FUZZ \
  -w /tmp/cyberhouse-api-fuzz.txt -t 5 \
  -o /tmp/cyberhouse-api-fuzz-results.txt
```
Correct if: known API routes are reported. A 401/403 indicates the route
responded but access was denied; it is not by itself a vulnerability.
Incorrect if: known routes are not reported, or protected data is exposed
to an unauthenticated request.


Test case 3: Sensitive file exposure check (expected unsuccessful finding)

# Create a wordlist of likely sensitive filenames
```
printf '%s\n' \
  '.env' \
  'db.sqlite3' \
  'backup.sql' \
  'settings.py' \
  'manage.py' \
  'Dockerfile' \
  'requirements.txt' \
  > /tmp/cyberhouse-files.txt
```
# Check whether these files are exposed by the backend
```
gobuster dir -u http://127.0.0.1:8000/ \
  -w /tmp/cyberhouse-files.txt -t 5 \
  -o /tmp/cyberhouse-files-results.txt
```
Correct if: none of these sensitive files are found. This is the expected
unsuccessful finding and indicates no listed file was exposed.
Incorrect if: a sensitive file is found and a direct request confirms that
its contents are publicly accessible. Verify reported paths with curl -i.
