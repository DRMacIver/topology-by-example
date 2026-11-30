# Parcel S8: the Tychonoff plank and ω₁ × [0, ω₁]

Brief for one agent. Size: **medium** (2 constructed rows, one medium proof, one transport). Depends on:
parcel S7 (the rows `omega-one-plus-one` and `fort-countable`, and its lemma `OnePoint W ≃ₜ WithTop W`);
parcel R (or S7's rows promoted) for the checks. The Lean can start at once on `WithTop` types.

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Values", "Results", "Adding a space"); `content/STYLE.md`;
`lean/TopologyByExample/Theorems/PlankNotNormal.lean` and `TopologyByExample.OmegaOne.not_normalSpace_prod_withTop`;
research §1.2–§1.3, §4.

## Rows

| id | construction | Lean type | π-Base / book | asserted |
|---|---|---|---|---|
| `tychonoff-plank` | `product(omega-one-plus-one, fort-countable)` | `OnePoint OmegaOne × OnePoint ℕ` | S78, #86 | ¬completely normal |
| `omega-one-times-successor` | `product(omega-one, omega-one-plus-one)` | `OmegaOne × OnePoint OmegaOne` | S218 | ¬normal |

Everything else is derived (research §1.2): the plank is compact Hausdorff, hence normal, not first
countable, scattered; ω₁ × [0, ω₁] is countably compact, countably paracompact, not Lindelöf.

## The proofs

- **¬normal for ω₁ × [0, ω₁]** (easy once S7's lemma exists): transport `OmegaOne.not_normalSpace_prod_withTop`
  along `OmegaOne × OnePoint OmegaOne ≃ₜ OmegaOne × WithTop OmegaOne`.
- **¬completely normal for the plank** (medium, [own] standard): in [0, ω₁] × [0, ω] the sets
  A = {ω₁} × [0, ω) and B = [0, ω₁) × {ω} are separated (each misses the other's closure; both closures add
  only the corner). An open set containing A contains (αₙ, ω₁] × {n} for each n; with α = sup αₙ < ω₁ the
  points (α + 1, n) converge to (α + 1, ω) ∈ B, so no open set around B misses it. Mathlib's
  `CompletelyNormalSpace` is stated through separated sets, so this is a direct proof; work on
  `WithTop OmegaOne × WithTop ℕ` and transport. (Equivalently, the deleted plank is a non-normal open
  subspace; prove whichever is shorter and state the other as a result.)

## Results

The deleted plank (the plank minus its corner) is not normal (medium; the same argument); the plank is a
compact Hausdorff space with a non-normal open subspace (easy corollary); the product of the normal space ω₁
with the compact Hausdorff space [0, ω₁] is not normal (the row; a result only if it adds something).
Optionally the plank's own definition from the book: homeomorphic to [0, ω₁] × [0, ω] with the order
topologies (via S7's lemma; easy).

Scaffold with `uv run tools/new_space.py <id> --pibase … --construction "…"`; Wip files as scaffolded.

## Done when

Both rows' `--check` report no unsettled cell; Wip files clean; hand back. Commit your files to `main` as
checkpoints, with the session's trailer.
