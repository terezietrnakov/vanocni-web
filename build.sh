#!/usr/bin/env bash
# Složí index.html ze zdrojů v src/ a vloží obrázky z img/ jako data URI.
set -e
cd "$(dirname "$0")"
{ echo '<!DOCTYPE html><html lang="cs"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">'; cat src/p1_head.html; echo '</head><body>'; cat src/p2_body.html src/p3_script.html; echo '</body></html>'; } > index.html
python3 - <<'PY'
import re,base64
s=open('index.html').read()
s=re.sub(r'@@IMG:(\w+)@@',lambda m:'data:image/webp;base64,'+base64.b64encode(open('img/'+m.group(1)+'.webp','rb').read()).decode(),s)
open('index.html','w').write(s)
PY
echo "index.html hotový"
