# Graph Report - ship-it  (2026-06-11)

## Corpus Check
- 5 files · ~2,001 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 40 nodes · 44 edges · 8 communities (7 shown, 1 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 3 edges (avg confidence: 0.78)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `44e2136c`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- [[_COMMUNITY_push-commit Skill Rules|push-commit Skill Rules]]
- [[_COMMUNITY_Installer Script Internals|Installer Script Internals]]
- [[_COMMUNITY_Companion Skills & Toolchain|Companion Skills & Toolchain]]
- [[_COMMUNITY_Community 3|Community 3]]
- [[_COMMUNITY_Community 4|Community 4]]
- [[_COMMUNITY_Community 5|Community 5]]
- [[_COMMUNITY_Community 6|Community 6]]

## God Nodes (most connected - your core abstractions)
1. `ship-it Skill (check, commit & push workflow)` - 11 edges
2. `ship-it` - 7 edges
3. `Ship It — Check, Commit & Push (any project)` - 7 edges
4. `install.sh script` - 4 edges
5. `install_one()` - 3 edges
6. `Skill Shadowing Principle (global overrides project)` - 3 edges
7. `Optional push-commit Alias (opt-in)` - 3 edges
8. `React/Next.js Best-Practices Pass (Step 3, advisory)` - 3 edges
9. `print_help()` - 2 edges
10. `guard_dest()` - 2 edges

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
- **Ship-it Six-Step Workflow** — ship_it_skill_ship_it, ship_it_skill_toolchain_detection, ship_it_skill_secret_scan, ship_it_skill_react_best_practices_pass, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [EXTRACTED 1.00]
- **Skill-Shadowing-Aware Naming Strategy** — readme_skill_shadowing, ship_it_skill_ship_it, readme_push_commit_alias, ship_it_skill_project_local_ship [EXTRACTED 1.00]
- **Commit Safety Rails** — ship_it_skill_secret_scan, ship_it_skill_stage_by_name, ship_it_skill_no_force_push [INFERRED 0.85]

## Communities (8 total, 1 thin omitted)

### Community 0 - "push-commit Skill Rules"
Cohesion: 0.40
Nodes (5): push-commit Alias Skill, install.sh Installer, Optional push-commit Alias (opt-in), Skill Shadowing Principle (global overrides project), Project-Local /ship Skills (coexistence)

### Community 1 - "Installer Script Internals"
Cohesion: 0.60
Nodes (5): guard_dest(), install_one(), print_help(), uninstall_one(), install.sh script

### Community 2 - "Companion Skills & Toolchain"
Cohesion: 0.50
Nodes (4): ship-it README (project overview), vercel-react-best-practices Companion Skill, React/Next.js Best-Practices Pass (Step 3, advisory), Toolchain Auto-Detection (Step 1 pre-flight checks)

### Community 3 - "Community 3"
Cohesion: 0.25
Nodes (7): Install, License, Optional `push-commit` alias, React/Next.js best-practices pass, ship-it, Usage, Why the name is `ship-it` and not `ship`

### Community 4 - "Community 4"
Cohesion: 0.25
Nodes (7): Ship It — Check, Commit & Push (any project), Step 1: Pre-flight checks (auto-detected), Step 2: Review changes, Step 3: React/Next.js best-practices pass (optional), Step 4: Stage & commit, Step 5: Push, Step 6: Confirm

### Community 5 - "Community 5"
Cohesion: 0.50
Nodes (5): Co-Author Trailer Convention (Step 4), Never Force-Push Rule (Step 5), Secret Scan Before Staging (Step 2), ship-it Skill (check, commit & push workflow), Stage Files By Name (never git add -A) (Step 4)

## Knowledge Gaps
- **15 isolated node(s):** `Cross-repo knowledge (graphify hub)`, `Why the name is `ship-it` and not `ship``, `Install`, `Usage`, `React/Next.js best-practices pass` (+10 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ship-it Skill (check, commit & push workflow)` connect `Community 5` to `push-commit Skill Rules`, `Companion Skills & Toolchain`?**
  _High betweenness centrality (0.089) - this node is a cross-community bridge._
- **What connects `Cross-repo knowledge (graphify hub)`, `Why the name is `ship-it` and not `ship``, `Install` to the rest of the system?**
  _15 weakly-connected nodes found - possible documentation gaps or missing edges._