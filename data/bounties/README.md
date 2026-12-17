# Obstruction Bounties

This directory holds **obstruction bounties** targeting minimal property tuples
that block progress on the combinatorial classification of topological spaces.

All obstruction bounties live in the unified **`TBE-OP-*`** open-problems
namespace so every bounty has a formal Lean 4 statement, kernel-checked
resolution semantics, and its own page under `problems/tbe-op-*.html`:

- **Catalogue-linked bounties (`catalogue-bounties.yaml`):**
  Generated mechanically by `uv run tools/scoring.py sync-bounties` from the
  compiled Lean open-problems catalogue (`notes/open-problems-survey/catalogue.json`)
  via `topology_by_example.problem_terms`. Every open or half-solved problem
  whose formal Lean statement is an exact conjunction of canonical properties
  (including De Morgan flattening and verified Lean aliases) automatically
  becomes an obstruction bounty linked 1-to-1 to its `TBE-OP-*` record:
  - **No double-counting:** solving `TBE-OP-*` via `data/open-problems/solutions/`
    automatically claims the bounty; the leaderboard counts the base rating
    under Open Problems plus only the priority/tier multiplier uplift under
    Bounties (for awards dated on or after `bounty_since`), on top of any
    logarithmic row-resolution bits closed across the full property set.
  - **Multipliers:** Tier S = `5×`; Tier A = `4×` in priority studies or `main`
    (`3×` otherwise); Tier B = `2×` in priority studies or `main` (`1×`
    otherwise); Tier C = `1×`.
- **Adding new study-sink bounties:** Whenever the profile DAG identifies a
  genuinely open study-sink obstruction not yet in `catalogue.json`, formalize
  it first as a `TBE-OP-*` open problem (with a Lean `Prop` declaration and
  catalogue entry), then run `uv run tools/scoring.py sync-bounties`.

## Rules

- **No bounties on newly added properties:** Every property in `literals` must
  be past the 7-day new-property cooldown at `created_date`.
- **Half claims:** Proving one direction consistent with ZFC earns half the
  bounty and leaves the remaining half open.
- **Immutability:** Once a claim is recorded, its pinned points are never
  reduced or rewritten.
