#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="264"
SKILL_SLUG="pmg-competitive-feature-matrix"
REPO_URL="https://github.com/vbc-official/pmg-competitive-feature-matrix.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Competitor Set (2-5 Players)" "Direct rivals, legacy incumbents, or DIY alternatives (e.g., spreadsheets) relevant to target buyers."
  printf '  - %s: %s\n' "Core Evaluation Workflows" "The 5 to 8 critical jobs-to-be-done or buyer evaluation criteria to benchmark."
  printf '  - %s: %s\n' "Evidence Sources" "Sandbox trials, public documentation, pricing pages, G2/Capterra reviews, and win/loss deal notes."
  printf '  - %s: %s\n' "Strategic Goal" "Whether the teardown drives roadmap prioritization, sales battlecards, or repositioning."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Weighted competitive capability matrix (0-3 scale) with date-stamped evidence notes."
  printf '%s\n' "2. [ ] Pricing and packaging comparison across comparable customer tiers."
  printf '%s\n' "3. [ ] Strategic classification of gaps into Match, Leapfrog, or Intentional Ignore."
  printf '%s\n' "4. [ ] Concise 1-page Sales/CS battlecard summarizing win themes and objection handling."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Define Buyer-Weighted Evaluation Criteria"
  printf '   - %s\n' "List key capabilities grouped by workflow stage, onboarding/UX, integrations, security/compliance, and pricing transparency."
  printf '   - %s\n' "Weight each criterion by how strongly it influences win/loss decisions in your target segment."
  printf '%s\n' "2. Execute Hands-On Workflow Teardowns"
  printf '   - %s\n' "Sign up for trial/sandbox accounts or review live product docs to score each competitor on a 0-3 maturity scale (0=Absent, 1=Basic/Workaround, 2=Solid, 3=Best-in-Class)."
  printf '   - %s\n' "Record concrete friction points (clicks, setup time, paywall traps, hidden enterprise fees) with date-stamped notes."
  printf '%s\n' "3. Build the Capability Gap Matrix"
  printf '   - %s\n' "Assemble the comparison matrix showing scores, pricing tiers, and verified caveats per competitor."
  printf '   - %s\n' "Highlight Parity Gaps (where rivals lead on high-weight criteria) and Moats (where your product uniquely excels)."
  printf '%s\n' "4. Classify Strategic Responses"
  printf '   - %s\n' "Tag each gap as: Match (table-stakes blocker), Leapfrog (redefine the workflow), or Ignore (serves a different persona)."
  printf '   - %s\n' "Flag any competitor strengths that are actually bloated complexity hurting their UX."
  printf '%s\n' "5. Publish Roadmap Inputs and Sales Battlecards"
  printf '   - %s\n' "Distill top 3 'Why We Win' and 'Where We Lose / How to Handle' talking points for Sales and CS."
  printf '   - %s\n' "Set a quarterly refresh owner so pricing and feature claims stay accurate."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "No Unverified Checkmarks: Every cell in the matrix must cite a source (sandbox test, docs URL, or dated customer call)."
  printf '  * %s\n' "Anti-Feature-Parity Rule: Never copy a competitor feature solely because it exists on their pricing page; require win/loss or JTBD evidence."
  printf '  * %s\n' "4-Level Scoring Scale: Use 0 (None), 1 (Limited/Manual), 2 (Complete), 3 (Differentiated) instead of misleading Yes/No booleans."
  printf '  * %s\n' "Freshness TTL: Competitive matrices expire after 90 days unless re-verified."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
