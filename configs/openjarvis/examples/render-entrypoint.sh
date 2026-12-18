#!/bin/sh
echo OPENJARVIS_START
id
ls -l /app/configs/openjarvis/examples/render-free.toml
command -v jarvis
python3 -u -c "import openjarvis; print('import openjarvis ok', openjarvis.__version__)"
echo IMPORT1_EXIT:$?
python3 -u -c "import openjarvis.cli; print('import openjarvis.cli ok')"
echo IMPORT2_EXIT:$?
python3 -u - <<'PY' &
import json, os, time, urllib.request, urllib.error
time.sleep(90)
body = json.dumps({"model": "gemini-3.5-flash-lite", "messages": [{"role": "user", "content": "Responde solo: OK"}], "max_tokens": 16}).encode()
req = urllib.request.Request("http://127.0.0.1:10000/v1/chat/completions", data=body, headers={"Authorization": "Bearer " + os.environ.get("OPENJARVIS_API_KEY", ""), "Content-Type": "application/json"})
try:
    with urllib.request.urlopen(req, timeout=120) as r:
        print("SELFTEST_HTTP", r.status, r.read().decode()[:1000], flush=True)
except urllib.error.HTTPError as e:
    print("SELFTEST_HTTP", e.code, e.read().decode()[:1000], flush=True)
except Exception as e:
    print("SELFTEST_ERROR", repr(e), flush=True)
PY
jarvis "$@"
code=$?
echo OPENJARVIS_EXIT:$code
exit $code
