#!/usr/bin/env python3
import http.server
import socketserver
import socket

PORT = 8090
Handler = http.server.SimpleHTTPRequestHandler

# Get all IP addresses
hostname = socket.gethostname()
local_ip = socket.gethostbyname(hostname)

print(f"\n🚀 Server starting on port {PORT}")
print(f"\nAccess your site from your MacBook at:")
print(f"  http://{local_ip}:{PORT}")
print(f"  http://localhost:{PORT}")

# Get all network interfaces
import subprocess
result = subprocess.run(['ipconfig'], capture_output=True, text=True)
for line in result.stdout.split('\n'):
    if 'IPv4 Address' in line:
        ip = line.split(':')[-1].strip()
        print(f"  http://{ip}:{PORT}")

print("\nPress Ctrl+C to stop the server\n")

with socketserver.TCPServer(("", PORT), Handler) as httpd:
    httpd.serve_forever()