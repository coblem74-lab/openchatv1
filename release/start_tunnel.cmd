@echo off
rem npm localtunnel (not Cloudflared); keep app.py running on port 5000.
npx.cmd localtunnel --port 5000 --subdomain openchat-mrtristin
