# ✦ OrigamiPop: imagined by a human, built by AI.
"""Read a rent roll PDF and print each unit. Needs `pip install requests` and ORIGAMIPOP_KEY set."""
import os
import sys
import time

import requests

BASE = "https://api.origamipop.app"
H = {"Authorization": f"Bearer {os.environ['ORIGAMIPOP_KEY']}"}

path = sys.argv[1] if len(sys.argv) > 1 else "rent-roll.pdf"
with open(path, "rb") as f:
    read = requests.post(f"{BASE}/v1/reads", headers=H, files={"file": f}, timeout=60).json()
if "error" in read:
    sys.exit(read["error"]["message"])

while True:
    time.sleep(4)
    r = requests.get(f"{BASE}/v1/reads/{read['id']}", headers=H, timeout=30).json()
    if r["status"] in ("done", "failed"):
        break

if r["status"] == "done":
    for unit in (r["result"]["rent_roll"] or {}).get("units", []):
        print(unit["unit"], unit["status"], unit["current_rent"], unit["flags"])
    print(r["verification"]["all_checks_passed"], r["verification"]["checks"])
else:
    print(r["error"]["message"])
