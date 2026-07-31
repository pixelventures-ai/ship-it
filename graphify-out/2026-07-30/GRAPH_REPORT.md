# Graph Report - /Users/ahamade/Documents/GitHub/ship-it  (2026-07-30)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 52 nodes · 56 edges · 8 communities
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 3 edges (avg confidence: 0.78)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- AI Tools and Dashboards
- ship-it
- Ship It — Check, Commit & Push (any project)
- install.sh
- Optional push-commit Alias (opt-in)
- ship-it Skill (check, commit & push workflow)
- React/Next.js Best-Practices Pass (Step 3, advisory)

## God Nodes (most connected - your core abstractions)
1. `Graphify Hub` - 14 edges
2. `ship-it Skill (check, commit & push workflow)` - 11 edges
3. `ship-it` - 7 edges
4. `Ship It — Check, Commit & Push (any project)` - 7 edges
5. `install.sh script` - 4 edges
6. `install_one()` - 3 edges
7. `Skill Shadowing Principle (global overrides project)` - 3 edges
8. `Optional push-commit Alias (opt-in)` - 3 edges
9. `React/Next.js Best-Practices Pass (Step 3, advisory)` - 3 edges
10. `print_help()` - 2 edges

## Surprising Connections (you probably didn't know these)
- `ship-it README (project overview)` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md
- `install.sh Installer` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md
- `push-commit Alias Skill` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  aliases/push-commit/SKILL.md → ship-it/SKILL.md
- `Skill Shadowing Principle (global overrides project)` --conceptually_related_to--> `Project-Local /ship Skills (coexistence)`  [INFERRED]
  README.md → ship-it/SKILL.md
- `Skill Shadowing Principle (global overrides project)` --rationale_for--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Graphify Hub Repositories** — woodwiki_repo, claude_os_repo, ai_ops_dashboard_repo, cabinet_designer_repo, project_ops_plan_repo, claude_chat_repo, ship_it_repo, claude_worklog_skill_repo, claude_token_savings_dashboard_repo, beeco_repo, vercel_react_best_practices_repo, claude_seo_repo [EXTRACTED 1.00]
- **Ship-it Six-Step Workflow** — ship_it_skill_ship_it, ship_it_skill_toolchain_detection, ship_it_skill_secret_scan, ship_it_skill_react_best_practices_pass, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [EXTRACTED 1.00]
- **Skill-Shadowing-Aware Naming Strategy** — readme_skill_shadowing, ship_it_skill_ship_it, readme_push_commit_alias, ship_it_skill_project_local_ship [EXTRACTED 1.00]
- **Commit Safety Rails** — ship_it_skill_secret_scan, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [INFERRED 0.85]

## Communities (8 total, 0 thin omitted)

### Community 0 - "AI Tools and Dashboards"
Cohesion: 0.13
Nodes (15): ai-ops-dashboard, beeco, cabinet-designer, claude-chat, Graphify Hub, graphify query, claude-os, refresh-hub.sh (+7 more)

### Community 1 - "ship-it"
Cohesion: 0.25
Nodes (7): Install, License, Optional `push-commit` alias, React/Next.js best-practices pass, ship-it, Usage, Why the name is `ship-it` and not `ship`

### Community 2 - "Ship It — Check, Commit & Push (any project)"
Cohesion: 0.25
Nodes (7): Ship It — Check, Commit & Push (any project), Step 1: Pre-flight checks (auto-detected), Step 2: Review changes, Step 3: React/Next.js best-practices pass (optional), Step 4: Stage & commit, Step 5: Push, Step 6: Confirm

### Community 3 - "install.sh"
Cohesion: 0.60
Nodes (5): guard_dest(), install_one(), print_help(), uninstall_one(), install.sh script

### Community 4 - "Optional push-commit Alias (opt-in)"
Cohesion: 0.40
Nodes (5): push-commit Alias Skill, install.sh Installer, Optional push-commit Alias (opt-in), Skill Shadowing Principle (global overrides project), Project-Local /ship Skills (coexistence)

### Community 5 - "ship-it Skill (check, commit & push workflow)"
Cohesion: 0.50
Nodes (5): Co-Author Trailer Convention (Step 4), Never Force-Push Rule (Step 5), Secret Scan Before Staging (Step 2), ship-it Skill (check, commit & push workflow), Stage Files By Name (never git add -A) (Step 4)

### Community 6 - "React/Next.js Best-Practices Pass (Step 3, advisory)"
Cohesion: 0.50
Nodes (4): ship-it README (project overview), vercel-react-best-practices Companion Skill, React/Next.js Best-Practices Pass (Step 3, advisory), Toolchain Auto-Detection (Step 1 pre-flight checks)

## Knowledge Gaps
- **28 isolated node(s):** `Why the name is `ship-it` and not `ship``, `Install`, `Usage`, `React/Next.js best-practices pass`, `Optional `push-commit` alias` (+23 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ship-it Skill (check, commit & push workflow)` connect `ship-it Skill (check, commit & push workflow)` to `Optional push-commit Alias (opt-in)`, `React/Next.js Best-Practices Pass (Step 3, advisory)`?**
  _High betweenness centrality (0.052) - this node is a cross-community bridge._
- **What connects `Why the name is `ship-it` and not `ship``, `Install`, `Usage` to the rest of the system?**
  _28 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AI Tools and Dashboards` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._