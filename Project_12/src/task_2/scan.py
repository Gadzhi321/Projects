import subprocess
import sys
a = sys.argv[1]
result = subprocess.run(["nmap", "-p", "27017", "--script", "mongodb-databases", a], capture_output=True, text=True)
if "open" in result.stdout:
    print(result.stdout)
else:
    print("all port closed")
