#!/bin/sh
# Builds the app from src/techfos-jira.html into:
#   index.html         — desktop file, data stays in that browser (no server)
#   public/index.html  — the website; reads public/config.js for the Firebase connection
cd "$(dirname "$0")"
head() { printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n<meta name="theme-color" content="#2563eb">\n<meta name="description" content="Techfos Jira — projects and issue tracking for the Techfos team">\n'; sed -n '1,/<\/style>/p' src/techfos-jira.html; printf '</head>\n<body>\n'; }
{ head; sed '1,/<\/style>/d' src/techfos-jira.html; printf '</body>\n</html>\n'; } > index.html
mkdir -p public
{ head; sed '1,/<\/style>/d' src/techfos-jira.html | sed '0,/^<script>$/s//<script src="config.js"><\/script>\n<script>/'; printf '</body>\n</html>\n'; } > public/index.html
[ -f public/config.js ] || cp config.example.js public/config.js
echo "built index.html and public/index.html"
