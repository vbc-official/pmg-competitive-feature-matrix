# Objective Competitive Teardowns and Capability Gap Matrices (Phân tích đối thủ khách quan và lập ma trận khoảng cách năng lực)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-competitive-feature-matrix` | **License:** MIT

- **EN:** Conducts evidence-based competitive teardowns and capability gap analyses across product workflows, pricing, UX friction, and positioning to guide differentiation rather than blind feature parity.
- **VI:** **Phân tích đối thủ khách quan và lập ma trận khoảng cách năng lực** - Thực hiện đánh giá sản phẩm đối thủ dựa trên bằng chứng về luồng người dùng, bảng giá, điểm ma sát UX và định vị để tìm hướng khác biệt hóa thay vì chạy đua tính năng mù quáng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Objective Competitive Teardowns and Capability Gap Matrices** (**Phân tích đối thủ khách quan và lập ma trận khoảng cách năng lực**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Evaluating where your product wins or loses against 2 to 5 direct and indirect competitors.
- Supporting sales enablement with honest battlecards and verified capability comparisons.
- Deciding whether a requested competitor feature is table stakes to match or an intentional non-goal.
- Preparing annual product strategy or board-level market landscape reviews.

**Sample Prompts (EN / VI):**
- *"Use `pmg-competitive-feature-matrix` to execute Objective Competitive Teardowns and Capability Gap Matrices for my current project."*
- *"Áp dụng skill `pmg-competitive-feature-matrix` (Phân tích đối thủ khách quan và lập ma trận khoảng cách năng lực) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Objective Competitive Teardowns and Capability Gap Matrices."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Test competitors hands-on (or via verified docs/win-loss calls) rather than copying marketing landing pages.
- Compare end-to-end workflow outcomes and friction, not just binary checkmarks on a feature grid.
- Separate 'Table Stakes to Close', 'True Differentiators to Double Down On', and 'Intentional Trade-offs to Ignore'.
- Always include date-stamped evidence so battlecards do not go stale silently.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Competitor Set (2-5 Players)** | Direct rivals, legacy incumbents, or DIY alternatives (e.g., spreadsheets) relevant to target buyers. |
| **Core Evaluation Workflows** | The 5 to 8 critical jobs-to-be-done or buyer evaluation criteria to benchmark. |
| **Evidence Sources** | Sandbox trials, public documentation, pricing pages, G2/Capterra reviews, and win/loss deal notes. |
| **Strategic Goal** | Whether the teardown drives roadmap prioritization, sales battlecards, or repositioning. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Competitor Set (2-5 Players)": "<Direct rivals, legacy incumbents, or DIY alterna>",
  "Core Evaluation Workflows": "<The 5 to 8 critical jobs-to-be-done or buyer eva>",
  "Evidence Sources": "<Sandbox trials, public documentation, pricing pa>",
  "Strategic Goal": "<Whether the teardown drives roadmap prioritizati>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Buyer-Weighted Evaluation Criteria
  - List key capabilities grouped by workflow stage, onboarding/UX, integrations, security/compliance, and pricing transparency.
  - Weight each criterion by how strongly it influences win/loss decisions in your target segment.

### Step 2: Execute Hands-On Workflow Teardowns
  - Sign up for trial/sandbox accounts or review live product docs to score each competitor on a 0-3 maturity scale (0=Absent, 1=Basic/Workaround, 2=Solid, 3=Best-in-Class).
  - Record concrete friction points (clicks, setup time, paywall traps, hidden enterprise fees) with date-stamped notes.

### Step 3: Build the Capability Gap Matrix
  - Assemble the comparison matrix showing scores, pricing tiers, and verified caveats per competitor.
  - Highlight Parity Gaps (where rivals lead on high-weight criteria) and Moats (where your product uniquely excels).

### Step 4: Classify Strategic Responses
  - Tag each gap as: Match (table-stakes blocker), Leapfrog (redefine the workflow), or Ignore (serves a different persona).
  - Flag any competitor strengths that are actually bloated complexity hurting their UX.

### Step 5: Publish Roadmap Inputs and Sales Battlecards
  - Distill top 3 'Why We Win' and 'Where We Lose / How to Handle' talking points for Sales and CS.
  - Set a quarterly refresh owner so pricing and feature claims stay accurate.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- No Unverified Checkmarks: Every cell in the matrix must cite a source (sandbox test, docs URL, or dated customer call).
- Anti-Feature-Parity Rule: Never copy a competitor feature solely because it exists on their pricing page; require win/loss or JTBD evidence.
- 4-Level Scoring Scale: Use 0 (None), 1 (Limited/Manual), 2 (Complete), 3 (Differentiated) instead of misleading Yes/No booleans.
- Freshness TTL: Competitive matrices expire after 90 days unless re-verified.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Relying on competitor marketing claims instead of testing actual product limits and hidden paywalls.
- [!] Building a 100-row feature checklist that leads to reactive feature-chasing instead of differentiation.
- [!] Ignoring non-consumption or spreadsheet workarounds, which are often the #1 competitor in SMB/mid-market.
- [!] Over-indexing on a single lost deal anecdote instead of aggregated win/loss patterns.

### Verification Checklist
- [ ] Weighted competitive capability matrix (0-3 scale) with date-stamped evidence notes.
- [ ] Pricing and packaging comparison across comparable customer tiers.
- [ ] Strategic classification of gaps into Match, Leapfrog, or Intentional Ignore.
- [ ] Concise 1-page Sales/CS battlecard summarizing win themes and objection handling.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-competitive-feature-matrix.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-competitive-feature-matrix` (Windows) or `~/.gemini/config/plugins/pmg-competitive-feature-matrix` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-competitive-feature-matrix/` into `.agents/skills/pmg-competitive-feature-matrix` or `.claude/skills/pmg-competitive-feature-matrix`.

### Repository Layout / Cấu trúc tệp
```text
pmg-competitive-feature-matrix/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-competitive-feature-matrix/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
