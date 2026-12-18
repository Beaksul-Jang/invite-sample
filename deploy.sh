#!/usr/bin/env bash
# 모바일 돌초대장 → GitHub Pages 배포 스크립트
# 사용법: bash deploy.sh [저장소이름]   (기본값: invite-sample)
#
# 하는 일: 1) 공개 저장소 생성(없을 때만) 2) main 브랜치 커밋·푸시 3) GitHub Pages 활성화
set -euo pipefail

OWNER="Beaksul-Jang"
REPO="${1:-invite-sample}"
HERE="$(cd "$(dirname "$0")" && pwd)"
cd "$HERE"

echo "▶ 1/3 저장소 확인: $OWNER/$REPO"
if ! gh api "repos/$OWNER/$REPO" >/dev/null 2>&1; then
  gh api -X POST user/repos \
    -f "name=$REPO" \
    -f "description=백설 사진공방 × 호지 모바일 돌초대장 샘플 템플릿" \
    -F "private=false" \
    -F "has_issues=false" \
    -F "has_wiki=false"
  echo "  저장소를 만들었습니다."
else
  echo "  이미 저장소가 있어 이어서 진행합니다."
fi

echo "▶ 2/3 커밋·푸시"
if [ ! -d .git ]; then
  git init -b main
fi
git config user.name "Beaksul-Jang"
git config user.email "370601487+Beaksul-Jang@users.noreply.github.com"
git add -A
git commit -m "모바일 돌초대장 예시 템플릿 초기 배포" || true
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$OWNER/$REPO.git"
git push -u origin main

echo "▶ 3/3 GitHub Pages 활성화"
gh api -X POST "repos/$OWNER/$REPO/pages" \
  -H "Accept: application/vnd.github+json" \
  --input - <<'JSON' || \
gh api -X PUT "repos/$OWNER/$REPO/pages" \
  -H "Accept: application/vnd.github+json" \
  --input - <<'JSON'
{"source":{"branch":"main","path":"/"}}
JSON
{"source":{"branch":"main","path":"/"}}
JSON

echo "✅ 배포 요청 완료: https://$(echo "$OWNER" | tr '[:upper:]' '[:lower:]').github.io/$REPO/"
echo "   (Pages 첫 배포는 1~2분 걸릴 수 있습니다)"
