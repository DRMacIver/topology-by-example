# Parcel S3: the finite discrete member, the Cantor set, the Hilbert cube, ℝ^ω, ℚ^ω, B(𝔠)

Brief for one agent. Size: **medium** (6 rows with almost nothing to assert; the work is the pages and their
results). Depends on: the property phase being integrated; parcel R (or promotion of the arguments) for
checking `cantor-set` (argument: your staged member) and `real-power` (argument: S1's `real-line`). Starts
at once.

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Families", "Adding a family or a member", "Results");
`content/STYLE.md`; `content/families/discrete-spaces/` and its members; research §1 (rows `finite-discrete`,
`cantor-set`, `hilbert-cube`, `real-power`, `rationals-power`, `baire-metric-c`), §3.1, §4.

## The discrete family (you are its only editor in this batch)

Edit `content/families/discrete-spaces/` directly (it is in `content/`; no other parcel touches it):

- `index.md`: add conditions `{id: finite, statement: "$X$ is finite", lean: Finite X, property: finite}`
  and `{id: nontrivial, statement: "$X$ has at least two points", lean: Nontrivial X, property: "~subsingleton"}`;
  update the description (finite and nontrivial: compact and not connected).
- `values/finite.md` (restates the condition) and `values/nontrivial.md` (the side condition `nontrivial`,
  as in `content/families/indiscrete-spaces/values/nontrivial.md`).
- `content/spaces/discrete-reals/index.md`: add book example 44 to `cross_ids.steen-seebach` (the discrete
  space of size ℵ₁; the book has no chart row for it, so nothing is compared).

Then the member, staged: `uv run tools/new_space.py finite-discrete --family discrete-spaces --hypothesis finite,nontrivial --witness X=Bool --example "the two-point set $\\{0, 1\\}$" --pibase S000001 --book 1`,
and add `S000189` to its `cross_ids.pi-base` list. Name it by what its row covers ("Finite discrete space
with at least two points"). Its row is fully derived (research §1.2).

## The countable powers (nothing to assert; check this with `remaining`)

| id | construction | π-Base / book | scaffold |
|---|---|---|---|
| `cantor-set` | `countable-power(finite-discrete)` | S26, #29 | `--pibase S000026 --construction "countable-power(finite-discrete)"` |
| `hilbert-cube` | `countable-power(unit-interval)` | S32, #38 | `--pibase S000032 --construction "countable-power(unit-interval)"` |
| `real-power` | `countable-power(real-line)` | S30, **#37 only** | `--pibase S000030 --book 37 --construction "countable-power(real-line)"`: pass `--book 37`, or the scaffold adds #36 and #108 too (they are ℓ² and C[0,1], homeomorphic to ℝ^ω only by Anderson's theorem; research §1.1, decision D1) |
| `rationals-power` | `countable-power(rationals)` | S146 | |
| `baire-metric-c` | `countable-power(discrete-reals)` | S102, #104 | name by what the row covers: the countable power of an uncountable discrete space (the Baire space B(κ), κ uncountable); the book's example and π-Base's are κ = 𝔠 |

The Lean types are the operator's: `ℕ → Bool`, `ℕ → unitInterval`, `ℕ → ℝ`, `ℕ → ℚ`,
`ℕ → WithDiscreteTopology ℝ`. Record the side condition `nonempty` on each (countable powers do not pass it
on automatically).

## Results (the substance of this parcel; research §4)

Lean in one Wip file per space as scaffolded.

- Cantor set: homeomorphic to the middle-thirds set (`cantorSetHomeomorphNatToBool`); every nonempty compact
  metric space is a continuous image of it (`exists_nat_bool_continuous_surjective_of_compact`); homeomorphic
  to its own countable power (`cantorSpaceHomeomorphNatToCantorSpace`); every nonempty closed subset is a
  retract (`exists_retractionCantorSet`). All easy wrappers.
- Hilbert cube: a continuous image of the Cantor set (`cantorToHilbert_surjective`, easy); homeomorphic to
  the book's subspace {x ∈ ℓ² : |xⱼ| ≤ 1/j} (medium; optional); every separable metrizable space embeds in
  it (medium; Mathlib embeds into ℓ∞ only).
- ℝ^ω: every separable metrizable space embeds in it (medium; book 37.8's map x ↦ (d(x, xᵢ))ᵢ).
- ℚ^ω: homeomorphic to its square (easy); keep the rest in the row.
- B(𝔠): the Baire metric (first differing coordinate) induces the product topology (Mathlib `PiNat`; easy),
  and is an ultrametric.

## Done when

Every row's `--check` reports no unsettled cell; Wip files clean; hand back value / result → declaration and
the family edits. Commit your files to `main` as checkpoints, with the session's trailer.
