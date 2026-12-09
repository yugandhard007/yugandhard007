#!/usr/bin/env bash
# Publish the portfolio to https://yugandhard007.github.io in one go.
#
#   bash <(gh api "repos/yugandhard007/yugandhard007/contents/go_live.sh?ref=claude/project-thread-bnjlbb" -H "Accept: application/vnd.github.raw")
#
# What it does (asks once before changing any repo's visibility):
#   1. Makes the project repos the site links to public (CO2 stays private until its model is re-run).
#   2. Creates the public repo yugandhard007.github.io from the site source and pushes it.
#   3. Turns on GitHub Pages and waits until the site is live.
#   4. Removes the temporary staging branch the source was delivered on.
set -euo pipefail

OWNER=yugandhard007
SITE_REPO="$OWNER.github.io"
STAGE_REPO="$OWNER/yugandhard007"
STAGE_BRANCH="claude/project-thread-bnjlbb"
URL="https://$SITE_REPO/"
LINKED=(
  llm-evals-toolkit ai-tutor-rag-app bug-fixing-agent inventory-agent-aws license-plate-privacy-blurring
  claimsense-insurance-claims-agent agent-guardrails-observability finance-research-agent ecommerce-support-agents
  meeting-summary-agent travel-planner-agent research-writer-multi-agent code-generation-agent image-generation-agent
  mini-coding-agent domain-specific-rag sql-query-env vehicle-counting-tracking-cv video-action-recognition
  ultrasound-landmark-segmentation ad-click-prediction campaign-sales-prediction ecommerce-marketing-sales-analysis
  ipl-match-analytics
)

say() { printf '\n\033[1;36m==>\033[0m %s\n' "$*"; }
command -v gh >/dev/null || { echo "Install the GitHub CLI first: brew install gh"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Sign in first: gh auth login"; exit 1; }

# 1. Project repos -> public
say "Checking which linked project repos are still private"
PRIV=()
for r in "${LINKED[@]}"; do
  v=$(gh repo view "$OWNER/$r" --json visibility -q .visibility 2>/dev/null || echo MISSING)
  [ "$v" = "PRIVATE" ] && PRIV+=("$r")
  [ "$v" = "MISSING" ] && echo "  ! $OWNER/$r not found (its link on the site will 404)"
done
if [ ${#PRIV[@]} -gt 0 ]; then
  printf '  %s\n' "${PRIV[@]}"
  read -r -p "Make these ${#PRIV[@]} repos public now? [y/N] " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    for r in "${PRIV[@]}"; do
      gh repo edit "$OWNER/$r" --visibility public --accept-visibility-change-consequences && echo "  public: $r"
    done
  else
    echo "  Skipped. Their 'Code' links will 404 for visitors until they are public."
  fi
else
  echo "  All linked repos are already public."
fi

# 2. Site source -> yugandhard007.github.io
WORK=$(mktemp -d)
say "Fetching the site source"
gh repo clone "$STAGE_REPO" "$WORK/site" -- --depth 1 --branch "$STAGE_BRANCH" -q
cd "$WORK/site"
rm -rf .git go_live.sh
git init -q -b main
git add -A
git -c user.name="Yugandhar Dhande" -c user.email="yugandhar.dhande.ds@gmail.com" commit -q -m "Portfolio site"

if gh repo view "$OWNER/$SITE_REPO" >/dev/null 2>&1; then
  say "$SITE_REPO already exists: pushing to its main branch"
  git remote add origin "https://github.com/$OWNER/$SITE_REPO.git"
  git push -u origin main || { echo "Push refused (the repo has other history). Nothing was overwritten. Source is in $WORK/site"; exit 1; }
else
  say "Creating public repo $SITE_REPO"
  gh repo create "$OWNER/$SITE_REPO" --public --source . --push \
    --description "Portfolio of Yugandhar Dhande, AI/ML engineer: agents, RAG, LLM evals, computer vision" \
    --homepage "$URL"
fi
gh repo edit "$OWNER/$SITE_REPO" --homepage "$URL" --add-topic portfolio --add-topic machine-learning --add-topic ai-engineer >/dev/null || true

# 3. GitHub Pages
say "Turning on GitHub Pages"
gh api -X POST "repos/$OWNER/$SITE_REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || gh api -X PUT "repos/$OWNER/$SITE_REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || echo "  Pages may already be on."
gh api -X PUT "repos/$OWNER/$SITE_REPO/pages" -F https_enforced=true >/dev/null 2>&1 || true

say "Waiting for the first build (usually under 2 minutes)"
for i in $(seq 1 40); do
  st=$(gh api "repos/$OWNER/$SITE_REPO/pages/builds/latest" -q .status 2>/dev/null || echo pending)
  [ "$st" = "built" ] && break
  [ "$st" = "errored" ] && { echo "  Build errored: see https://github.com/$OWNER/$SITE_REPO/actions"; break; }
  sleep 6
done

# 4. Clean up the staging branch
gh api -X DELETE "repos/$STAGE_REPO/git/refs/heads/$STAGE_BRANCH" >/dev/null 2>&1 || true

say "Done. Your portfolio: $URL"
echo "Put this link in your LinkedIn Contact info / Featured section and your GitHub profile."
command -v open >/dev/null && open "$URL" || true
