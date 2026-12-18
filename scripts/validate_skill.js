#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
