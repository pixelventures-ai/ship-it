# ship-it

A portable [Claude Code](https://code.claude.com) skill: run a project's checks,
then commit and push — in **any** repo. `/ship-it` auto-detects the toolchain
(Node via pnpm/npm/yarn/bun, Rust, Go, Python, or a `Makefile`), runs only the
checks that actually exist, scans for secrets, stages by name, commits with a
co-author trailer, and pushes without ever force-pushing.

Install once, use it from any project with `/ship-it` (or `/ship-it "your commit message"`).

## Why the name is `ship-it` and not `ship`

In Claude Code, when two skills share a name across levels, **personal/global
skills override project ones** ([docs](https://code.claude.com/docs/en/skills#where-skills-live)).
So a *global* skill named `ship` would shadow any repo's own `.claude/skills/ship/`
— including project-specific ones with custom checks. Naming the global skill
`ship-it` keeps it distinct, so it coexists with a repo's local `/ship` instead of
clobbering it:

- Inside a repo that has its own `/ship` → use that repo's `/ship`.
- Everywhere else → use the global `/ship-it`.

The same reasoning is why the optional `push-commit` alias is **not** installed by
default (see below).

## Install

```bash
git clone https://github.com/BespokeWoodcraftStudio/ship-it.git
cd ship-it
./install.sh
```

`install.sh` symlinks the skill into `~/.claude/skills/ship-it`, so a `git pull`
later updates the installed skill automatically. It's idempotent — safe to re-run.

| Command | What it does |
|---|---|
| `./install.sh` | Global install → `~/.claude/skills/ship-it` (symlink). Available in every repo. |
| `./install.sh --copy` | Copy the files instead of symlinking (use if you don't want a live link). |
| `./install.sh --project [DIR]` | Install into `<DIR>/.claude/skills/ship-it` only (DIR defaults to the current git repo). |
| `./install.sh --with-alias` | **Also** install the optional `/push-commit` alias (see warning below). |
| `./install.sh --force` | Replace an existing `ship-it` dir that this script didn't create (it refuses to clobber by default). |
| `./install.sh --uninstall` | Remove `ship-it` **and** the `push-commit` alias if present. |

## Usage

```
/ship-it
/ship-it Fix the off-by-one in the pagination helper
```

It runs the [five steps](ship-it/SKILL.md): auto-detected checks → review →
stage by name → commit → push → confirm.

## Optional `push-commit` alias

`aliases/push-commit/` is a one-line skill that just forwards to `/ship-it`, for
muscle memory if you're used to typing `/push-commit`. It is **opt-in** because a
global `push-commit` would shadow any repo's local `push-commit` skill the same way
`ship` would. Install it only if no repo you work in defines its own:

```bash
./install.sh --with-alias
```

## License

MIT © 2026 Ahmed Hamade. See [LICENSE](LICENSE).
