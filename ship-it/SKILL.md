---
name: ship-it
description: Run a project's checks, then commit and push. Auto-detects the toolchain (Node via pnpm/npm/yarn/bun, Rust, Go, Python, or a Makefile) and runs whatever checks actually exist before committing. Use when the user wants to commit, push, or "ship" their work in any repository.
argument-hint: "[commit message]"
allowed-tools: Bash(git *), Bash(pnpm *), Bash(npm *), Bash(yarn *), Bash(bun *), Bash(npx *), Bash(tsc *), Bash(make *), Bash(cargo *), Bash(go *), Bash(python *), Bash(python3 *), Bash(uv *), Bash(pytest *), Bash(ruff *), Bash(mypy *), Bash(flake8 *)
---

# Ship It — Check, Commit & Push (any project)

A project-agnostic "ship" workflow: detect the repo's toolchain, run the checks
that actually exist, then commit and push — with the safety rails on.

> **Pairs with project-local `ship` skills.** Some repos ship their own
> `.claude/skills/ship/SKILL.md` with project-specific checks (e.g. an SEO audit).
> That repo's `/ship` and this global `/ship-it` are **different commands** and
> coexist — use the repo's own `/ship` inside that repo, and `/ship-it` everywhere
> else. This global skill is named `/ship-it` specifically so it sits alongside a
> repo-local `/ship` rather than overriding it.

If the user provided a commit message, use it: $ARGUMENTS
If no message was provided, generate one from the staged changes.

## Step 1: Pre-flight checks (auto-detected)

Run the checks that exist for **this** repo, **sequentially** — stop at the first
failure, fix it, then continue. Never disable a rule, add `--no-verify`, or skip a
check just to make it pass.

First, detect the toolchain by inspecting the repo root, then run what applies.
**Only run a command that the repo actually defines** — read `package.json`'s
`scripts` / the `Makefile`'s targets first; don't invent commands.

| If present | Run, in order (skip anything not defined) |
|---|---|
| `package.json` | the package manager's `typecheck`/`type-check`, `lint`, `test`, and `build` scripts that exist. If none exist but `typescript` is a dependency or a `tsconfig.json` is present, run `tsc --noEmit`. |
| `Cargo.toml` | `cargo fmt --check`, `cargo clippy -- -D warnings`, `cargo test`, `cargo build` |
| `go.mod` | `go vet ./...`, `go test ./...`, `go build ./...` |
| `pyproject.toml` / `setup.py` | `ruff check` (or `flake8`), `mypy` if configured, then `pytest` |
| `Makefile` with a `ci`/`check`/`lint`/`test` target | run the most complete of those targets |

Pick the package manager from the lockfile: `pnpm-lock.yaml` → pnpm, `yarn.lock` →
yarn, `bun.lockb` → bun, otherwise npm.

If the repo has **no detectable checks** (e.g. a docs- or config-only repo), say so
and continue — a clean commit + push with no checks is fine in that case.

## Step 2: Review changes

1. `git status` — see every changed/untracked file
2. `git diff` and `git diff --staged` — read the actual changes
3. `git log --oneline -5` — match the repo's commit-message style

Before staging, scan for anything that must **not** be committed:

- `.env`, credentials, API keys, tokens, private keys, `*.pem`
- `node_modules/`, build output (`.next/`, `dist/`, `build/`, `target/`, `__pycache__/`)
- Lockfile churn with no matching manifest change

If you spot a secret, **stop and tell the user** — do not commit it.

## Step 3: React/Next.js best-practices pass (optional)

Run this **only if** the repo is React or Next.js (`react` or `next` in
`package.json` dependencies) **and** the diff touches component/page files
(`.jsx` / `.tsx` / `.js` / `.ts`). Otherwise skip this step entirely.

If the **`vercel-react-best-practices`** skill is installed, apply it to the changed
React/Next.js files from Step 2 — prioritise the high-impact rules (data-fetching
waterfalls, bundle size, server-side performance, needless re-renders). This pass is
**advisory, not a gate**:

- Surface any clear violation with the specific rule name and a one-line fix.
- Apply obvious, low-risk fixes — then re-run the relevant Step 1 check on them.
- For judgement calls, list them for the user; do **not** block the commit.

If that skill is **not installed**, say so in one line and continue. Never fail the
ship because of this pass.

## Step 4: Stage & commit

1. Stage only the files you reviewed in Step 2, **by name** — never `git add -A`
   or `git add .` (avoids sweeping in stray or generated files).
2. Commit with a clear message in the repo's existing style.
3. End the message with the co-author trailer:

```bash
git commit -m "$(cat <<'EOF'
<commit message here>

Co-Authored-By: Claude <noreply@anthropic.com>
EOF
)"
```

## Step 5: Push

1. `git status -sb` — does the current branch track a remote?
2. No upstream → `git push -u origin <branch>`. Upstream exists → `git push`.
3. **Never force-push.** If the push is rejected, `git pull --rebase`, resolve any
   conflicts, then push again.
4. If you're on the default branch (`main`/`master`) and the change is risky or
   outward-facing, confirm with the user before pushing.

## Step 6: Confirm

Report back:

- Which checks ran and passed (or that the repo had none)
- Any React/Next.js best-practices findings from Step 3 (or that it was skipped)
- What was committed (files + a one-line summary)
- The branch and remote it was pushed to
- The commit hash
