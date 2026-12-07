# SQLmap Test Cases Report

## Test Case 1: Incorrect

**Objective:** Checking the accessibility of the document vulnerability through the API endpoint.

**Command:**

    sqlmap -u "http://localhost:8000/api/documents/?q=report" \
    -p q \
    --cookie="sessionid=YOUR_SESSION_ID" \
    --dbms=SQLite \
    --level=3 \
    --risk=3 \
    --batch \
    --flush-session \
    -v 3

**Status:**  Incorrect

**Reason:** The test did not successfully identify or confirm the SQL injection vulnerability using the specified API endpoint and parameters.

---

## Test Case 2: Correct

**Objective:** Testing the documents listing endpoint for SQL injection vulnerabilities.

**Command:**

    sqlmap -u "http://localhost:8000/documents/" --batch --level=1 --risk=1

**Status:**  Correct

**Result:** SQLmap successfully executed the test against the documents listing endpoint.

---

## Test Case 3: Correct

**Objective:** Testing the individual document detail endpoint for SQL injection vulnerabilities.

**Command:**

    sqlmap -u "http://localhost:8000/documents/1/" --batch --level=1 --risk=1

**Status:**  Correct

**Result:** SQLmap successfully executed the test against the individual document detail endpoint.

---

## Summary

| Test Case | Endpoint | Status |
|---|---|---|
| Test Case 1 | `/api/documents/?q=report` | Incorrect |
| Test Case 2 | `/documents/` | Correct |
| Test Case 3 | `/documents/1/` | Correct |

**Note:** Successful SQLmap execution does not necessarily mean SQL injection was detected. Verify whether SQLmap explicitly reports an injectable parameter.
