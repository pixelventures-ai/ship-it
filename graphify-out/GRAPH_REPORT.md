# Graph Report - /Users/ahamade/Documents/GitHub/ship-it  (2026-07-31)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 35 nodes · 42 edges · 4 communities
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 3 edges (avg confidence: 0.78)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- AI Tools and Dashboards
- install.sh
- ship-it Skill (check, commit & push workflow)
- React/Next.js Best-Practices Pass (Step 3, advisory)

## God Nodes (most connected - your core abstractions)
1. `Graphify Hub` - 14 edges
2. `ship-it Skill (check, commit & push workflow)` - 11 edges
3. `install.sh script` - 4 edges
4. `install_one()` - 3 edges
5. `Skill Shadowing Principle (global overrides project)` - 3 edges
6. `Optional push-commit Alias (opt-in)` - 3 edges
7. `React/Next.js Best-Practices Pass (Step 3, advisory)` - 3 edges
8. `print_help()` - 2 edges
9. `guard_dest()` - 2 edges
10. `uninstall_one()` - 2 edges

## Surprising Connections (you probably didn't know these)
- `ship-it README (project overview)` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md
- `Skill Shadowing Principle (global overrides project)` --conceptually_related_to--> `Project-Local /ship Skills (coexistence)`  [INFERRED]
  README.md → ship-it/SKILL.md
- `install.sh Installer` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md
- `push-commit Alias Skill` --references--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  aliases/push-commit/SKILL.md → ship-it/SKILL.md
- `Skill Shadowing Principle (global overrides project)` --rationale_for--> `ship-it Skill (check, commit & push workflow)`  [EXTRACTED]
  README.md → ship-it/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Graphify Hub Repositories** — woodwiki_repo, claude_os_repo, ai_ops_dashboard_repo, cabinet_designer_repo, project_ops_plan_repo, claude_chat_repo, ship_it_repo, claude_worklog_skill_repo, claude_token_savings_dashboard_repo, beeco_repo, vercel_react_best_practices_repo, claude_seo_repo [EXTRACTED 1.00]
- **Ship-it Six-Step Workflow** — ship_it_skill_ship_it, ship_it_skill_toolchain_detection, ship_it_skill_secret_scan, ship_it_skill_react_best_practices_pass, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [EXTRACTED 1.00]
- **Skill-Shadowing-Aware Naming Strategy** — readme_skill_shadowing, ship_it_skill_ship_it, readme_push_commit_alias, ship_it_skill_project_local_ship [EXTRACTED 1.00]
- **Commit Safety Rails** — ship_it_skill_secret_scan, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [INFERRED 0.85]

## Communities (4 total, 0 thin omitted)

### Community 0 - "AI Tools and Dashboards"
Cohesion: 0.13
Nodes (15): ai-ops-dashboard, beeco, cabinet-designer, claude-chat, Graphify Hub, graphify query, claude-os, refresh-hub.sh (+7 more)

### Community 3 - "install.sh"
Cohesion: 0.60
Nodes (5): guard_dest(), install_one(), print_help(), install.sh script, uninstall_one()

### Community 4 - "ship-it Skill (check, commit & push workflow)"
Cohesion: 0.29
Nodes (10): push-commit Alias Skill, install.sh Installer, Optional push-commit Alias (opt-in), Skill Shadowing Principle (global overrides project), Co-Author Trailer Convention (Step 4), Never Force-Push Rule (Step 5), Project-Local /ship Skills (coexistence), Secret Scan Before Staging (Step 2) (+2 more)

### Community 6 - "React/Next.js Best-Practices Pass (Step 3, advisory)"
Cohesion: 0.50
Nodes (4): ship-it README (project overview), vercel-react-best-practices Companion Skill, React/Next.js Best-Practices Pass (Step 3, advisory), Toolchain Auto-Detection (Step 1 pre-flight checks)

## Knowledge Gaps
- **16 isolated node(s):** `Co-Author Trailer Convention (Step 4)`, `Never Force-Push Rule (Step 5)`, `graphify query`, `refresh-hub.sh`, `woodwiki` (+11 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ship-it Skill (check, commit & push workflow)` connect `ship-it Skill (check, commit & push workflow)` to `React/Next.js Best-Practices Pass (Step 3, advisory)`?**
  _High betweenness centrality (0.118) - this node is a cross-community bridge._
- **Why does `React/Next.js Best-Practices Pass (Step 3, advisory)` connect `React/Next.js Best-Practices Pass (Step 3, advisory)` to `ship-it Skill (check, commit & push workflow)`?**
  _High betweenness centrality (0.011) - this node is a cross-community bridge._
- **What connects `Co-Author Trailer Convention (Step 4)`, `Never Force-Push Rule (Step 5)`, `graphify query` to the rest of the system?**
  _16 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `AI Tools and Dashboards` be split into smaller, more focused modules?**
  _Cohesion score 0.13333333333333333 - nodes in this community are weakly interconnected._