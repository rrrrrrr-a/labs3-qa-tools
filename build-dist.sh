#!/bin/bash
# 원본(plugins/labs3-qa/skills/qa-test-flow/SKILL.md)에서 배포 파일을 다시 만든다.
# 산출물: dist/qa-test-flow.md (단독 md), dist/labs3-qa-tools.zip (플러그인 묶음)
set -e
cd "$(dirname "$0")"
VER=$(python3 -c "import json;print(json.load(open('plugins/labs3-qa/.claude-plugin/plugin.json'))['version'])")
mkdir -p dist
cp plugins/labs3-qa/skills/qa-test-flow/SKILL.md dist/qa-test-flow.md
rm -f dist/labs3-qa-tools.zip
zip -rq dist/labs3-qa-tools.zip .claude-plugin plugins README.md -x "*.DS_Store"
echo "built v$VER: dist/qa-test-flow.md, dist/labs3-qa-tools.zip"
