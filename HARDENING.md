# Hardening

- **Current:** Prototype (audit 2026-12-22)
- **Target:** Demo-grade

Standard: PortLev Engineering Standard v1.5, section 0. This repo ships Markdown
skills and 2 installers. It has no server, no database, no accounts and no
model calls of its own.

| Rule | Evidence |
|---|---|
| S1 no secrets in tree or history | 2026-12-22 regex scan of all branches found no keys or tokens (not a gitleaks run) |
| S2 | No user data, no server |
| R9 | Installers move an existing skill to `~/.claude/skills-backup/` before writing |
| L1, L2 | `docs/LANGUAGE.md`, draft pending Yuri's approval |
| W11 | README names what each skill does and how to get it |
| Checks | `python3 .github/scripts/validate_skills.py`, `bash tests/test_install.sh` |

## Open

1. No LICENSE file, so others have no stated right to reuse the content. Yuri's decision.
2. `install.ps1` has no test: no PowerShell on the machine used for the audit.
3. No eval of what the skills make an agent do. Needed before Demo-grade is claimed.
4. `fable-mode` states cost savings for model routing with no measurement behind them.
5. GitHub Actions is off (billing), so run the 2 checks by hand before a merge.
