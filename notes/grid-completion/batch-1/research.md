# Grid completion, batch 1: rows, theory, families, own theory, risks

Research note by an AI agent (Claude), 2026-11-30, for the coordinator and the owner. Planning only:
nothing outside `notes/grid-completion/batch-1/` was changed, nothing was committed. It follows
`notes/grid-completion/plan.md` §5.1 (the 28 pages) and `notes/grid-completion/properties/research.md`
(the 44 main properties). While it was written, another agent was integrating the property phase into
`content/` and `lean/` (the working tree had the 18 new property records and their theorems staged), so
counts that depend on the content are "as of the integration in progress"; the parcels assume that
integration has landed.

Tags: **[ML]** checked in Mathlib at the pin (grep of `lean/.lake/packages/mathlib`, and for instances a
scratch `lake env lean` file: `example : … := inferInstance` compiled or failed); **[tool]** computed with
the package (`remaining`, and the scripts in `data/`, which load the content and π-Base and run the
package's own derivation engine); **[πB]** the pinned π-Base snapshot; **[SS]** the book (text cache);
**[own]** my argument, unverified until formalised; **[est]** estimate.

Files beside this note:

- `parcels/*.md`: the parcel briefs (§6).
- `data/`: the analysis scripts (one-off, untested, run from the repository root): `aug.py` adds to the
  loaded content the 18 properties, the property phase's Lean-finished implications
  (`../properties/data/proposed.txt` minus the five optional clauses that were not proved) and its transfer
  theorems, so the analysis did not depend on the half-integrated working tree; `cand.py` measures the
  candidate theorems of §2; `final.py` and `verify.py` compute every batch-1 row from a chosen set of
  asserted values (with the §2 theory) and compare it with the sources; `table.md` is `verify.py`'s output.

## Summary

1. **Rows.** Batch 1 adds **35 grid rows** on 25 pages (the brief's list, less the indiscrete family,
   which gains nothing, with the open and closed countable ordinals on one family page and the finite
   discrete space a member of the existing discrete family's page): **4 base rows
   of a Mathlib type** (ℝ, [0,1), the circle, S²), **14 constructed rows** (products, countable powers,
   one-point compactifications of spaces we have or add), **17 family members** (1 new member of the
   discrete family, and 6 new families: particular point 3, excluded point 2, cocountable 1, Fort 2,
   countable ordinals 2, right order 6). Only two Lean types are new definitions: the cocountable
   topology and the closed extension (for the excluded point family). Book #44 joins the uncountable
   discrete space as a cross-id only; the indiscrete instances S190, S193, S194 are already listed.
2. **Cells.** 35 × 44 = **1,540 cells**, all settled in ZFC with no open cell [tool]: **1,032 derived by
   implications, 412 by transfer theorems, 96 asserted** on rows (plus about 40 secondary facts). The 96
   asserted values are 20 on the four Mathlib rows (12 are Mathlib instances, 4 are one-line Mathlib
   theorems, 4+3 short proofs), 69 on members (about **44 distinct family values**, since members share
   them), 7 on constructed rows. Counting distinct proofs, batch 1 needs **about 75 Lean proofs of
   values**, of which **6 are medium** and the rest easy (§1.4). This assumes the theory of §2.
3. **Missing theory, ranked** (§2): countable ∧ first countable ⇒ second countable (Mathlib instance; 10
   batch-1 cells, 33 source cells overall); hereditarily connected (open sets form a chain) as a secondary
   property with five implications (17; 25); almost discrete (one non-isolated point) with three
   implications (11; 31); Alexandrov as a secondary property (Mathlib class and instances; 6; 18); R₀ ∧
   T₀ ⇒ T₁ (Mathlib instance; 1; 12); anticompact (3; 10); sequentially discrete ⇒ totally path
   disconnected (2 overall); products with a nontrivial indiscrete factor (4 batch-1 cells, more in batch
   2); factors of a separable / first countable / second countable product (1; many later products).
   Two theory parcels.
4. **No new operator** is needed. Closed extension is defined as a Lean type for the excluded point
   family; its operator record and transfer theorems wait for batch 2 (prime ideal topology). No subspace
   mechanism is needed in batch 1.
5. **Sources.** Wherever π-Base and the book agree with each other they agree with every one of our 1,540
   values [tool]. One real book error: the uncountable Fort space (#24) is marked ccc; it has uncountably
   many isolated points (π-Base: false). It needs a pin. Every other book/π-Base difference on these rows
   is the book's Hausdorff bundling of semiregular and extremally disconnected, handled by `book_bundles`.
   π-Base leaves no batch-1 cell unknown.
6. **Parcels** (§6): 1 tooling, 2 theory, 10 space parcels, 1 integration parcel. Nine can start at once.

## 0. Method

For each page I ran the content's own derivation engine (through `remaining`'s analysis, on a copy of
the content augmented as described above, with `nonempty` and `nontrivial` established) on: the π-Base
space (or spaces) the row covers, a set of values I chose to assert, and, for a constructed row, the
construction over its arguments' rows. `verify.py` checks that every one of the 44 cells is then
determined and that no determined value contradicts a source value where π-Base and the book do not
disagree with each other; all 35 rows pass. For comparison (`final.py`, greedy choice of assertions):
with the theory of §2 the 35 rows need 82 asserted main values of which 24 have no alternative; without
it, 117 and 61, and the uncountable Fort space's ccc cell (where the sources disagree) is left unsettled. The real `remaining` tool on the half-integrated working tree (44 main
properties) gives the same necessary cells and gaps as my augmented copy for the spaces I compared (S17,
S154, S221, S5, S25), and `remaining --gaps` gives the same top two missing theorems (T212, T288).

What is verified versus expected:
- Rows, derivations, source agreement: [tool], conditional on the property phase landing as researched.
- The Lean types and instances named in §1.1: [ML], each checked to compile (or to fail) in a scratch file.
- The family conditions and the order-theoretic arguments for the right order family: [own].
- Difficulty ratings: [est].

## 1. The rows

### 1.1 Pages, rows, Lean types and sources

"Collapses" lists source spaces already covered by a row we have (cross-id only, or nothing to do).

| page | row id (proposed) | kind | Lean type | sources the row covers |
|---|---|---|---|---|
| Real line | `real-line` | base, Mathlib | `ℝ` | S25, #28 |
| Euclidean plane | `plane` | product(real-line, real-line) | `ℝ × ℝ` | S176 |
| Interval [0,1) | `half-open-interval` | base, Mathlib | `Set.Ico (0 : ℝ) 1` | S210 |
| Closed upper half-plane | `closed-half-plane` | product(real-line, half-open-interval) | `ℝ × Set.Ico (0 : ℝ) 1` | S225 (≅ ℝ × [0,∞), a result) |
| Circle | `circle` | base, Mathlib | `Circle` | S170 |
| Sphere S² | `sphere` | base, Mathlib | `Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1` | S169 |
| Torus | `torus` | product(circle, circle) | `Circle × Circle` | S224 |
| Cantor set | `cantor-set` | countable-power(finite-discrete) | `ℕ → Bool` | S26, #29 |
| Hilbert cube | `hilbert-cube` | countable-power(unit-interval) | `ℕ → unitInterval` | S32, #38 |
| ℝ^ω | `real-power` | countable-power(real-line) | `ℕ → ℝ` | S30, **#37 only** (see below) |
| ℚ^ω | `rationals-power` | countable-power(rationals) | `ℕ → ℚ` | S146 |
| Baire space of weight 𝔠 | `baire-metric-c` | countable-power(discrete-reals) | `ℕ → WithDiscreteTopology ℝ` | S102, #104 |
| Discrete spaces (family, have) | `finite-discrete` (new member) | member: `[finite, nontrivial]`, witness `Bool` | `Bool` | S1, S189, #1 |
| | `discrete-reals` (have) | cross-id only | | add #44 (discrete of size ℵ₁; no chart row, nothing compared); S219 already listed |
| Indiscrete spaces (family, have) | – | nothing new | | S190, S193, S194 already on `indiscrete-pair` |
| Particular point topologies (new family) | `particular-point-finite` | member `[finite, nontrivial]`, witness `Bool` | `OpenExtension Bool` | S7, #8 |
| | `particular-point-countable` | member `[countable, infinite]`, witness `ℕ` | `OpenExtension ℕ` | S8, #9 |
| | `particular-point-uncountable` | member `[uncountable]`, witness `WithDiscreteTopology ℝ` | | S9, #10 |
| Excluded point topologies (new family) | `excluded-point-countable` | member `[countable, nontrivial]`, witness `Bool` | `ClosedExtension Bool` (new type) | S11, S12, #13, #14 (same row) |
| | `excluded-point-uncountable` | member `[uncountable]`, witness `WithDiscreteTopology ℝ` | | S13, #15 |
| Cocountable topologies (new family) | `cocountable-reals` | member `[uncountable]`, witness `ℝ` | `CocountableTopology ℝ` (new type) | S17, #20 |
| Double pointed cocountable | `double-pointed-cocountable` | product(cocountable-reals, indiscrete-pair) | `CocountableTopology ℝ × WithTopology Bool ⊤` | S18, #21 |
| Fort spaces (new family) | `fort-countable` | member `[countable, infinite]`, witness `ℕ` | `OnePoint ℕ` | S20, #23 |
| | `fort-uncountable` | member `[uncountable]`, witness `WithDiscreteTopology ℝ` | | S154, #24 |
| Countable ordinal spaces (new family) | `countable-limit-ordinal` | member `[countable, above-omega, limit]`, witness `ω·2` | `Set.Iio α` in `Ordinal.{0}` | S33, #40 |
| | `countable-successor-ordinal` | member `[countable, above-omega, successor]`, witness `ω·2+1` | | S34, #41 (S20 stays on `fort-countable`) |
| [0, ω₁] | `omega-one-plus-one` | one-point-compactification(omega-one) | `OnePoint OmegaOne` | S36, #43 |
| Tychonoff plank | `tychonoff-plank` | product(omega-one-plus-one, fort-countable) | `OnePoint OmegaOne × OnePoint ℕ` | S78, #86 |
| ω₁ × [0, ω₁] | `omega-one-times-successor` | product(omega-one, omega-one-plus-one) | `OmegaOne × OnePoint OmegaOne` | S218 |
| Right order topologies (new family) | six members R1–R6 (§3.6) | members | `Topology.WithUpper X` | S187+S166, S200, S199, S160+S167+S159+S151, S42 (#50), S221; #49 on all six |
| One-point compactification of ℚ | `opc-rationals` | one-point-compactification(rationals) | `OnePoint ℚ` | S29, #35 |
| Odd–even topology | `odd-even` | product(discrete-naturals, indiscrete-pair) | `ℕ × WithTopology Bool ⊤` | S5, #6 |

Notes on the table:

- **#36 and #108 are not ℝ^ω.** The book's #37 ("Fréchet space") is ℝ^ω with a product metric [SS p.
  64–65], so it is exactly `real-power`. #36 is Hilbert space ℓ², homeomorphic to ℝ^ω only by Anderson's
  theorem (the book states it, 36.6), and #108 is C[0,1] (Anderson–Kadec). The crosswalk maps all three to
  S30, and `new_space.py --pibase S000030` would fill in all three book numbers; pass `--book 37`. ℓ² (a
  Mathlib type, `lp (fun _ : ℕ ↦ ℝ) 2`) deserves its own page and direct row in batch 2; the owner may
  prefer otherwise (decision D1, §5).
- **Lean types verified [ML]:** instances found by search: `ℝ` (completely metrizable, σ-compact,
  locally compact, noncompact, path connected, locally path connected, contractible), `Circle` (compact,
  path connected, completely metrizable), `Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1` (compact),
  `ℕ → Bool` (compact, totally disconnected), `ℕ → unitInterval` (compact), `ℕ → ℝ` and
  `ℕ → WithDiscreteTopology ℝ` (completely metrizable), `ℕ → ℚ` (metrizable), `OnePoint ℚ` (compact,
  T₁), `Set.Iio a` for `a : Ordinal.{0}` (order topology, T₂, by `orderTopology_of_ordConnected`),
  `Topology.WithUpper ℝ` (`IsUpper`, T₀). **Not** found by search: anything about `Set.Ico (0:ℝ) 1`
  (completely metrizable, path connected, locally path connected, locally compact) or `Set.Ici (0:ℝ)`;
  locally path connected for `Circle`, the sphere, `AddCircle 1` and `unitInterval`; path connected for
  the sphere; `AlexandrovDiscrete (WithUpper (Fin 3))`; `PreirreducibleSpace (WithUpper ℝ)`. One-line
  proofs exist for the circle and sphere (`ChartedSpace.locallyPathConnectedSpace`, compiled;
  `isPathConnected_sphere`); the rest are short.
- **Definitions afresh:** `CocountableTopology X` (a type synonym like Mathlib's `CofiniteTopology`) and
  `ClosedExtension X` (the book's closed extension, #12, mirroring our `OpenExtension`). Everything else
  is Mathlib or ours.
- **Homeomorphic pairs:** the countable Fort space ≅ ω+1 ≅ the countable successor ordinal family at
  Γ = ω (π-Base files S20 under #23 and #41; S20 goes on `fort-countable`, S34 on the ordinal member,
  whose witness is ω·2+1 to match S34); [0,ω₁] ≅ the ordinal ω₁+1 (`OnePoint OmegaOne ≃ₜ WithTop
  OmegaOne`); S¹ ≅ OPC(ℝ), S² ≅ OPC(ℝ²) (Mathlib); particular point topologies = open extensions of
  discrete spaces; excluded point = closed extensions of discrete spaces; Fort = one-point
  compactifications of discrete spaces; the odd–even topology ≅ ℕ × indiscrete pair; #21 is defined by
  the book as cocountable × indiscrete pair. The Sierpiński space is the two-point particular point and
  excluded point topology and has the same row as right-order member R1; the left ray on ω₁ is the right
  order topology of ω₁ reversed. Both keep their own pages.

### 1.2 The rows (44 values each)

Columns in `property-order` (with the new properties inserted where the W parcel put them). `+` has, `−`
lacks; suffix `a` asserted on the row (a value file, a family value, or for a construction a direct
value), `x` from a transfer theorem, none: derived by implications. Generated by `data/verify.py` with
the asserted sets of §1.3 and the theory of §2.

| row|T₀|T₁|T₂|T₂½|FH|Reg|SR|CR|Nor|CN|PN|1C|2C|Sep|ccc|Lin|Pa|CPa|Met|CM|2Ca|K|σK|CC|SK|LPC|PsK|WLC|LRC|σLC|Con|PC|LC|LPC₁|HC|UC|SC|TD|TS|ZD|TPD|Sc|ED|Dis |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| real-line|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|+|−a|+a|−|−|−|−|+a|+|+|+|+a|+|+a|−|−|−|−|−|−|−|−|−|− |
| half-open-interval|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|+|+|−a|+a|−|−|−|−|+a|+|+|+|+a|+|+a|−|−|−|−|−|−|−|−|−|− |
| circle|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|+|+|+a|+|+|+|+|+|+|+|+|+|+a|+|+a|−|−|−|−|−|−|−|−|−|− |
| sphere|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|+|+|+a|+|+|+|+|+|+|+|+|+|+a|+|+a|−|−|−|−|−|−|−|−|−|− |
| finite-discrete|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−|−|+|+|−|−|−|+|+|+|+|+|+|+a |
| pp-finite|+|−|−|−|−|−|−|−|−|−|−|+|+|+|+|+|+|+|−|−|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|−a|+|−|−|−|−|+a|+|− |
| pp-countable|+|−|−|−|−|−|−|−|−|−|−|+|+|+|+|+|−|−|−|−|+|−|+|−|−|−a|+|+|−|+|+|+|+|+|+a|−a|+|−|−|−|−|+a|+|− |
| pp-uncountable|+|−|−|−|−|−|−|−|−|−|−|+|−|+|+|−a|−|−|−|−|+|−|−|−|−|−a|+|+|−|−|+|+|+|+|+a|−a|+|−|−|−|−|+a|+|− |
| ep-countable|+|−|−|−|−|−|+a|−|+|+|−|+|+|+|+|+|+|+|−|−|+|+a|+|+|+|+|+|+|+|+|+|+|+|+|−|+a|+|−|−|−|−|+|−|− |
| ep-uncountable|+|−|−|−|−|−|+a|−|+|+|−|+|−|−|−|+|+|+|−|−|+|+a|+|+|+|+|+|+|+|+|+|+|+|+|−|+a|+|−|−|−|−|+|−|− |
| cocountable-reals|+|+a|−|−|−|−|−|−|−|−|−|−|−|−a|+|+a|−|−|−|−|+a|−|−|−|−|−|+|−|−|−|+|−|+|−|+a|−|+|−|−|−|+|−|+|− |
| limit-ordinal|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−a|+|−|−|−|−|+a|+|+|−|−|−|−|−|−|−|+|+|+|+|+a|−|−a |
| successor-ordinal|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+a|+|+|+|+|+|+|+|+|−|−|−|−|−|−|−|+|+|+|+|+a|−|−a |
| fort-countable|+|+|+a|+|+|+|+|+|+|+|+|+a|+|+|+|+|+|+|+|+|+|+a|+|+|+|+|+|+|+|+|−|−|−|−|−|−|−|+|+|+a|+|+|−|−a |
| fort-uncountable|+|+|+a|+|+|+|+|+|+|+|−|−a|−|−|−|+|+|+|−|−|+|+a|+|+|+a|+|+|+|+|+|−|−|−|−|−|−|−|+|+|+a|+|+|−|− |
| R1|+a|−|−|−|−|−|−|−|+|+|−|+a|+|+|+|+|+|+|−|−|+|+a|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−|−|−|−|+a|+|− |
| R2|+a|−|−|−|−|−|−|−|+|+|−|+a|+|+|+|+|+|+|−|−|−a|+a|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−|−|−|−|−|+|− |
| R3|+a|−|−|−|−|−|−|−|+|+|−|+a|+|+|+|+|−|−|−|−|+|−|+|−a|−|+|+|+a|−|+|+|+|+|+|+|+|+|−|−|−|−|+a|+|− |
| R4|+a|−|−|−|−|−|−|−|+|+|−|+|+a|+|+|+|+|+|−|−|+a|+a|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−|−|−|−|−a|+|− |
| R5|+a|−|−|−|−|−|−|−|+|+|−|+|+a|+|+|+|−|−|−|−|−a|−|+|−a|−|+|+|+a|−|+|+|+|+|+|+|+|+|−|−|−|−|−|+|− |
| R6|+a|−|−|−|−|−|−|−|+|+|−|+a|−|−a|+|+|+|+|−|−|+a|+a|+|+|+|+|+|+|+|+|+|+|+|+|+|+|+|−|−|−|−|−|+|− |
| plane|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|+x|+|−x|+x|−|−|−|−x|+x|+x|+|+x|+x|+x|+x|−x|−x|−x|−x|−x|−x|−x|−x|−|− |
| closed-half-plane|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|+x|+|−x|+x|−|−|−|−x|+x|+x|+|+x|+x|+x|+x|−x|−x|−x|−x|−x|−x|−x|−x|−|− |
| torus|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+x|+|+x|+x|+|+x|+x|+|+x|+|+|+x|+x|+|+x|+x|+x|+x|−x|−x|−x|−x|−x|−x|−x|−x|−|− |
| cantor-set|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|+x|+|+x|+x|+|+x|+|+|+x|+|+|−x|−x|−x|−x|−x|−x|−x|+x|+x|+x|+x|−x|−|−x |
| hilbert-cube|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|+x|+|+x|+x|+|+x|+|+|+x|+|+|+x|+x|+x|+x|−x|−x|−x|−x|−x|−x|−x|−x|−|−x |
| real-power|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|+x|+|−x|−x|−x|−x|−|−x|−x|−|−|+x|+x|+x|+x|−x|−x|−x|−x|−x|−x|−x|−x|−|−x |
| rationals-power|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|+x|+x|+|+|+|+|+x|−x|−x|−x|−x|−x|−x|−|−x|−x|−|−|−x|−x|−x|−x|−x|−x|−x|+x|+x|+x|+x|−x|−|−x |
| baire-metric-c|+x|+x|+x|+x|+x|+x|+x|+x|+|+|+|+x|−x|−x|−x|−x|+|+|+x|+x|+|−x|−x|−x|−x|−|−x|−x|−|−|−x|−x|−x|−x|−x|−x|−x|+x|+x|+x|+x|−x|−|−x |
| omega-one-plus-one|+x|+x|+x|+x|+|+x|+|+x|+x|+|−x|−a|−x|−x|−x|+|+|+|−|−|+|+x|+|+|+x|+|+|+|+|+|−|−|−x|−x|−|−|−|+|+|+x|+|+x|−|− |
| opc-rationals|+x|+x|−x|−x|−|−x|−a|−x|−x|−|−|−a|−|+x|+x|+|+|+|−|−|−|+x|+|+|+a|+|+|+|+|+|+|−|−x|−x|−|−|+a|−|−|−|+|−x|−|− |
| double-pointed-cocountable|−x|−x|−x|−x|−x|−x|−|−x|−x|−x|−x|−x|−x|−x|+|+x|−|−x|−x|−x|+x|−x|−x|−|−|+x|+|−x|−x|−|+x|−x|+x|−x|+x|−x|+x|−x|−x|−x|−x|−x|+x|− |
| odd-even|−x|−x|−x|−x|−x|+x|+x|+x|+|+|+|+x|+x|+x|+|+x|+x|+x|−x|−x|+x|−x|+x|−|−|+x|−x|+x|+x|+|−x|−x|+x|+x|−x|−x|−x|−x|−x|+x|−x|−x|+x|− |
| tychonoff-plank|+x|+x|+x|+x|+x|+x|+x|+x|+|−a|−|−x|−x|−x|−x|+|+x|+|−x|−x|+|+x|+x|+|+x|+|+|+x|+x|+|−x|−x|−x|−x|−x|−x|−x|+x|+x|+x|+x|+x|−|− |
| omega-one-times-successor|+x|+x|+x|+x|+x|+x|+x|+x|−a|−|−x|−x|−x|−x|−x|−|−|+|−|−|+|−x|−x|+|+x|+|+|+x|+x|−|−x|−x|−x|−x|−|−|−x|+x|+x|+x|+x|+x|−|− |

(The table's row labels shorten some ids: `pp-*` = `particular-point-*`, `ep-*` = `excluded-point-*`,
`limit-ordinal` / `successor-ordinal` = `countable-limit-ordinal` / `countable-successor-ordinal`.)

By kind of row [tool]: Mathlib base rows 176 cells (156 derived, 20 asserted); family members 748 (679
derived, 69 asserted); constructed rows 616 (412 transfer, 197 derived, 7 asserted).

### 1.3 What each row asserts, and how

**M** Mathlib instance (`lean: instance`) · **M1** one Mathlib lemma · **F** family value (shared by the
members whose hypothesis implies its `when`) · **e/m/h** direct proof, easy/medium/hard · *italic*:
secondary fact. Everything not listed is derived (by implications, or for constructions by transfers);
the derivation was checked by `verify.py`.

Mathlib base rows:

- `real-line`: completely metrizable, σ-compact, weakly locally compact, ¬compact, path connected,
  locally path connected: all **M** (checked). Nothing else.
- `half-open-interval`: metrizable **M** (subtype of a metric space); σ-compact (union of [0, 1 − 1/n]),
  weakly locally compact ([0, b] for b < 1), ¬compact (not closed in ℝ, or the cover [0, 1 − 1/n)),
  path connected (convex), locally path connected (convex basic neighbourhoods,
  `LocallyPathConnectedSpace.of_bases`): **e** each. Completely metrizable is then derived (metrizable ∧
  WLC ⇒ CM).
- `circle`: metrizable, compact, path connected **M**; locally path connected **M1**
  (`ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 1)) Circle`, compiled); *infinite* **e**.
- `sphere`: metrizable, compact **M**; path connected **M1** (`isPathConnected_sphere`, rank 3 > 1);
  locally path connected **M1** (charted space instance at line 359 of `Geometry/Manifold/Instances/Sphere.lean`);
  *infinite* **e**.

Constructed rows (arguments' rows plus transfers; direct values only where listed):

- `plane`, `closed-half-plane`, `torus`, `cantor-set`, `hilbert-cube`, `real-power`, `rationals-power`,
  `baire-metric-c`, `odd-even`, `double-pointed-cocountable`: **nothing asserted** (the last two need the
  indiscrete-factor transfers of §2, else odd–even needs LPC and ED direct, the double pointed space LPC,
  ¬CPa, Lindelöf, second category and ¬separable direct).
- `omega-one-plus-one`: ¬first countable **e** (a sequence below ω₁ is bounded, so ω₁ is not a sequential
  limit of points below it; or ω₁ has no countable base: countably many bounds have a countable sup);
  *linearly orderable* **m** (through `OnePoint OmegaOne ≃ₜ WithTop OmegaOne`, §3.5; then Mathlib's order
  topology on `WithTop`). Without the fact, completely normal needs a direct proof.
- `opc-rationals`: strongly connected **m** (a continuous f with f(∞) = c: f⁻¹(c − ε, c + ε) contains ∞,
  so its trace on ℚ contains ℚ ∖ K with K compact, hence nowhere dense in ℚ; every nonempty open subset of
  ℚ meets ℚ ∖ K, so every value of f is within 2ε of c); ¬first countable **e** (given compact Kₙ ⊆ ℚ, each
  nowhere dense, choose xₙ ∈ (−1/n, 1/n) outside K₁ ∪ … ∪ Kₙ; then S = {0} ∪ {xₙ} is compact and the
  neighbourhood of ∞ off S contains none of the complements of the Kₙ); ¬semiregular **e** (every open set containing ∞ is dense, so the only regular open
  set containing ∞ is the whole space); sequentially compact **e/m** (book 35.6: a sequence lies in a
  compact subset of ℚ or has a subsequence converging to ∞); *countable* **e**; *no isolated point* **e**.
- `tychonoff-plank`: ¬completely normal **m** (A = {ω₁} × [0, ω) and B = [0, ω₁) × {ω} are separated; an
  open set around A contains (αₙ, ω₁] × {n} for each n, and above α = sup αₙ the points (α + 1, n)
  converge to (α + 1, ω) ∈ B).
- `omega-one-times-successor`: ¬normal **e/m** (the existing `OmegaOne.not_normalSpace_prod_withTop`,
  transported along `OnePoint OmegaOne ≃ₜ WithTop OmegaOne`).

Family members: see §3 for each family's values; per member, the asserted (inherited) values are:

- `finite-discrete`: discrete (existing family value), finite and ¬subsingleton (new family values that
  restate the conditions `finite`, `nontrivial`).
- particular point: hyperconnected, scattered, *Alexandrov* (all); ¬ultraconnected (`nontrivial`, i.e. at
  least three points); finite / countable / ¬countable (restating); ¬limit point compact (`infinite`);
  ¬Lindelöf (`uncountable`).
- excluded point: compact, ultraconnected, semiregular, *almost discrete*, *Alexandrov* (all); countable /
  ¬countable, ¬subsingleton (restating).
- cocountable: T₁, hyperconnected, Lindelöf, second category, ¬separable, *sequentially discrete*,
  *anticompact* (`uncountable`).
- Fort: compact, T₂, zero-dimensional, *almost discrete* (all); first countable (`countable`); ¬first
  countable and sequentially compact (`uncountable`).
- countable ordinals: *linearly orderable*, scattered, weakly locally compact, ¬discrete (`above-omega`),
  *countable* (all; restating); compact (`successor`), ¬compact (`limit`).
- right order: T₀, *hereditarily connected*, weakly locally compact (all); compact (`has-bot`);
  ¬countably compact (`no-bot` ∧ `countable-coinitial`); scattered (`reverse-well-ordered`); ¬scattered
  (`not-reverse-well-ordered`); first countable (`initial-countable`); second countable (`embeds-in-reals`);
  second category (`has-top`, and `countable-bounded` ∧ `no-top`); ¬second category (`no-top` ∧
  `countable-cofinal`); ¬separable (`no-top` ∧ `countable-bounded`); *countable* (restating).

### 1.4 Direct proofs by difficulty

| difficulty | proofs |
|---|---|
| Mathlib (instance or one lemma) | 16 (real line 6, circle 4, sphere 4, discrete 2) |
| easy | ≈53: [0,1) 5; *infinite* ×2; the family values not named below (≈38); OPC ℚ 4; [0,ω₁] ¬1C; S218 ¬normal (given the homeomorphism) |
| medium | 6: `OnePoint W ≃ₜ WithTop W` for a well order W without maximum (S7, used by S8); OPC ℚ strongly connected; plank ¬completely normal; right-order second countable when X order-embeds in ℝ; right-order second category / meagre characterisation (the three values); excluded point `ClosedExtension` API (definition, open sets, instances) |
| hard | none |

## 2. Missing general theory

Ranked by necessarily direct cells settled, over the batch-1 source spaces (as base spaces, before
constructions and families are used) and over all 865 necessarily direct cells of the source spaces we do
not have (`cand.py`, and `remaining --gaps` for T212 and T288). "Mathlib" is the status at the pin [ML].

| # | theorem(s) | batch 1 | all sources | Mathlib | cost |
|---|---|---|---|---|---|
| 1 | countable ∧ first countable ⇒ second countable (π-Base T212) | 10 | 33 | instance (`Topology/Bases.lean:863`) | record only |
| 2 | **hereditarily connected** (π-Base P196; the open sets form a chain; equivalently the specialization preorder is total) as a secondary property: ⇒ hyperconnected, ⇒ ultraconnected, ⇒ completely normal, ⇒ path connected, ⇒ locally path connected | 17 | 25 | none | 5 easy implications + the definition and invariance |
| 3 | **almost discrete** (P203; all points but at most one are isolated) as a secondary property: ⇒ scattered (Lean exists: `scatteredSpace_of_forall_ne_isOpen_singleton`), ⇒ completely normal, ∧ ccc ⇒ countable | 11 | 31 | none | 2 easy + 1 wrapper |
| 4 | **Alexandrov** (P90; Mathlib `AlexandrovDiscrete`) as a secondary property: ⇒ first countable, ⇒ locally path connected, ⇒ Mathlib's locally compact (secondary `locally-compact`), ∧ T₁ ⇒ discrete | 6 | 18 | all four are instances (`AlexandrovDiscrete.toFirstCountable`, `.locallyPathConnectedSpace`, `.toLocallyCompactSpace`, `Separation/AlexandrovDiscrete.lean:28`) | records + invariance |
| 5 | R₀ ∧ T₀ ⇒ T₁ (T288) | 1 | 12 | instance (`Separation/Basic.lean:521`) | record only |
| 6 | **anticompact** (P136; compact sets finite) secondary: ∧ T₁ ⇒ totally path disconnected; ∧ infinite ⇒ ¬compact; ∧ uncountable ⇒ ¬σ-compact | 3 | 10 | none | 3 easy |
| 7 | sequentially discrete ⇒ totally path disconnected (T305) | 0 (makes the cocountable TPD value derived) | 2 | none | easy (a nonconstant path gives a nontrivial convergent sequence) |
| 8 | **products with a nontrivial indiscrete factor**: X × I (I indiscrete, nonempty) is limit point compact when I has two points; it is extremally disconnected, countably paracompact, Lindelöf, of second category iff X is | 4 constructed cells (odd–even, double pointed) + Lindelöf and second category of the double pointed space | the products with an indiscrete factor in batch 2 (deleted integer topology, double pointed reals) | none; the natural proof is that the open sets of X × I are the U × I | small–medium |
| 9 | **factors of a product**: a separable / first countable / second countable product with nonempty factors has the property in each factor (projections are open, continuous, surjective) | 1 (¬separable of the double pointed space) | the ≈17 products of later batches | first and second countable: Mathlib has the forward instances; the converses are short | easy |
| 10 | linearly orderable ∧ path connected ⇒ locally path connected (T523); linearly orderable ∧ connected ⇒ locally connected (T522) | 0 here (Mathlib instances cover ℝ; [0,1) is direct) | 6 + 2 | not as stated | medium; **defer** to the long-line parcels (batch 4) |
| 11 | perfectly normal ⇒ countably paracompact (Dowker) | 0 | the one single-property implication π-Base proves and we lack | none | medium; defer |

Not needed in batch 1, recorded for the coordinator:

- **Locally Euclidean / manifolds.** π-Base reaches local path connectedness of ℝⁿ, S¹, S², T² through
  "has a real TVS topology", "CW complex" and "locally Euclidean". Mathlib's instances (locally convex ⇒
  locally path connected; charted spaces) do it directly, so no theory is needed now.
- **Ordinal spaces as a secondary property** (P190: ⇒ scattered, ⇒ linearly orderable): only 4 cells; the
  family values cite the existing general theorem `well-order-closed-rays-open-scattered` instead.
- **Subspaces.** No batch-1 row is built as a subspace ([0,1), S¹, S² are Mathlib subtypes whose values
  are instances or one-liners). The mechanism question (hereditary transfers versus a subspace operator)
  can wait for batch 3 (deleted planks, fans, earring).
- **Arbitrary products.** None in batch 1. Countable-power transfers exist for 12 of the 18 new properties;
  the six missing (LPC, LRC, σLC, Pa, CPa, ED) are derived on every batch-1 power, so none is needed now.
- **Closed extension transfers** (≈44 clauses): batch 2, with the prime ideal topology.

Proposed parcels: **T1** (items 1–7: four secondary properties and their implications, the two Mathlib
records, T305) and **T2** (items 8–9: transfer theorems for products). Items 10–11 are deferred.

## 3. New families and constructions

General choice: a family whose space is a construction over a discrete space (particular point, excluded
point, Fort) takes the construction's Lean type, with the parameter X the set of ordinary points and the
binder `[DiscreteTopology X]` (as `discrete-spaces` does); its values are then one- or two-line Lean
proofs from the operator lemmas we already have (`OpenExtension`, `OnePoint`). A family member cannot be a
construction (`construction: base`), so the transfer theorems do not apply to members; the family values
carry the rows. The witnesses for uncountable X use `WithDiscreteTopology ℝ`, as `discrete-reals` does.

### 3.1 Discrete spaces (existing family): one member

New conditions `finite` (`Finite X`, property `finite`) and `nontrivial` (`Nontrivial X`, property
`~subsingleton`); new family values `finite` (restating) and `nontrivial` (the condition `nontrivial`,
as `indiscrete-spaces/values/nontrivial.md`). Member `finite-discrete`, "Finite discrete space with at
least two points", hypothesis `[finite, nontrivial]`, witness `Bool`, example "the two-point set", π-Base
S1, S189, book #1. Book #44 added to `discrete-reals`.

### 3.2 Particular point topologies (`particular-point-topologies`)

- Parameters: a set X (the other points); the space is X with one new point p, whose nonempty open sets
  are the sets containing p. Lean: binders `(X : Type u) [TopologicalSpace X] [DiscreteTopology X]`,
  space `TopologyByExample.OpenExtension X` (the open extension of a discrete space is exactly this, by
  `Operators/OpenExtension.lean`'s definition).
- Conditions: `nontrivial` (X has at least two points: the space has at least three); `finite`
  (property `finite`); `countable` (`countable`); `infinite` (`~finite`); `uncountable` (`~countable`,
  implies `infinite`).
- Members: `particular-point-finite` [finite, nontrivial] (Bool; S7, #8); `particular-point-countable`
  [countable, infinite] (ℕ; S8, #9); `particular-point-uncountable` [uncountable]
  (`WithDiscreteTopology ℝ`; S9, #10). The two-point instance is the Sierpiński space (own page; not a
  member).
- Values: hyperconnected (all: `OpenExtension.instPreirreducibleSpace`); scattered (all:
  `OpenExtension.scatteredSpace_iff` and discrete ⇒ scattered); *Alexandrov* (all: every intersection
  of sets containing p contains p); ¬ultraconnected [nontrivial] (two ordinary points have disjoint
  closures {a}, {b}); ¬limit point compact [infinite] (X has no accumulation point: p is isolated and
  each {x, p} meets X in x alone); ¬Lindelöf [uncountable] (open-extension Lindelöf iff, and uncountable
  discrete spaces are not Lindelöf); finite / countable / uncountable restating.
- Results: p is dense and every closed proper subset is discrete; "compact iff finite" (from the values).

### 3.3 Excluded point topologies (`excluded-point-topologies`)

- Space: X with a new point p whose open sets are the subsets of X and the whole space. Lean: new
  `TopologyByExample.ClosedExtension X` (the book's closed extension, #12: X ∪ {p}, open sets those of X
  and the whole space), binders with `[DiscreteTopology X]`.
- Conditions: `nontrivial`, `countable`, `uncountable`.
- Members: `excluded-point-countable` [countable, nontrivial] (Bool; S11, S12, #13, #14);
  `excluded-point-uncountable` [uncountable] (`WithDiscreteTopology ℝ`; S13, #15).
- Values: compact (the only open set containing p is the whole space); ultraconnected (p is in every
  nonempty closed set); semiregular (every open set not containing p is regular open, since int(U ∪ {p})
  = U); *almost discrete*; *Alexandrov*; restating values.
- Results: the closed sets are the sets containing p (and ∅); not T₁ though T₀; the book requires three
  points, and the two-point case is the Sierpiński space.

### 3.4 Cocountable topologies (`cocountable-topology`)

- Space: X with ∅ and the co-countable sets open. Lean: new `TopologyByExample.CocountableTopology X`
  (type synonym, after Mathlib's `CofiniteTopology` and our `Theorems/CofiniteTopology.lean`).
- Condition: `uncountable` (`~countable`). (For countable X the topology is discrete: no new row.)
- Member: `cocountable-reals` [uncountable] (ℝ; S17, #20).
- Values [uncountable]: T₁ (all X); hyperconnected; Lindelöf (or *hereditarily Lindelöf*); second category
  (nowhere dense sets are countable); ¬separable (countable sets are closed); *sequentially discrete*
  (a sequence with infinitely many distinct terms has a closed set of them avoiding the limit); *anticompact*
  (an infinite set contains a countably infinite closed discrete set).
- `double-pointed-cocountable` = product(cocountable-reals, indiscrete-pair): row by transfers given T2.
- Results: a sequence converges iff eventually constant; compact sets are finite; every continuous real
  function is constant (derived: hyperconnected).

### 3.5 Fort spaces (`fort-spaces`), countable ordinals (`countable-ordinal-spaces`), [0, ω₁]

- Fort: space `OnePoint X` with `[DiscreteTopology X]`; conditions `countable`, `infinite`, `uncountable`
  (implies `infinite`). Members `fort-countable` [countable, infinite] (ℕ; S20, #23) and
  `fort-uncountable` [uncountable] (`WithDiscreteTopology ℝ`; S154, #24). Values: compact, T₂
  (`OnePoint` of a locally compact Hausdorff space), zero-dimensional (the existing OPC transfer lemma for a
  zero-dimensional weakly locally compact space), *almost discrete* (all); first countable [countable]
  (the cofinite neighbourhoods of ∞ are countably generated), ¬first countable [uncountable],
  sequentially compact [uncountable] (an injective sequence converges to ∞). Results: the countable Fort
  space is homeomorphic to ω + 1 and to {0} ∪ {1/n} (`OnePoint.equivOfIsEmbeddingOfRangeEq`,
  `OnePoint.continuous_iff_from_nat`); every injective sequence converges to ∞.
- Countable ordinals: binders `(α : Ordinal.{0})`, space `Set.Iio α` (Mathlib's order topology on
  `Ordinal`, inherited by the order-connected subtype). Conditions `countable` (`α < ω₁`, or
  `Countable (Set.Iio α)`), `above-omega` (`ω < α`), `limit` (`Order.IsSuccLimit α`), `successor`
  (`¬ Order.IsSuccLimit α`). Members `countable-limit-ordinal` [countable, above-omega, limit] (ω·2; S33,
  #40) and `countable-successor-ordinal` [countable, above-omega, successor] (ω·2 + 1; S34, #41).
  Values: *linearly orderable* (Mathlib `OrderTopology`); scattered (`well-order-closed-rays-open-scattered`);
  weakly locally compact (each [0, β] is compact); ¬discrete [above-omega] (ω is not isolated); compact
  [successor] (`CompactIccSpace`, a compact interval); ¬compact [limit] (the rays [0, β) cover);
  *countable* restating. **Universe:** `Set.Iio (α : Ordinal.{0})` lives in `Type 1`; if that troubles the
  generated check, use `α.ToType` with a local order-topology instance, as `OmegaOne` does.
- [0, ω₁] = one-point-compactification(omega-one): 42 of 44 cells by transfers; the fact *linearly
  orderable* and the value ¬first countable (§1.3). The lemma `OnePoint W ≃ₜ WithTop W` for a well order W
  with the order topology and no greatest element is **owned by parcel S7** (used by S8). Result: [0, ω₁]
  is the ordinal space ω₁ + 1.
- Not a family member: ω₁ keeps its page (converting it to a member is possible, `α = ω₁` as a
  condition, but not worth the disruption now).

### 3.6 Right order topologies (`right-order-topologies`)

- Space: a linearly ordered set X with the topology generated by the open rays (a, →). Lean: binders
  `(X : Type u) [LinearOrder X]`, space `Topology.WithUpper X` (Mathlib's upper topology: generated by the
  complements of the rays (←, a], i.e. by the (a, →); `IsUpper`, T₀ instance [ML]). The "closed-ray"
  spaces S150 and S220 are not instances (their base is [a, →)), as the crosswalk says.
- Conditions (on the order, [own]): `nontrivial`; `countable`; `has-bot` / `no-bot`; `has-top` / `no-top`;
  `reverse-well-ordered` (`WellFoundedGT X`: every nonempty subset has a greatest element) /
  `not-reverse-well-ordered`; `embeds-in-reals` (`∃ f : X → ℝ, StrictMono f`); `countable-cofinal` and
  `countable-coinitial` (some countable subset is cofinal / coinitial); `countable-bounded` (every countable
  subset is bounded above); `initial-countable` (every `Set.Iio x` is countable). `implies`: countable ⇒
  countable-cofinal, countable-coinitial, initial-countable; embeds-in-reals ⇒ countable-cofinal,
  countable-coinitial; reverse-well-ordered ∧ nonempty ⇒ has-top (as the hypotheses need).
- The facts behind the values [own], all short: the open sets form a chain (so *hereditarily connected*, §2);
  compact iff X has a least element (a cover must contain the whole space to cover the least element;
  without one, the rays have no finite subcover); the space is meagre iff X has no greatest element and a
  countable cofinal subset (closed nowhere dense sets are the (←, a]; a greatest element lies in every
  nonempty open set); separable iff X has a greatest element or a countable cofinal subset; scattered iff
  `WellFoundedGT` (a point isolated in S is the greatest element of S, with a gap below it in S); first
  countable when every initial segment is countable; second countable when X order-embeds in ℝ (a countable
  set meeting every interval [a, x) with a < x, plus the countably many jumps; **medium**); weakly locally
  compact always ([a, →) is a compact neighbourhood of every x > a; the least element has the whole space).
- Members (each a distinct row [tool, πB]):

| id (proposed) | hypothesis | witness | π-Base / book | distinguishing values |
|---|---|---|---|---|
| `right-order-reverse-well-ordered` (R1) | countable, has-bot, reverse-well-ordered, nontrivial | `Fin 3` | S187, S166; #49 | compact, scattered |
| `right-order-naturals` (R2) | countable, has-bot, no-top | `ℕ` | S200; #49 | compact, meagre, not scattered |
| `right-order-reverse-naturals` (R3) | countable, no-bot, reverse-well-ordered | `ℕᵒᵈ` | S199; #49 | not countably compact, scattered |
| `right-order-bounded-real` (R4) | has-bot, has-top, not-reverse-well-ordered, embeds-in-reals | `WithTop ℕ` (ω+1) | S160, S167, S159, S151; #49 | compact, second category, not scattered |
| `right-order-reals` (R5) | no-bot, no-top, embeds-in-reals | `ℝ` | S42; #49, #50 | not countably compact, meagre |
| `right-order-omega-one` (R6) | has-bot, no-top, countable-bounded, initial-countable | `OmegaOne` | S221; #49 | not separable, first countable |

  The Sierpiński space (S10) has R1's row; the left ray on ω₁ (S217) is the reversed ω₁ (no member
  covers it). π-Base's S42 carries counterexamples_id 48 (an upstream error the crosswalk corrects), so
  `new_space.py --pibase S000042` would add #48: pass `--book 49 --book 50`.
- Results: every two nonempty open sets meet; the specialization order is the order of X; the space is
  compact iff X has a least element; continuous maps to Hausdorff spaces are constant.

### 3.7 Constructions

All 14 constructed rows use the five existing operators (product 7, countable power 5, one-point
compactification 2). Their arguments are spaces we have or batch-1 rows (real-line, half-open-interval,
circle, finite-discrete, cocountable-reals, omega-one-plus-one, fort-countable). **Tooling gap:**
`new_space.py --check` copies only the one staged space (and its staged family) onto the content, so a
staged construction whose argument is itself staged fails its check until the argument is promoted
(`staging.py`, `check`). Parcel R fixes this (copy staged arguments recursively); otherwise the
integrator promotes the arguments first.

## 4. Own theory per page

Two to four results per page; **e/m/h** = easy/medium/hard, **skip** = not now. [ML] where Mathlib has it.

| page | results | status |
|---|---|---|
| real line | connected subsets are exactly the intervals (`isPreconnected_iff_ordConnected` [ML]) e; ℝ is uncountable, indeed not a countable union of nowhere dense sets (Baire, from completely metrizable) e; contractible ([ML] instance) e; every open set is a countable disjoint union of open intervals m; Cantor's characterisation of the order (separable, complete, dense, no endpoints) skip |
| plane | the plane minus a point is path connected (`isPathConnected_compl_singleton_of_one_lt_rank` [ML]) e; hence ℝ² is not homeomorphic to ℝ e; ℝ² ≅ ℂ ≅ `EuclideanSpace ℝ (Fin 2)` e |
| [0,1) | homeomorphic to [0, ∞) e; its one-point compactification is [0,1] (`OnePoint.equivOfIsEmbeddingOfRangeEq` [ML]) m; not homeomorphic to ℝ or to [0,1] (removing 0 / compactness) e |
| closed half-plane | homeomorphic to ℝ × [0, ∞) e; a closed subset of the plane e; not homeomorphic to the plane: skip (needs local homology or π₁ of a punctured disc) |
| circle | fundamental group ℤ (`AddCircle.windingNumberIso` [ML], transported by `AddCircle.homeomorphCircle` [ML]) m; the one-point compactification of ℝ (`onePointEquivSphereOfFinrankEq` [ML] for the sphere in `EuclideanSpace ℝ (Fin 2)`, then ≅ `Circle`) m; not homeomorphic to an interval (removing a point leaves it connected) e; a compact connected group ([ML]) e |
| sphere | the one-point compactification of the plane (`onePointEquivSphereOfFinrankEq` [ML]) e; not homeomorphic to the circle (removing two points disconnects S¹, not S²) m; simply connected skip |
| torus | a compact abelian group, `Circle × Circle` e; fundamental group ℤ² (Mathlib has the product of fundamental groupoids) m/h, optional |
| Cantor set | homeomorphic to the middle-thirds set (`cantorSetHomeomorphNatToBool` [ML]) e; every nonempty compact metric space is a continuous image (`exists_nat_bool_continuous_surjective_of_compact` [ML]) e; homeomorphic to its own countable power (`cantorSpaceHomeomorphNatToCantorSpace` [ML]) e; every nonempty closed subset is a retract (`exists_retractionCantorSet` [ML]) e; Brouwer's characterisation skip |
| Hilbert cube | a continuous image of the Cantor set (`cantorToHilbert_surjective` [ML]) e; homeomorphic to the book's subspace {|xⱼ| ≤ 1/j} of ℓ² (book 38.1) m; every separable metrizable space embeds in it m (Mathlib has the embedding into ℓ∞, not into the cube); fixed point property skip |
| ℝ^ω | every separable metrizable space embeds in it (book 37.8) m; a topological vector space that is not normable (not locally bounded) m, optional; Anderson's theorem (≅ ℓ²) skip |
| ℚ^ω | a topological group that is not completely metrizable and not locally compact (derived; state as results only if wanted) e; ℚ^ω ≅ ℚ^ω × ℚ^ω e |
| B(𝔠) | the Baire metric (first differing coordinate) induces the product topology (`PiNat` [ML]) e; an ultrametric space e; not separable but completely metrizable (row) |
| particular point | p is dense; a closed proper subset is discrete; compact iff X finite e |
| excluded point | the closed sets are the sets containing p; p lies in every nonempty closed set e |
| cocountable | sequences converge iff eventually constant e; compact sets are finite e; Lindelöf but not separable e |
| Fort | countable Fort ≅ ω + 1 ≅ {0} ∪ {1/n} m; every injective sequence converges to ∞ e |
| countable ordinals | [0, α) embeds in ℚ (as an order and a space) m; Cantor–Bendixson rank skip |
| [0, ω₁] | homeomorphic to the ordinal space ω₁ + 1 (owned lemma) m; every continuous real function on ω₁ is eventually constant (check `omega-one`'s results first; if absent) m; the Stone–Čech compactification of ω₁ skip |
| Tychonoff plank | the deleted plank (the plank minus its corner) is not normal (the same argument) m; a compact Hausdorff space with a non-normal open subspace e (corollary) |
| ω₁ × [0, ω₁] | the product of a normal space and a compact Hausdorff space need not be normal (statement of the row) e |
| right order | continuous maps into Hausdorff spaces are constant e; compact iff a least element e; the specialization order is the order e |
| OPC ℚ | strongly connected though not hyperconnected (the cell) m; removing ∞ leaves a totally disconnected space (a dispersion point; book 35.5) e; sequentially compact (cell) |
| double pointed cocountable / odd–even | homeomorphic to the book's definitions (product with the indiscrete pair) e; limit point compact but not countably compact (row) |

## 5. Risks and decisions

- **D1 (owner): #36 Hilbert space.** Recommended: not a cross-id of ℝ^ω (the identification is Anderson's
  theorem, not formalisable now); a page of its own (ℓ², Mathlib `lp`) in batch 2. Alternative: list #36 on
  ℝ^ω and state the homeomorphism as a `claimed` result (never published).
- **D2 (owner, small): page boundaries.** The open and closed countable ordinals as one family page;
  [0, ω₁] as a constructed page rather than a member; the Sierpiński space and the left ray on ω₁ stay
  outside their families. All are reversible.
- **No open cells, no axioms.** Every batch-1 cell is settled in ZFC by π-Base, and our derivations agree.
  Nothing here depends on CH or 𝔱.
- **Source errors.** Book #24 ccc (pin). The book's semiregular / extremally disconnected 0s on
  non-Hausdorff spaces (11 book cells: #8–#10, #13–#15, #20, #21, #50, and two on #6)  are bundling, absorbed by `book_bundles`. The crosswalk's S42 → #48
  correction matters to `new_space.py` (§3.6). π-Base's own derivations of these rows go through
  properties we do not have (TVS topology, CW complex, sober, door, fixed point property): those are
  routes, not disagreements.
- **B(𝔠)** is not harder than it looks: its row is the countable power of the uncountable discrete
  space, which holds for every uncountable discrete factor, and the Lean type is literally the book's
  space. The only care is the name (it stands for B(κ), κ uncountable) and the Baire-metric result.
- **ω₁ × [0, ω₁] and the plank** need `OnePoint OmegaOne ≃ₜ WithTop OmegaOne` (and `OnePoint ℕ ≃ₜ
  WithTop ℕ`) to reuse the existing plank lemma and order arguments; the plank's ¬completely normal is a
  new argument (medium). Choosing `WithTop OmegaOne` as the Lean type of [0, ω₁] instead would make these
  easier but lose the free OPC row; the homeomorphism is the cheaper path.
- **Right order family** is the largest piece of new mathematics (six rows, about 13 family values, eleven
  conditions with implications); the second countability of ℝ-embeddable orders and the meagreness
  characterisation are the only medium parts. Risk: a condition list that does not quite give a value at a
  member; `uv run tools/new_space.py --check` will say so.
- **Universe of `Set.Iio (α : Ordinal.{0})`** (§3.5): untested in the generated family check.
- **Staged arguments** of constructions (§3.7): without parcel R, constructed rows can only be checked
  after their arguments are promoted.
- **Batch-wide collisions:** the new secondary properties (T1) are shared; family parcels must cite them
  by id and not define their own. Four parcels add a `WithDiscreteTopology ℝ` witness; it exists.
- **Estimates** of difficulty are mine; the property phase's experience (most "easy" really easy) is the
  basis.

## 6. Parcels

Files in `parcels/`. Sizes as in the property phase (small ≈ a few easy proofs; medium ≈ a page of new
mathematics or many easy proofs; large ≈ a family with many rows and some medium proofs).

| parcel | content | rows | size | needs | starts |
|---|---|---|---|---|---|
| R `staged-arguments` | `new_space.py --check` with staged construction arguments | – | small | – | at once |
| T1 `small-classes` | secondary properties Alexandrov, almost discrete, hereditarily connected, anticompact; their implications; T212, T288, T305 records | – | medium | – | at once |
| T2 `product-transfers` | products with a nontrivial indiscrete factor; factors of separable / 1C / 2C products | – | small–medium | – | at once |
| S1 `euclidean` | real line, [0,1), plane, closed half-plane | 4 | small–medium | R (for the two products) | at once |
| S2 `circle-sphere-torus` | circle, S², torus | 3 | medium | R | at once |
| S3 `countable-powers` | finite discrete member (+ #44), Cantor set, Hilbert cube, ℝ^ω, ℚ^ω, B(𝔠) | 6 | medium | R; S1 (ℝ^ω's argument) | at once |
| S4 `cocountable` | cocountable family, double pointed cocountable, odd–even | 3 | medium | T1 (anticompact), T2 | at once (Lean); records after T1/T2 ids exist |
| S5 `particular-point` | particular point family | 3 | small–medium | T1 (Alexandrov) | at once |
| S6 `excluded-point` | `ClosedExtension`, excluded point family | 2 | medium | T1 (Alexandrov, almost discrete) | at once |
| S7 `fort-ordinals` | Fort family, countable ordinal family, [0, ω₁], `OnePoint W ≃ₜ WithTop W` | 5 | large | T1 (almost discrete) | at once |
| S8 `planks` | Tychonoff plank, ω₁ × [0, ω₁] | 2 | medium | S7 (rows and the homeomorphism), R | Lean at once; records after S7 |
| S9 `right-order` | right order family | 6 | large | T1 (hereditarily connected) | at once |
| S10 `opc-rationals` | one-point compactification of ℚ | 1 | small | – | at once |
| I `integration` | promotion, Lean moves, generated files, pins, docs, prose pass, checks | – | medium–large | all | last, serial |

Each lemma has one owner: the new secondary properties and items 1–7 of §2: T1; items 8–9: T2;
`ClosedExtension`: S6; `CocountableTopology`: S4; `OnePoint W ≃ₜ WithTop W`: S7; everything about a
family: its parcel. A parcel that needs another's lemma states it as a hypothesis in its Wip file until the
owner's file exists, never reproves it.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
