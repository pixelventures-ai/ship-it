# Graph Report - .  (2026-06-09)

## Corpus Check
- Corpus is ~1,922 words - fits in a single context window. You may not need a graph.

## Summary
- 20 nodes · 28 edges · 3 communities
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 3 edges (avg confidence: 0.78)
- Token cost: 47,826 input · 0 output

## Community Hubs (Navigation)
- [[_COMMUNITY_push-commit Skill Rules|push-commit Skill Rules]]
- [[_COMMUNITY_Installer Script Internals|Installer Script Internals]]
- [[_COMMUNITY_Companion Skills & Toolchain|Companion Skills & Toolchain]]

## God Nodes (most connected - your core abstractions)
1. `ship-it Skill (check, commit & push workflow)` - 11 edges
2. `install.sh script` - 4 edges
3. `install_one()` - 3 edges
4. `Skill Shadowing Principle (global overrides project)` - 3 edges
5. `Optional push-commit Alias (opt-in)` - 3 edges
6. `React/Next.js Best-Practices Pass (Step 3, advisory)` - 3 edges
7. `print_help()` - 2 edges
8. `guard_dest()` - 2 edges
9. `uninstall_one()` - 2 edges
10. `ship-it README (project overview)` - 2 edges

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
- **Ship-it Six-Step Workflow** — ship_it_skill_ship_it, ship_it_skill_toolchain_detection, ship_it_skill_secret_scan, ship_it_skill_react_best_practices_pass, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [EXTRACTED 1.00]
- **Skill-Shadowing-Aware Naming Strategy** — readme_skill_shadowing, ship_it_skill_ship_it, readme_push_commit_alias, ship_it_skill_project_local_ship [EXTRACTED 1.00]
- **Commit Safety Rails** — ship_it_skill_secret_scan, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [INFERRED 0.85]

## Communities (3 total, 0 thin omitted)

### Community 0 - "push-commit Skill Rules"
Cohesion: 0.29
Nodes (10): push-commit Alias Skill, install.sh Installer, Optional push-commit Alias (opt-in), Skill Shadowing Principle (global overrides project), Co-Author Trailer Convention (Step 4), Never Force-Push Rule (Step 5), Project-Local /ship Skills (coexistence), Secret Scan Before Staging (Step 2) (+2 more)

### Community 1 - "Installer Script Internals"
Cohesion: 0.60
Nodes (5): guard_dest(), install_one(), print_help(), uninstall_one(), install.sh script

### Community 2 - "Companion Skills & Toolchain"
Cohesion: 0.50
Nodes (4): ship-it README (project overview), vercel-react-best-practices Companion Skill, React/Next.js Best-Practices Pass (Step 3, advisory), Toolchain Auto-Detection (Step 1 pre-flight checks)

## Knowledge Gaps
- **2 isolated node(s):** `Co-Author Trailer Convention (Step 4)`, `Never Force-Push Rule (Step 5)`
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ship-it Skill (check, commit & push workflow)` connect `push-commit Skill Rules` to `Companion Skills & Toolchain`?**
  _High betweenness centrality (0.386) - this node is a cross-community bridge._
- **Why does `React/Next.js Best-Practices Pass (Step 3, advisory)` connect `Companion Skills & Toolchain` to `push-commit Skill Rules`?**
  _High betweenness centrality (0.035) - this node is a cross-community bridge._
- **Why does `ship-it README (project overview)` connect `Companion Skills & Toolchain` to `push-commit Skill Rules`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **What connects `Co-Author Trailer Convention (Step 4)`, `Never Force-Push Rule (Step 5)` to the rest of the system?**
  _2 weakly-connected nodes found - possible documentation gaps or missing edges._