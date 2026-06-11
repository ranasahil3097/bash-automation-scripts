# Bash Automation Scripts

A collection of production-style Bash scripts I built while transitioning from data engineering to DevOps. Each script demonstrates real automation patterns used in production environments — input validation, exit codes, error handling, and modular design.

## 🎯 What's inside

### Site Monitoring (`scripts/site-monitoring/`)

**`health_check.sh`** — Multi-category website monitoring tool
- Reads a list of URLs from a file
- Performs HTTPS health checks with timeout protection
- Classifies sites into UP / REDIRECT / CLIENT_ERROR / SERVER_ERROR / UNREACHABLE
- Returns distinct exit codes for use in CI/CD or cron alerting
- Logs results to file with timestamps

**`monitor.sh`** — Simpler binary monitor (UP/DOWN)
- Lighter version for basic alive checks
- Demonstrates input validation patterns

### System Info (`scripts/system-info/`)

**`userinfo.sh`** — User account lookup utility
- Takes a username as argument
- Reports UID and home directory if user exists
- Distinct exit codes for missing args (1), missing user (2), success (0)
- Demonstrates `id`, `getent`, and `cut` composition

## 🚀 Usage

```bash
# Health check on a list of sites
./scripts/site-monitoring/health_check.sh samples/sites.txt

# Look up a user
./scripts/system-info/userinfo.sh ranas
```

All scripts require execute permission:
```bash
chmod +x scripts/site-monitoring/*.sh scripts/system-info/*.sh
```

## 📋 Exit code conventions

Scripts follow standard Unix exit code conventions:

| Code | Meaning |
|------|---------|
| 0 | Success |
| 1 | Bad usage (missing arguments) |
| 2 | Bad input (file/user doesn't exist) |
| 3 | Operational failure (e.g., some sites down) |

This makes them suitable for piping into automation systems (cron, CI/CD pipelines, etc.) where exit codes drive alerting decisions.

## 🛠️ Technologies & concepts demonstrated

- Bash scripting with `if/elif/else`, functions, loops
- HTTP status code interpretation via `curl`
- Process control with `set`, exit codes
- Input validation and "guard clause" patterns
- File I/O with redirection (`>`, `>>`, `2>&1`)
- Shell command composition (`getent`, `cut`, pipes)

## 📝 Notes

These were built as part of my 6-month transition into platform/DevOps engineering. They prioritize *clarity and correctness* over cleverness — readable by anyone who needs to operate them at 2am.

## 👤 Author

Sahil Rana — Data Engineer transitioning to Data Platform / DevOps Engineering
[LinkedIn](https://www.linkedin.com/in/sahil-rana-bb11b4127/)
