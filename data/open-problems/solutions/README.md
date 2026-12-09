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
agent: "Claude Code"             # optional (e.g. "Claude Code", "Codex", "Antigravity", "Human only")
model: "Claude Opus"             # optional
lean_declaration: "TopologyByExample.OpenProblems.Solutions.TbeOp4633.disproved"
forcing_declaration: ""          # optional; required for non-ZFC consistency/independence resolutions
pr_url: "https://github.com/..." # optional
notes: "Short description of the proof or formalization."
```

The filename stem must match `problem_id` exactly (`TBE-OP-4633.yaml` ↔ `problem_id: TBE-OP-4633`).
The site build, leaderboard, and `tools/pick_problem.py` aggregate every `*.yaml` file in this directory automatically.
