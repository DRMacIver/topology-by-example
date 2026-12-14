# Verified open-problem resolutions

Each file in this directory records one Lean-verified resolution of a problem from
`notes/open-problems-survey/catalogue.json`, named `<PROBLEM-ID>.yaml` (for example,
`TBE-OP-4824.yaml`). Using one file per problem avoids merge conflicts when multiple
contributors or pull requests resolve different problems concurrently.

## How to add a resolution

1. Formalize a complete Lean 4 proof of `P` or `¬ P` in a new file under
   `lean/TopologyByExample/OpenProblems/Solutions/` (without modifying the target statement),
   with zero `sorry` and only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
   For non-ZFC consistency or independence results (`Type C`), include a formalized forcing
   notion building on the CTM forcing library under `lean/TopologyByExample/Forcing/` (and/or
   `lean/Textbooks/Halbeisen/`).
   - Use **your own name** in `Copyright` and `Authors:`, and an honest AI disclosure in the
     module docstring naming the AI system and the human who directed it (see `AGENTS.md`).
   - Do **not** edit `lean/TopologyByExample.lean` or `lean/TopologyByExample/OpenProblems/Solutions.lean`:
     `lean/lakefile.toml` discovers and builds all modules under `OpenProblems/Solutions/` automatically.
2. Verify locally:
   ```sh
   cd lean
   lake exe cache get
   lake build --wfail
   lake lint -- --no-build TopologyByExample.OpenProblems.Solutions.<YourModule>
   ```
3. Add `data/open-problems/solutions/<PROBLEM-ID>.yaml` with a single YAML mapping:

```yaml
problem_id: TBE-OP-4633
resolution: disproved            # proved | disproved | consistent | independent | literature_resolution
date: "2026-12-08"
contributor: "Your Name"
github: "your-github-handle"     # optional
agent: "Claude Code"             # optional harness (e.g. "Claude Code", "Codex", "Antigravity", "Human only")
model: "Claude Opus 5.5"         # model name(s) only; see formatting rules below
lean_declaration: "TopologyByExample.OpenProblems.Solutions.TbeOp4633.disproved"
forcing_declaration: ""          # optional; required for non-ZFC consistency/independence resolutions
pr_url: "https://github.com/..." # optional
notes: "Short description of the proof or formalization."
points: 120                      # the award, pinned when solved; see "Leaderboard points"
points_waived: false             # optional; see below
```

With `points_waived: true` the problem is marked solved everywhere, but the resolution adds 0 points to
every leaderboard total (contributor and model boards); its page shows the resolution with points waived.

The filename stem must match `problem_id` exactly (`TBE-OP-4633.yaml` ↔ `problem_id: TBE-OP-4633`).
The site build, leaderboard, and `tools/pick_problem.py` aggregate every `*.yaml` file in this directory automatically.

### Leaderboard points

The problem page shows the award for a verified resolution. The
[rating rubric](../../../notes/open-problems-survey/README.md#rating-an-open-problem)
explains how importance and mathematical difficulty determine it. Leave ratings out
of solution submissions. Each record pins its award in `points`: the problem's
rating in the catalogue as it stands before the change that solves it (the points
shown on the problem page). Awards never change afterwards, whatever happens to
the rating; solutions recorded before the scoring change keep their original
points through the catalogue's `legacy_points` and need no `points` key. On pull
requests CI runs `tools/check_solution_points.py --base <base>`, which fails if an
existing award changes or a new record's pin differs from the base catalogue's
rating (so re-rating a problem in the change that solves it gains nothing). Both
leaderboards use the same award.

### Formatting the `model` field

The leaderboard displays and groups entries by `model` (falling back to `agent` only when `model` is omitted):

- List **only the AI model name(s)**, including the version when known (e.g. `"Claude Opus 5.5"`, `"Gemini 4 Neon"`, `"GPT-6"`).
- Do **not** include the agent harness (put that in `agent` if you want to record it), reasoning-effort settings (such as `(High)` or `(XHigh)`), or role/workflow parentheticals (such as `(coordinator)`, `(workers)`, or `(proof)` — record detailed role attribution in `notes` instead).
- When multiple models contributed, list the distinct model names separated by ` / ` in alphabetical order (e.g. `"Claude Fable 5.2 / Claude Opus"` or `"Claude Fable 5.2 / Claude Opus / GPT-6.2 Astra"`).
- For purely human proofs with no AI assistance, omit `model` and set `agent: "Human only"`.

## Statements that are boring as printed

If a Lean statement differs from its source or exploits a formalization vacuity, report or fix it as a bug rather than claiming credit. By contrast, if a statement faithfully reflects the printed source and turns out to have a trivial or degenerate answer because the source itself omitted an apparently intended hypothesis:

- Verified resolutions of the statement as printed still earn full leaderboard points; do not retroactively alter the original statement to invalidate prior resolutions.
- When we notice that adding the probably-intended hypothesis makes the question genuinely interesting and still open (not also trivially settled or already resolved in the literature), add one or more new catalogue entries linked via `"follow_up_to": "<ORIGINAL-ID>"` with fresh `TBE-OP-XXXX` IDs and Lean `Prop` declarations (if it is unclear which hypothesis was intended and several variants are clearly interesting, adding a couple is welcome). Contributors resolving an as-printed statement are welcome to note any candidate intended hypotheses in their PR.
