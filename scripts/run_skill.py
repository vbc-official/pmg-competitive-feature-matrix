#!/usr/bin/env python3
"""Python runner and input validator for pmg-competitive-feature-matrix."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "264",
  "slug": "pmg-competitive-feature-matrix",
  "title": "Objective Competitive Teardowns and Capability Gap Matrices",
  "description": "Conducts evidence-based competitive teardowns and capability gap analyses across product workflows, pricing, UX friction, and positioning to guide differentiation rather than blind feature parity.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Competitor Set (2-5 Players)",
      "detail": "Direct rivals, legacy incumbents, or DIY alternatives (e.g., spreadsheets) relevant to target buyers."
    },
    {
      "field": "Core Evaluation Workflows",
      "detail": "The 5 to 8 critical jobs-to-be-done or buyer evaluation criteria to benchmark."
    },
    {
      "field": "Evidence Sources",
      "detail": "Sandbox trials, public documentation, pricing pages, G2/Capterra reviews, and win/loss deal notes."
    },
    {
      "field": "Strategic Goal",
      "detail": "Whether the teardown drives roadmap prioritization, sales battlecards, or repositioning."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Buyer-Weighted Evaluation Criteria",
      "actions": [
        "List key capabilities grouped by workflow stage, onboarding/UX, integrations, security/compliance, and pricing transparency.",
        "Weight each criterion by how strongly it influences win/loss decisions in your target segment."
      ]
    },
    {
      "stepTitle": "Execute Hands-On Workflow Teardowns",
      "actions": [
        "Sign up for trial/sandbox accounts or review live product docs to score each competitor on a 0-3 maturity scale (0=Absent, 1=Basic/Workaround, 2=Solid, 3=Best-in-Class).",
        "Record concrete friction points (clicks, setup time, paywall traps, hidden enterprise fees) with date-stamped notes."
      ]
    },
    {
      "stepTitle": "Build the Capability Gap Matrix",
      "actions": [
        "Assemble the comparison matrix showing scores, pricing tiers, and verified caveats per competitor.",
        "Highlight Parity Gaps (where rivals lead on high-weight criteria) and Moats (where your product uniquely excels)."
      ]
    },
    {
      "stepTitle": "Classify Strategic Responses",
      "actions": [
        "Tag each gap as: Match (table-stakes blocker), Leapfrog (redefine the workflow), or Ignore (serves a different persona).",
        "Flag any competitor strengths that are actually bloated complexity hurting their UX."
      ]
    },
    {
      "stepTitle": "Publish Roadmap Inputs and Sales Battlecards",
      "actions": [
        "Distill top 3 'Why We Win' and 'Where We Lose / How to Handle' talking points for Sales and CS.",
        "Set a quarterly refresh owner so pricing and feature claims stay accurate."
      ]
    }
  ],
  "rules": [
    "No Unverified Checkmarks: Every cell in the matrix must cite a source (sandbox test, docs URL, or dated customer call).",
    "Anti-Feature-Parity Rule: Never copy a competitor feature solely because it exists on their pricing page; require win/loss or JTBD evidence.",
    "4-Level Scoring Scale: Use 0 (None), 1 (Limited/Manual), 2 (Complete), 3 (Differentiated) instead of misleading Yes/No booleans.",
    "Freshness TTL: Competitive matrices expire after 90 days unless re-verified."
  ],
  "pitfalls": [
    "Relying on competitor marketing claims instead of testing actual product limits and hidden paywalls.",
    "Building a 100-row feature checklist that leads to reactive feature-chasing instead of differentiation.",
    "Ignoring non-consumption or spreadsheet workarounds, which are often the #1 competitor in SMB/mid-market.",
    "Over-indexing on a single lost deal anecdote instead of aggregated win/loss patterns."
  ],
  "checklist": [
    "Weighted competitive capability matrix (0-3 scale) with date-stamped evidence notes.",
    "Pricing and packaging comparison across comparable customer tiers.",
    "Strategic classification of gaps into Match, Leapfrog, or Intentional Ignore.",
    "Concise 1-page Sales/CS battlecard summarizing win themes and objection handling."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
