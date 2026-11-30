# Build plan: the merged study (eleven properties)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the merged study is published (`content/slices/countability-and-compactness.md`); every parcel is integrated. Where it differs from the repository, the repository is right.

Working note, not reader-facing. Prepared 2026-11-29 by an AI agent (Claude) against the repository
at commit 20d8625 (clean tree at the start; another agent was editing `content/spaces/` and
`lean/TopologyByExample/Spaces/` while this was written, so nothing there was changed). It builds on
`notes/slice-2-compactness-research.md` and `notes/slice-2/`. Where they and the repository
disagree, the repository wins (section 7 lists the differences).

The study covers the eleven main properties of the two published studies, in this order (the
order of every row string below):

| index | property | id | Mathlib |
|---|---|---|---|
| 0 | first countable (FC) | `first-countable` | `FirstCountableTopology` |
| 1 | second countable (SC) | `second-countable` | `SecondCountableTopology` |
| 2 | separable (sep) | `separable` | `TopologicalSpace.SeparableSpace` |
| 3 | Lindelöf (Lin) | `lindelof` | `LindelofSpace` |
| 4 | metrizable (met) | `metrizable` | `TopologicalSpace.MetrizableSpace` |
| 5 | Hausdorff (T2) | `t2` | `T2Space` |
| 6 | compact (cpt) | `compact` | `CompactSpace` |
| 7 | σ-compact (σc) | `sigma-compact` | `SigmaCompactSpace` |
| 8 | countably compact (cc) | `countably-compact` | `CountablyCompactSpace` |
| 9 | sequentially compact (sc) | `sequentially-compact` | `SeqCompactSpace` |
| 10 | weakly locally compact (WLC) | `weakly-locally-compact` | `WeaklyLocallyCompactSpace` |

That is S1's order followed by the five properties that only the compactness study has. Proposed
id `countability-and-compactness`, Lean name `S3`, `order: 3`, `in_progress: true` until done
(decision D1).

Data files beside this note (regenerate with `uv run python notes/merged-study/tables.py`;
`simulate.py` checks the planned rows of the new spaces):

- `theory.csv`: the 17 basis implications in the decision procedure's priority order, each with
  its theorem or chain of theorems, statuses and Lean names.
- `rows.csv`: all 88 consistent combinations, each with its planned witness (the canonical sum of
  base spaces) or its open status.
- `base_spaces.csv`: the 18 base rows and the space for each.
- `prime-implicates.txt`: all 60 minimal impossible partial assignments, for reference only.
- `pibase-projection.txt`: π-Base's theory projected onto the 11 properties
  (`python -m topology_by_example.enumerate --properties P28,P27,P26,P18,P53,P3,P16,P17,P19,P20,P23`).

## Summary

- **Theory:** 88 of the 2048 combinations are consistent with the known theorems. 86 occur in
  ZFC. The other two, separable, first countable, countably compact, Hausdorff and not compact,
  with and without weak local compactness, are Nyikos's Problem 1. Their non-occurrence is not
  known to be consistent, and they occur under 𝔱 = ω₁, so under CH. Seventeen minimal impossible
  combinations rule out the other 1960 combinations.
- **No new implication is needed.** Every one of the 17 is already a `lean` theorem in
  `content/theorems/`: fifteen are single theorems over the eleven properties and two are chains
  through existing secondary properties. The only theory work is tooling that lets a study's
  basis contain chains. The content's projection agrees with π-Base's: the same 88 rows, and
  equivalent clause sets.
- **18 base spaces** (17 meet-irreducible rows plus the top row), as the research found. Ten
  already exist (with the top space). Eight are new: three constructions over existing spaces
  with an existing or a new operator (`ℕ^ℕ`, and the open extensions of `ω₁` and `ω₁^ℕ`), three
  genuinely new spaces (the double arrow, the rational sequence topology and its one-point
  compactification), and two sums built on one new hard space, the ZFC Franklin–Rajagopalan
  space.
- **Main change from the research:** the Franklin–Rajagopalan space is built once, in ZFC, from
  a tower of the least length 𝔱. It is first countable exactly when 𝔱 = ω₁. That one
  construction gives the two hard ZFC base rows (summed with the compactification, which forces
  failure of first countability) and, under 𝔱 = ω₁ (so under CH), the witnesses for both open
  combinations: the space itself and its countable power. The separate CH recursion over an
  enumeration of `[ω]^ω` is no longer needed. The price is one new axiom record, 𝔱 = ℵ₁, whose
  statement needs the tower number in Lean (decision D2).

## 1. The theory

### 1.1 Counts and cross-checks

Computed by `tables.py` with the package's own SAT projection
(`topology_by_example.enumerate.project`) over **all** ZFC unconditional implications of
`content/` (including those through secondary properties):

- 2048 combinations; **88** consistent with the content's theorems; the projection has **17**
  irredundant clauses (10 of size 2, 6 of size 3, 1 of size 4).
- The 15 implications whose properties all lie in the eleven (what `slices.slice_theorems` would
  take as the basis today) allow 107 rows. The other two clauses come only through secondary
  properties, so the current slice check (`theory_projection_problems`) would reject a merged
  slice until chains are supported (tooling T1).
- **π-Base**: its projection (`pibase-projection.txt`) has exactly the same 88 consistent rows
  (checked set-equal), and 17 clauses. Sixteen are literally ours. The one difference: π-Base's
  irredundant clause is "metrizable ∧ countably compact ⇒ compact"
  (`~P53 | P16 | ~P19`, via T000407, T000520, T000738), while ours is the basic fact
  "metrizable ∧ sequentially compact ⇒ compact" (`metrizable-sequentially-compact-implies-compact`,
  Mathlib `compactSpace_iff_seqCompactSpace`). They are equivalent given the rest, since
  metrizable ⇒ first countable and first countable ∧ countably compact ⇒ sequentially compact.
  `slices.pibase_crosscheck` compares clause sets by logical equivalence, so this gives no
  pinned difference. π-Base witnesses only 36 of the 88 rows and has no witness for either open
  row. That is a gap in π-Base, not a disagreement.
- There are 60 prime implicates (`prime-implicates.txt`). The site shows the 17 natural ones, as
  the owner asked, not the prime implicates.
- **Without the two open rows**, the remaining 86 rows are closed under AND (checked). Their
  meet-irreducibles are 17 rows, so with the top row there are **18 base rows**. Every one of the 86
  is the AND of the base rows above it (checked by `tables.py`: the canonical sum's row is
  exactly the row in every case).

### 1.2 The 17 minimal impossible combinations

In the decision procedure's priority order: fewest literals, then theorem id. A chain is keyed
by its theorem ids joined with `--`, as `slices.ImpossibleCombination.key` already does. All
theorems named are existing `content/theorems/` records with status `lean`.

| # | impossible combination | rules it out | Lean |
|---|---|---|---|
| 1 | compact, ¬countably compact | `compact-implies-countably-compact` | instance |
| 2 | compact, ¬σ-compact | `compact-implies-sigma-compact` | instance |
| 3 | compact, ¬weakly locally compact | `compact-implies-weakly-locally-compact` | instance |
| 4 | ¬first countable, metrizable | `metrizable-implies-first-countable` | instance |
| 5 | metrizable, ¬T2 | `metrizable-implies-t2` | instance |
| 6 | ¬first countable, second countable | `second-countable-implies-first-countable` | instance |
| 7 | second countable, ¬Lindelöf | `second-countable-implies-lindelof` | instance |
| 8 | second countable, ¬separable | `second-countable-implies-separable` | instance |
| 9 | ¬countably compact, sequentially compact | `sequentially-compact-implies-countably-compact` | instance |
| 10 | ¬Lindelöf, σ-compact | `sigma-compact-implies-lindelof` | instance |
| 11 | first countable, countably compact, ¬sequentially compact | **chain** `first-countable-implies-frechet-urysohn` → `frechet-urysohn-implies-sequential` → `sequential-countably-compact-implies-sequentially-compact` (secondary: `frechet-urysohn`, `sequential`) | instances |
| 12 | Lindelöf, ¬compact, countably compact | `lindelof-countably-compact-implies-compact` | `LindelofSpace.compactSpace` |
| 13 | ¬separable, Lindelöf, metrizable | `lindelof-metrizable-implies-separable` | instance |
| 14 | Lindelöf, ¬σ-compact, weakly locally compact | `lindelof-weakly-locally-compact-implies-sigma-compact` | `TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace` |
| 15 | metrizable, ¬compact, sequentially compact | `metrizable-sequentially-compact-implies-compact` | `compactSpace_iff_seqCompactSpace` |
| 16 | ¬second countable, separable, metrizable | `separable-metrizable-implies-second-countable` | `UniformSpace.secondCountable_of_separable` |
| 17 | second countable, ¬metrizable, T2, weakly locally compact | **chain** `t2-weakly-locally-compact-implies-regular` → `regular-t2-second-countable-implies-metrizable` (secondary: `regular`) | instances (Urysohn metrization) |

The three "disguised corollaries" of the research are already stored as their basic facts:
#11 as the first countable ⇒ Fréchet–Urysohn ⇒ sequential chain plus "sequential and countably
compact ⇒ sequentially compact"; #15 as metrizable ∧ sequentially compact ⇒ compact (so
"metrizable ∧ countably compact ⇒ compact" is derived, not stored); #17 as Hausdorff ∧ weakly
locally compact ⇒ regular plus Urysohn's metrization theorem.

**Theorems to add for the theory: none.** The transfer theorems that the new spaces need are in
section 2.3.

### 1.3 Why no further clause is possible

Every one of the 88 rows occurs in some model of ZFC. The 86 have ZFC witnesses (section 2), and
the two open rows occur under 𝔱 = ω₁ (section 3). So the 17 clauses are the whole ZFC theory: no
further ZFC theorem can rule out any of the 88. This is the research's conclusion, now checked
against the repository's theorems.

## 2. Base spaces

### 2.1 The 18 base rows

Row order: FC SC sep Lin met T2 cpt σc cc sc WLC.

| # | row | space | status |
|---|---|---|---|
| 0 | `11111111111` | `one-point-space` (top) | existing |
| 1 | `11110011111` | `sierpinski-space` | existing |
| 2 | `10001100001` | `discrete-reals` | existing |
| 3 | `11110101000` | `k-topology` | existing |
| 4 | `10010111111` | `lexicographic-square` | existing |
| 5 | `11111101000` | `rationals` | existing |
| 6 | `10000100110` | `omega-one-power` | existing |
| 7 | `11111101001` | `discrete-naturals` | existing |
| 8 | `00110111101` | `stone-cech-naturals` | existing |
| 9 | `10000100111` | `omega-one` | existing |
| 10 | `11111100000` | **`baire-space`** = countable power of `discrete-naturals` | new (construction) |
| 11 | `10110111111` | **`double-arrow`** | new (base) |
| 12 | `10100100001` | **`rational-sequence-topology`** | new (base) |
| 13 | `00110111111` | **`rational-sequence-compactification`** = one-point compactification of #12 | new (construction, new operator) |
| 14 | `10100000111` | **`omega-one-open-extension`** = open extension of `omega-one` | new (construction, new operator) |
| 15 | `10100000110` | **`omega-one-power-open-extension`** = open extension of `omega-one-power` | new (construction) |
| 16 | `00100100111` | **`franklin-rajagopalan-plus-compactification`** = sum of FR and #13 | new (construction) |
| 17 | `00100100110` | **`franklin-rajagopalan-power-plus-compactification`** = sum of FR^ℕ and #13 | new (construction) |

Plus two spaces outside the ZFC library: **`franklin-rajagopalan-space`** (FR; base) and
**`franklin-rajagopalan-power`** (FR^ℕ; countable power of FR). Their first countability is
independent: true if 𝔱 = ω₁, false otherwise. Every other value is settled in ZFC. They are the
witnesses of the two open rows under 𝔱 = ω₁ (section 3). The grid grows from 13 to 23 spaces.

`sorgenfrey-line` (`10110100000`), `sorgenfrey-plane` (`10100100000`) and `arens-fort-space`
(`00110101000`) stay in the grid but are not base spaces of the merged study; their rows are ANDs
of base rows.

Rows of the 13 existing spaces over the eleven properties (all `lean`, from `content grid`):
one-point `11111111111`, Sierpiński `11110011111`, discrete ℝ `10001100001`, K-topology
`11110101000`, Sorgenfrey line `10110100000`, Sorgenfrey plane `10100100000`, lexicographic square
`10010111111`, Arens–Fort `00110101000`, discrete ℕ `11111101001`, ℚ `11111101000`, βℕ
`00110111101`, ω₁ `10000100111`, ω₁^ℕ `10000100110`.

### 2.2 The new spaces

For each space: the definition, the values to assert (facts), and how the rest follows. "Derived"
means content's unit propagation gives it from the facts with existing theorems. All of this was
checked by `simulate.py`, which runs the package's own `propagate` with the planned transfer
theorems of 2.3.

**`baire-space`: ℕ^ℕ** (Baire space; π-Base S000028, under its alias "Baire space ω^ω"; book #31
is the irrationals, which are homeomorphic to it). Construction `countable-power(discrete-naturals)`,
Lean type `ℕ → ℕ`. Asserted values: none. Everything comes from the operator. SC, separable and
metrizable come from the new power transfers (Mathlib instances: `Bases.lean:914` countable-pi
second countable, `Bases.lean:437` countable-pi separable, `metrizableSpace_pi`). ¬σ-compact comes
from the new transfer "X^ℕ σ-compact ⇒ X compact": the projections of countably many compact sets
are compact, hence proper subsets of a noncompact X, and a diagonal point avoids them all. This
is the research's "g(n) = f_n(n)+1" argument, made general. ¬WLC comes from the existing
`countable-power-weakly-locally-compact`. Derived: Lindelöf (SC), FC, T2, ¬compact (¬σ-compact),
¬sc (metrizable ∧ ¬compact, #15), ¬cc (#11 with FC). Mathlib: all the positive values are
instances, so only the ¬σ-compact transfer is new Lean. **Low.** Results for its page: Polish (if
Mathlib's `PolishSpace` instance for countable products applies at the pin; not found by name,
so check), zero-dimensional (`TotallyDisconnectedSpace` of a product of discrete spaces), "every
compact subset has empty interior" (from the transfer's argument).

**`double-arrow`** (Alexandroff's double arrow: `unitInterval ×ₗ Bool` with the order topology).
Base, Lean type `unitInterval ×ₗ Bool` with `Preorder.topology` and `OrderTopology`, as in
`Spaces/LexicographicSquare.lean`.

- Facts:
  - `complete-linearly-orderable`: the project's ProdLex complete-order result,
    `ProdLex.exists_isLUB_and_exists_isGLB`, as for the lexicographic square.
  - `first-countable`: `firstCountableTopology_of_countable_cofinal` with
    `ProdLex.exists_countable_cofinal_Iio` / `exists_countable_coinitial_Ioi`. The `β` hypotheses
    are trivial for `Bool` (every `Iio b` is finite). The existing `ProdLex.firstCountableTopology`
    needs `DenselyOrdered β`, so it cannot be used directly.
  - `separable`: the points `(q, false)` for rational `q`, plus the two isolated endpoints
    `(0, false)` and `(1, true)`.
  - `second-countable` false: adapt Mathlib's
    `Counterexamples/SeparableNotSecondCountable.lean` (`RealProdLexBool.not_secondCountableTopology`,
    via `countable_setOfPred_covBy_left`, `Topology/Order/Basic.lean`). This is code adapted from
    Mathlib (Apache-2.0), so record it in `LICENSING.md`.
- Derived: T2, compact, σc, Lindelöf, cc, WLC, sc (compact ⇒ cc, then #11), ¬metrizable
  (separable ∧ ¬SC, #16).
- Mathlib: order-topology instances, the counterexample to adapt. **Low-medium.**
- Results: the projection to `[0,1]` is a continuous surjection; the subspace `[0,1) × {true}` is
  a copy of a Sorgenfrey half-line (medium; optional).
- Cross-ids: π-Base S000093 and book #95 ("weak parallel line") are the same space *minus the two
  isolated endpoints* (see the crosswalk note in `data/crosswalks/steen-seebach--pi-base/spaces.yaml`
  at #95). Decision D5.

**`rational-sequence-topology`** (book #65, π-Base S000057). The set ℝ; rationals isolated; each
irrational `x` gets a fixed sequence of rationals `s_x → x` (Euclidean) and basic neighbourhoods
`{x} ∪ {s_x(k) : k ≥ n}`. Base. Lean: a type synonym of ℝ with the topology given by
`TopologicalSpace.mkOfNhds` or a basis. The sequence is chosen with `Classical.choose` from
density of ℚ, or made explicit (`⌊2^k x⌋ / 2^k` is fine; it need not be injective).

- Facts:
  - `first-countable`: direct.
  - `separable`: ℚ is dense and countable.
  - `t2`: distinct limits give almost disjoint sequences; a rational is eventually avoided by
    `s_x`.
  - `weakly-locally-compact`: each `{x} ∪ range s_x` is a compact open neighbourhood.
  - `countable-extent` false: the irrationals are an uncountable set with no accumulation point.
    They are uncountable since ℚ is countable and ℝ is not (Mathlib `Cardinal.not_countable_real`,
    `Set.Countable` API).
- Derived: ¬Lindelöf (`lindelof-implies-countable-extent`), ¬cc
  (`countably-compact-implies-limit-point-compact`, `limit-point-compact-implies-countable-extent`),
  ¬compact, ¬σc, ¬sc, ¬SC (¬Lindelöf), ¬metrizable (separable ∧ ¬SC).
- **Medium.** Results: the identity to the Euclidean line is continuous (its topology is finer);
  the irrationals form an uncountable closed discrete subspace; every compact subset meets only
  finitely many irrationals (needed by the next space anyway).
- The research proposed the Cantor tree (`List Bool ⊕ (ℕ → Bool)`), which works identically and is
  more explicit. The rational sequence topology is preferred for its book and π-Base cross-ids.
  Decision D4.

**`rational-sequence-compactification`**: `OnePoint` of the previous space. Construction
`one-point-compactification(rational-sequence-topology)` (new operator, 2.3), Lean type
`OnePoint RationalSequence`.

- Facts:
  - `sequentially-compact`. Given a sequence, either some irrational's sequence `s_x` contains
    infinitely many of its distinct terms (then they converge to `x`), or each `s_x` meets it
    finitely (then it converges to ∞, because a compact set lies in finitely many
    `{x} ∪ range s_x` plus a finite set), or it has a constant subsequence. Infinitely many
    distinct irrationals converge to ∞.
  - `first-countable` false at ∞: countably many compact sets meet countably many irrationals.
    Pick another irrational `y`; the complement of the compact set `{y} ∪ range s_y` is a
    neighbourhood of ∞ containing no complement of one of the countably many.
- Derived (with the operator's transfers): compact, T2 (from T2 ∧ WLC of the argument), separable
  (from separable ∧ ¬compact of the argument), σc, Lindelöf, cc, WLC, ¬SC, ¬metrizable.
- Mathlib: `OnePoint` (`Topology/Compactification/OnePoint/Basic.lean`): `CompactSpace` instance,
  `hasBasis_nhds_infty`, `denseRange_coe` (needs `NoncompactSpace`), and T2 through the instance
  `NormalSpace (OnePoint X)` from `[WeaklyLocallyCompactSpace X] [R1Space X]` (line 526; the
  `example` at line 542 gives `T4Space`, hence `T2Space`). **Medium.**
- Results: a compact Hausdorff, separable, sequentially compact space that is not first countable.
  It is a ZFC answer to the trap the research notes: `2^{ω₁}` has this row only when ω₁ < 𝔰.

**`omega-one-open-extension`** and **`omega-one-power-open-extension`**. The open extension
`X⁺ = X ∪ {p}`, whose nonempty open sets are `U ∪ {p}` for `U` open in `X` (book Example 16,
"open extension topology"). These are the research's "ω₁ plus a dense open point". Constructions
`open-extension(omega-one)` and `open-extension(omega-one-power)`; Lean type
`OpenExtension OmegaOne`, `OpenExtension (ℕ → OmegaOne)`.

- Asserted values: none.
- From the operator: FC, separable, cc, sc and WLC from the argument's row; ¬Lindelöf and (for
  the power) ¬WLC by the "down" transfers; ¬T2 since the argument is nonempty.
- Derived: ¬compact, ¬σc, ¬SC, ¬metrizable.
- Needs the side condition `nonempty` recorded on `omega-one` and `omega-one-power`
  (`conditions: [{condition: nonempty, status: lean, lean: instance}]`, as `sorgenfrey-line` has).
  That is an edit to existing space files, so coordinate with whoever owns `content/spaces/`.
- **Low** (once the operator exists). Results: none beyond the operator's.

**`franklin-rajagopalan-space` (FR)**, the ZFC version from a tower of length 𝔱 (van Douwen,
Handbook ch. 3, Example 7.1, p. 133; Vaughan ch. 12, Example 2.11, pp. 574–575).

- Definition.
  - Let 𝔱 be the least ordinal `τ` admitting a *tower* `(T_α)_{α<τ}`: infinite subsets of ℕ,
    almost decreasing (`T_β ⊆* T_α` for `α < β`), with no infinite pseudo-intersection. Take one,
    and let `A_α = ℕ ∖ T_α`; the `A_α` almost increase, and every infinite set meets some `A_α` in
    an infinite set.
  - The space is `ℕ ⊔ τ`. Points of ℕ are isolated. A basic neighbourhood of `α` is
    `{β : γ < β ≤ α} ∪ ((A_α ∖ A_γ) ∖ F)`, for `γ < α` (or `γ = -1`, with `A_{-1} = ∅`) and finite
    `F`.
  - Lean type: `ℕ ⊕ towerNumber.ToType` (or a structure), with the topology from a neighbourhood
    basis.
- Facts, all ZFC:
  - `separable`: ℕ is dense, since `A_α ∖ A_γ` is infinite for `γ < α`.
  - `t2`.
  - `weakly-locally-compact`: each `B(-1, α, ∅)` is compact, by well-founded induction on `α`.
  - `compact` false: the tower part is closed and homeomorphic to the ordinal 𝔱, which has
    uncountable cofinality and no top.
  - `sequentially-compact`: van Douwen's argument. For an infinite `I ⊆ ℕ`, take the least `α`
    with `I ∩ A_α` infinite; the subsequence in `A_α` converges to `α`. Ordinal sequences have
    nondecreasing subsequences, which converge to their supremum, and the supremum is `< 𝔱`
    because countable sets are bounded.
  - `first-countable` **independent**, with cases `[tower-number-aleph-one] → true` and
    `[~tower-number-aleph-one] → false`. If 𝔱 = ω₁, every `α` has countably many `γ < α`. If
    𝔱 > ω₁, the point `ω₁` has cofinality ω₁: countably many basic neighbourhoods have
    `γ_n < β < ω₁`, and the neighbourhood with `γ = β + 1` contains none of them, since each
    contains the point `β + 1`.
- Derived in ZFC: cc, ¬Lindelöf, ¬σc, ¬SC, ¬metrizable (separable ∧ ¬SC). So the ZFC row is
  `?0100100111`, and the row under 𝔱 = ω₁ is `10100100111`, the open row B.
- Mathlib: `Ordinal`, `Ordinal.ToType`, `Cardinal.continuum`, `Ordinal.cof`, `cof_omega_one`
  (`SetTheory/Cardinal/Regular.lean:94`), `exists_isFundamentalSeq`
  (`SetTheory/Ordinal/FundamentalSequence.lean:114`), `zorn_le` (`Order/Zorn.lean:104`). There
  are no towers and no 𝔱 at the pin. **Hard.** It is the single biggest item; see parcels D and J.
- Results for its page:
  - first countable iff 𝔱 = ω₁ (the value itself);
  - the tower part is a closed copy of the ordinal 𝔱;
  - locally compact and zero-dimensional (the basic neighbourhoods are compact open);
  - (claimed) normal, as van Douwen proves.

**`franklin-rajagopalan-power`**: countable power of FR.

- From the transfers: separable, sc, T2, ¬compact, ¬WLC (FR is noncompact).
- First countability is independent. It is **asserted** as `independent`, with a proof by the FC
  transfers both ways, since the content derives independence only for asserted values (tooling
  T2 may later derive it).
- Under 𝔱 = ω₁ its row is `10100100110`, the open row A.
- **Low-medium.**

**`franklin-rajagopalan-plus-compactification`** = `sum(franklin-rajagopalan-space,
rational-sequence-compactification)` and **`franklin-rajagopalan-power-plus-compactification`** =
`sum(franklin-rajagopalan-power, rational-sequence-compactification)`.

- Rows: `00100100111` and `00100100110`, all ZFC, by the existing sum transfers. ¬FC comes from
  the compactification summand.
- Asserted values: none. **Low.**
- These are artificial as reader-facing spaces, but honest. No single natural ZFC space with
  either row is known that avoids towers: a separable ω-bounded space is compact
  (`separable-omega-bounded-implies-compact`), so such a space needs a countable set with
  noncompact closure. FR alone cannot be used, because its first countability is not settled in
  ZFC. Decision D3.

### 2.3 New operators and transfer theorems

**Countable power** (existing operator; six new transfer theorems):

| theorem (proposed id) | rule | Lean | needed for |
|---|---|---|---|
| `countable-power-second-countable` | all-implies | instance (`Bases.lean:914`) | ℕ^ℕ |
| `countable-power-separable` | all-implies | instance (`Bases.lean:437`) | ℕ^ℕ (derivable), FR^ℕ |
| `countable-power-metrizable` | all-implies | instance (`metrizableSpace_pi`) | ℕ^ℕ |
| `countable-power-sequentially-compact` | all-implies | `TopologyByExample.seqCompactSpace_pi` (exists) | FR^ℕ |
| `countable-power-sigma-compact` | clause `~result.sigma-compact ∨ arg1.compact` | new, low | ℕ^ℕ |
| `countable-power-first-countable` (extend to iff) | add `~result.first-countable ∨ arg1.first-countable` | new, low (`Topology.IsInducing.firstCountableTopology`, `Bases.lean:734`; case on `Nonempty X`) | FR^ℕ's ¬FC case |

**Open extension** (new operator `open-extension`, book Example 16). Lean `OpenExtension X`, a
structure around `Option X` with the topology `{s | s = ∅ ∨ (none ∈ s ∧ IsOpen (some ⁻¹' s))}`.

- Needed: FC (all-implies), separable (unconditional clause `result.separable`), Lindelöf
  (result ⇒ arg), cc (all-implies), sc (all-implies), WLC (iff), and
  `open-extension-not-t2` (clause `~result.t2`, with condition `arg1.nonempty`).
- Cheap to add as iff while there: FC, Lindelöf, compact, σ-compact, cc, sc, SC.
- **Low-medium** overall (about ten small lemmas). It pays for itself: two base spaces now, and
  the book's open and excluded point topologies (book Examples 13–16) later.

**One-point compactification** (new operator `one-point-compactification`, Lean `OnePoint {arg1}`):

- `compact` (unconditional; instance);
- `t2` (clause `~arg1.t2 ∨ ~arg1.weakly-locally-compact ∨ result.t2`; Mathlib instances, above);
- `separable` (clause `~arg1.separable ∨ arg1.compact ∨ result.separable`; `OnePoint.denseRange_coe`
  plus `DenseRange.separableSpace`).

**Low.** One use now, so it is marginal. It is still worth having: it makes
`rational-sequence-compactification`'s page "the one-point compactification of …" with the
generic facts linked, rather than re-proved, and the book has several one-point compactifications
(e.g. #35 of ℚ). Recommended (D6).

**General theorems** (`kind: general`, cited by proofs, never used by derivations):

- `countable-chain-pseudo-intersection`: a countable almost-decreasing family of infinite
  subsets of ℕ has an infinite pseudo-intersection (diagonal argument). Medium-low.
- `towers-exist` and `tower-number-properties`: towers exist (Zorn on well-ordered almost
  decreasing families ordered by end-extension; a maximal one has no pseudo-intersection);
  ω₁ ≤ 𝔱; a tower of length 𝔱 has every countable set of indices bounded; 𝔱 is regular, so
  `𝔱 = (card 𝔱).ord ≤ 𝔠`. Hard (parcel D).
- `ch-implies-tower-number-aleph-one` (with `axiom_implication: {hypothesis: ch, conclusion:
  tower-number-aleph-one}`). It makes everything proved under 𝔱 = ℵ₁ hold under CH, with no new
  consistency citation. Medium, given the above.
- `nyikos-combination-countable-power` (or a result on the problem page's study): if a space has
  combination B, its countable power has combination A. Low with the power transfers. Lean
  `S3.exists_realises_rowA_of_rowB`.

**Axiom (new record):** `tower-number-aleph-one`.

- Abbreviation `𝔱 = ℵ₁`. Lean `TopologyByExample.towerNumber = Cardinal.aleph 1`, with the
  definition in `lean/TopologyByExample/Axioms/TowerNumber.lean`.
- Consistency: by the axiom implication from CH (Gödel 1940); also van Douwen, Handbook ch. 3,
  Theorem 5.1, p. 127, with κ = λ = ω₁.
- Consistency of the negation: van Douwen, Handbook ch. 3, Theorem 5.1, p. 127, with κ = λ = ω₂
  (then 𝔠 = 𝔱 = ω₂). Both cite an existing `reference` entry, `handbook-set-theoretic-topology`.
- The definition used on the problem page already matches: least length of a tower.

**No new secondary properties** are needed: `countable-extent`, `complete-linearly-orderable`,
`regular`, `frechet-urysohn` and `sequential` already exist.

## 3. The open combinations

### 3.1 What is true

- A = `10100100110` and B = `10100100111`, exactly the combinations listed in
  `content/problems/nyikos-problem-1.md`.
- Both are consistent with the 17 clauses. Neither is known to occur in ZFC, and neither is known
  to fail in any model.
- Both occur under 𝔱 = ω₁, so under CH: B by FR, A by FR^ℕ.
- In ZFC, B ⇒ A: if Y has B then Y^ℕ has A.

### 3.2 Horn and sum structure with A and B set aside

- The 86 remaining consistent rows are closed under AND (checked). Their meet-irreducibles plus
  the top are the 18 base rows of 2.1, and every one of the 86 is the AND of the base rows above
  it (checked).
- A and B are themselves meet-irreducible among the 88 (checked), so no sum of spaces with other
  rows realises either. That is consistent with their being open: a ZFC sum would solve the
  problem.
- If a space realising A or B is ever found, the clauses do not change. The full 88-row set is
  the model set of the same Horn theory, hence AND-closed. It has 12 meet-irreducible rows, A and
  B among them, plus the top (computed). Seven of the 17 ZFC base rows then become ANDs through A
  or B:
  - ω₁ (`10000100111`) and ω₁^ℕ (`10000100110`);
  - the rational sequence topology (`10100100001`);
  - both open extensions;
  - both FR sums.

  The research's "five more base spaces" is this net change: 18 = 13 − 2 + 7. The library would
  only shrink, and every sum involving the new witness has a row among the 88 (Horn closure).
  Nothing already proved is invalidated.
- If non-existence were ever shown consistent, the extra clause would be Horn:
  FC ∧ separable ∧ cc ∧ T2 ⇒ compact (with ∧ WLC to rule out only B).

### 3.3 Python: `decide` and the slice check (tooling T1)

- New result kind `Open(problem: str)`. `decide` returns it for a row that no implication refutes
  and no ZFC sum of base spaces realises, when an open problem whose `studies` lists the slice has
  a combination contained in the row. Otherwise the row is still `Unresolved` and the check fails.
- `check_slice`:
  - accepts `Open` rows;
  - computes the expected base rows as `meet_irreducibles(consistent − open) ∪ {top}`;
  - checks that `consistent − open` is AND-closed;
  - checks that no ZFC sum witnesses an open row (if one did, the problem would be solved and
    the record must be updated);
  - checks that every listed combination of such a problem is over the slice's properties.
- `conditional_results(c, s, r)` finds the conditional witness for an open row.
  - It searches the slice's base spaces plus a new optional slice field `conditional_spaces`
    (here `[franklin-rajagopalan-space, franklin-rajagopalan-power]`), with rows evaluated under
    each axiom literal in the problem's `axioms` and its Lean-verified consequences
    (`axiom_consequences`). So under `ch` as well as under `tower-number-aleph-one`.
  - This needs `space_row(c, sid, axioms)` to resolve an asserted `independent` value whose case
    axioms are covered by `axioms` (tooling T2).
- `status_rollup` counts `open` rows. `site build --strict` should not fail on an `Open` row
  (one that a recorded open problem explains), only on `expected` and genuinely `Unresolved` rows
  (decision D7).
- The site already groups open rows under their problem (`Site.problem_combinations`) and shows
  `conditional_results`. `classify_row` must map `Open` like `Unresolved`, to kind "open".

### 3.4 Lean: an honest statement (tooling T3 and parcels M, N)

Add a generic layer in a new file `lean/TopologyByExample/Slices/Open.lean`. It is additive:
`Horn.lean`, S1 and S2 stay untouched.

```lean
/-- Outcomes when some consistent rows are set aside as open. -/
inductive OpenOutcome (n m : ℕ) | refuted (c : Clause n) | witness (e : Expr (Fin m)) | «open»

def SliceData.solveExcept (D : SliceData n m) (O : List (Row n)) (r : Row n) : OpenOutcome n m :=
  if r ∈ O ∧ D.Consistent r then .open else (D.solve r).toOpen   -- refuted/witness as before

def SliceData.CoversExcept (D) (O) : Prop :=
  ∀ r, D.Consistent r → r ∉ O → (D.witnessExpr r).row D.baseRow = r      -- decidable

/-- `.open` is correct when the row is set aside and consistent: no claim either way. -/
def OpenOutcome.Correct (D) (O) (P) (B) (r) : OpenOutcome n m → Prop
  | .refuted c => c ∈ D.clauses ∧ c.eval r = false ∧ ∀ X [TopologicalSpace X], ¬Realises P X r
  | .witness e => Realises P (e.eval B) r
  | .open      => r ∈ O ∧ D.Consistent r

theorem SliceData.solveExcept_correct (hD : D.Valid P) (hP : ∀ i, (P i).SumConjunctive)
    (L : D.Library P) (hC : D.CoversExcept O) (r) : (D.solveExcept O r).Correct D O P L.space r
theorem SliceData.exists_realises_iff_consistent_of_not_mem (hD hP L hC) (r) (hr : r ∉ O) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r
theorem SliceData.exists_realises_iff_consistent_of_open (hD hP L hC)
    (hO : ∀ r ∈ O, ∃ X : TopCat.{u}, Realises P X r) (r) :
    (∃ X : TopCat.{u}, Realises P X r) ↔ D.Consistent r
```

The merged module `Slices/S3.lean` (lean_name `S3`) and `Slices/S3/Complete.lean` should prove:

1. `S3.valid : data.Valid prop`. The 17 clauses, in the priority order of `theory.csv`, reuse the
   S1 and S2 proofs. The two chain clauses are proved by composing instances: first countable ⇒
   Fréchet–Urysohn ⇒ sequential, then `SequentialSpace` ∧ countably compact ⇒ `SeqCompactSpace`;
   and Hausdorff ∧ WLC ⇒ regular, then metrization.
2. `S3.sumConjunctive`, reusing the eleven sum lemmas (all exist).
3. `S3.openRows : List (Row 11) := [rowA, rowB]`. `S3.openRows_consistent` (decide), and
   `S3.mem_openRows_iff`: `r ∈ openRows ↔ data.Consistent r ∧ r FC ∧ r sep ∧ r cc ∧ r T2 ∧
   ¬ r cpt` (decide). This ties the set-aside rows to the problem's statement.
4. `S3.coversExcept : data.CoversExcept openRows` (decide; see the performance risk R1).
5. `S3.solve_correct_library (r : Row 11) : (data.solveExcept openRows r).Correct …`
   (**correctness**, unconditional: on every row the algorithm cites a violated clause, returns a
   realising sum, or reports `open` for exactly A and B).
6. `S3.exists_topCat_realises_iff_consistent (r) (hr : r ∉ openRows) :
   (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r` (**completeness** for every row other
   than the two, in every universe).
7. `S3.exists_realises_open_iff_nyikos : (∃ r ∈ openRows, ∃ X : TopCat.{u}, Realises X r) ↔
   ∃ X : TopCat.{u}, FirstCountableTopology X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
   T2Space X ∧ ¬CompactSpace X`. The open rows are exactly Nyikos's question (from the clauses).
8. `S3.exists_realises_rowA_of_rowB : (∃ X : TopCat.{u}, Realises X rowB) → ∃ Y : TopCat.{u},
   Realises Y rowA` (countable power).
9. `S3.ncard_setOf_realisable_mem : {r | ∃ X : TopCat.{u}, Realises X r}.ncard ∈ Set.Icc 86 88`.
10. Conditional, in `Slices/S3/Conditional.lean` (parcel N):
    - `S3.exists_realises_of_towerNumber (h : towerNumber = ℵ₁) : ∀ r ∈ openRows, ∃ X : TopCat.{0},
      Realises X r`;
    - `S3.exists_topCat_realises_iff_consistent_of_ch (h : Cardinal.continuum.{0} = ℵ₁) (r) :
      (∃ X : TopCat.{0}, Realises X r) ↔ data.Consistent r`;
    - `S3.ncard_setOf_realisable_of_ch (h) : … .ncard = 88`.

    They are stated in `Type` because the axiom statements are universe-0. Lift through
    `ULift` (the existing `holds_of_homeomorph`) if every universe is wanted.

Content schema: the slice's `lean` field keeps `module`, `correctness` and `completeness`. For a
slice with open rows the generated `SliceCheck.lean` checks the "except" shapes (5 and 6) and the
`openRows` list against content's `Open` rows. Add an optional `conditional: [{axioms: [...],
declaration: ...}]` list (shape 10, standard axioms checked) so that the status roll-up and the
site can say "complete under 𝔱 = ℵ₁ / CH" when it is Lean-verified.

### 3.5 What the site shows

- **Before FR is in Lean** (and in a publishing build):
  - the two combinations are listed as **open**, grouped under Nyikos's Problem 1 and linked to
    its page, which is always published;
  - the 86 others are realised or refuted, all Lean-verified once the ZFC parcels are done.
    "Every published row is resolved" then holds except for the two that a recorded problem
    explains (with D7);
  - the conditional witness is unformalised, so the row may say "expected to occur assuming
    𝔱 = ω₁" only in `--drafts`.
- **Note:** in this plan FR is also needed for the two ZFC base rows 16 and 17. So the study
  cannot be complete in ZFC before FR is in Lean. Only the *conditional* part (FC under 𝔱 = ω₁
  and CH ⇒ 𝔱 = ω₁) can trail.
- **After N**: each open combination says "occurs assuming 𝔱 = ω₁ (in particular under the
  continuum hypothesis)", linked to FR and FR^ℕ and their Lean proofs. The problem page lists
  `tower-number-aleph-one` among its `axioms` and links the axiom page.

### 3.6 The CH example as its own parcel

With FR in ZFC (parcels D and J), the conditional example costs only:

- the FC-under-𝔱 = ω₁ half of FR's independent value;
- the FC transfer for FR^ℕ;
- `ch-implies-tower-number-aleph-one`;
- the three theorems of 3.4 item 10.

That is parcel N, medium overall, most of it inside D and J. The research's separate route, an
ω₁-tower built by recursion over an enumeration of `[ω]^ω` under CH, would be as hard as FR
itself and would still leave rows 16 and 17 needing the ZFC FR, so it is dropped.

## 4. Work parcels

The difficulty scale is low < low-medium < medium < medium-hard < hard. **Hard** marks a parcel
that needs the strongest allowed model (opus) with a written notebook (write-as-you-go; see the
memory note on hard-problem agents), and possibly splitting. Every parcel ends with
`uv run tools/gen_content_check.py`, `lake build` from a clean library build, `lake lint` and
`uv run pytest`.

The generated files `lean/TopologyByExample/Generated/ContentCheck.lean` and `SliceCheck.lean`,
the root `lean/TopologyByExample.lean`, `data/crosswalks/content--sources/differences.yaml` and
`LICENSING.md` are shared hot spots. Parallel parcels must serialise their final
regenerate-and-pin step, landing one at a time and rebasing.

### Phase 0: tooling (Python, then the Lean framework)

| id | parcel | depends | files | difficulty |
|---|---|---|---|---|
| T1 | **Chains and open rows in slices.** Slice front matter `chains:` (lists of theorem ids; the resolvent over the slice's properties is computed and validated); "slice clauses" (single theorems plus chains, with weakest status and union of π-Base citations) used by `decide`, `consistent_rows`, `impossible_combinations` (multi-theorem entries), `pibase_crosscheck`, the redundancy note and the site's refutation views. `Open` result kind, check changes and `--strict` behaviour (3.3). `conditional_spaces` field. Synthetic fixtures and tests; `content/README.md` sections "Slices" and "Open problems". | – | `src/topology_by_example/{content.py,slices.py}`, `site/{build.py,publish.py}`, `tests/test_slices*.py`, `tests/test_site.py`, `tests/fixtures/`, `content/README.md` | medium |
| T2 | **Independent values end to end.** `cases[].lean` (a declaration per case proving `axiom → P X` / `axiom → ¬P X`), emitted by the ContentCheck generator; publish rule (an independent cell is verified iff every case is `lean`); `space_row(..., axioms)` resolves cases; optional derived independence for constructions. | T1 (same files) | `content.py`, `content_lean.py`, `tools/gen_content_check.py`, `site/publish.py`, tests, `content/README.md` | medium |
| T3 | **Lean framework for open rows** (`Slices/Open.lean`, 3.4) and the **SliceCheck generator** for open-row studies ("except" shapes, `openRows`, compact per-row comparison of `solveExcept` with Python). Start with a timing spike: `decide` on a synthetic 11-property `CoversExcept` with 18 base rows; if slow, use `decide +kernel` or a `Nat`-bitmask reformulation with a proved equivalence (risk R1). | T1 | `lean/TopologyByExample/Slices/Open.lean`, `tools/gen_content_check.py`, `src/topology_by_example/content_lean.py`, tests | medium-hard |

### Phase 1: operators and general theorems (parallel with each other and with phase 0)

| id | parcel | depends | files | difficulty |
|---|---|---|---|---|
| A | Countable-power transfers (2.3; six theorems, one extended) | – | `lean/TopologyByExample/Operators/CountablePower.lean`, `content/theorems/countable-power-*.md` | low |
| B | Open-extension operator and its transfers (2.3) | – | new `lean/TopologyByExample/Operators/OpenExtension.lean`, `content/operators/open-extension.md`, `content/theorems/open-extension-*.md` | low-medium |
| C | One-point-compactification operator and its three transfers | – | new `lean/TopologyByExample/Operators/OnePoint.lean`, `content/operators/one-point-compactification.md`, `content/theorems/one-point-compactification-*.md` | low |
| D | **Towers and the tower number.** `IsTower`; the diagonal lemma; existence (Zorn on end-extensions); 𝔱 as the least length; ω₁ ≤ 𝔱; countable index sets bounded; regularity; CH ⇒ 𝔱 = ℵ₁. Axiom record `tower-number-aleph-one`; general theorem pages. | – | new `lean/TopologyByExample/Axioms/TowerNumber.lean`, `lean/TopologyByExample/Theorems/Towers.lean`, `content/axioms/tower-number-aleph-one.md`, `content/theorems/{countable-chain-pseudo-intersection,towers-exist,tower-number-properties,ch-implies-tower-number-aleph-one}.md` | **hard** |

### Phase 2: spaces

| id | parcel | depends | files | difficulty |
|---|---|---|---|---|
| E | `baire-space` | A | `content/spaces/baire-space/` | low |
| F | `double-arrow` | – | new `lean/TopologyByExample/Spaces/DoubleArrow.lean`, `content/spaces/double-arrow/`, `LICENSING.md` | low-medium |
| G | `rational-sequence-topology` | – | new `lean/TopologyByExample/Spaces/RationalSequence.lean`, `content/spaces/rational-sequence-topology/` | medium |
| H | `rational-sequence-compactification` (sc, ¬FC at ∞) | C, G | new `lean/TopologyByExample/Spaces/RationalSequenceCompactification.lean`, `content/spaces/rational-sequence-compactification/` | medium |
| I | the two open extensions; `nonempty` conditions on ω₁ and ω₁^ℕ | B | `content/spaces/{omega-one-open-extension,omega-one-power-open-extension}/`, **edits** `content/spaces/{omega-one,omega-one-power}/index.md` (coordinate) | low |
| J1 | **FR: construction**, T2, separable, ¬compact, WLC | D | new `lean/TopologyByExample/Spaces/FranklinRajagopalan.lean`, `content/spaces/franklin-rajagopalan-space/` | **hard** |
| J2 | **FR: sequential compactness and first countability iff 𝔱 = ω₁** (both cases of the independent value) | J1, T2 | same files | **hard** (medium-hard if J1 sets up the basis API well) |
| K | `franklin-rajagopalan-power`; the two sum spaces | J2, A, H | `content/spaces/{franklin-rajagopalan-power,franklin-rajagopalan-plus-compactification,franklin-rajagopalan-power-plus-compactification}/`, small `lean/TopologyByExample/Spaces/FranklinRajagopalanPower.lean` | low-medium |

Phases 1 and 2 have no interdependence beyond the table. Parallel groups: {A, B, C, D, F, G}, then
{E, H, I} as their inputs land, then J1 → J2 → K. Every phase-2 parcel adds grid spaces. Each one
must also add the space's source comparisons (book and π-Base cells) and pin any disagreement in
`differences.yaml` with a note. Book #65 and #95 rows, and π-Base S000057, S000093 and S000028,
were checked to agree with our planned rows on the eleven properties.

### Phase 3: the study

| id | parcel | depends | files | difficulty |
|---|---|---|---|---|
| L | Study record `content/slices/countability-and-compactness.md` (`in_progress: true`, properties, `chains`, 18 `base_spaces`, `conditional_spaces`, `lean_name: S3`); problem record update (`studies` + the new id, `axioms` + `tower-number-aleph-one`, `notes: [notes/merged-study/plan.md]`); re-pin differences. Body text is a placeholder for O. | T1, T2, all of E–K | `content/slices/`, `content/problems/nyikos-problem-1.md`, `data/crosswalks/content--sources/differences.yaml` | low |
| M | `Slices/S3.lean` and `Slices/S3/Complete.lean`: theorems 1–9 of 3.4; set the slice's `lean` field | T3, L | new `lean/TopologyByExample/Slices/S3.lean`, `lean/TopologyByExample/Slices/S3/Complete.lean`, `content/slices/countability-and-compactness.md` | medium |
| N | Conditional theorems (3.4 item 10) and the slice's `conditional` field; site wording for "occurs assuming …" | M, J2, D | new `lean/TopologyByExample/Slices/S3/Conditional.lean`, slice record, site templates if needed | low-medium |

### Phase 4: prose

| id | parcel | depends | files | difficulty |
|---|---|---|---|---|
| O | Sonnet rewrite and Opus check of every new page, front matter untouched. Pages: the study introduction (implications, the two chains, the examples, the open combinations); 10 space pages and their value/fact pages and results; two operator pages; about 20 transfer and general theorem pages; the axiom page; the problem page update (now with 𝔱 = ω₁, FR and the B ⇒ A result). Then `site build --drafts` review, and removing `in_progress` (owner's call). | each page's parcel; the study page after M | `content/**` bodies only | medium (volume) |

Pages can be written as each parcel lands; O is the final pass.

## 5. Risks

- **R1: `decide` cost.** S2's checks enumerate 128 rows. Here there are 2048 rows × 17 clauses ×
  18 base rows, for `CoversExcept`, `card` and the 2048-entry Python-agreement table. Kernel
  `decide` on `Fin 11 → Bool` functions may be slow or exceed limits, and `native_decide` is
  ruled out (non-standard axiom). Mitigation: the T3 spike first; bitmask (`Nat`, GMP-accelerated
  kernel operations) reformulations with an equivalence proof; a compact comparison table
  (refuted-clause index or base-space bitmask per row) instead of full expressions.
- **R2: FR in Lean** (D, J1, J2) is the critical path and the only genuinely hard mathematics in
  Lean. Splitting it as above keeps sessions bounded; the notebook discipline applies.
  Fallbacks:
  - existence of a tower by transfinite recursion with `Ordinal` instead of Zorn, if
    end-extension chains are awkward;
  - minimal 𝔱 by `csInf` over a nonempty set of ordinals (Ordinal is well-founded, so the inf is
    attained).
- **R3: Concurrent edits.** Parcel I edits `content/spaces/omega-one*/index.md`, and every phase-2
  parcel regenerates ContentCheck. Coordinate with the agent currently editing `content/spaces/`
  and `lean/TopologyByExample/Spaces/`.
- **R4: Book chart flags.** New spaces with book cross-ids (#65, possibly #95, #31) bring the
  book's chart values into the grid comparison. Our π-Base check agrees on the eleven
  properties. The book's charts were not checked here, so expect a few pins.
- **R5: Sum spaces as pages.** Readers may find "FR plus a compactification" odd. Decision D3 has
  the alternative.

## 6. Decisions for the owner

- **D1. Study identity.** Recommended: a third study, id `countability-and-compactness`, name
  "Countability, metrizability and compactness", Lean `S3`, property order S1 then the five
  compactness-only properties, `order: 3`, S1 and S2 unchanged.
- **D2. How to obtain the two open combinations' witnesses and the FR rows.** Recommended: one
  ZFC FR space from a tower of length 𝔱, with first countability independent via a new axiom
  record **𝔱 = ℵ₁** (CH ⇒ it, Lean-verified; negation consistent by van Douwen's Theorem 5.1).
  - It is the literature's own condition (Vaughan's remark).
  - It gives the conditional examples almost free.
  - It puts a real independence result on FR's page.
  - Alternative: CH only. FR's first countability then cannot be settled (it is false when
    𝔱 > ω₁, which CH's negation does not force), so FR could not be a grid space. The CH examples
    would need a separate construction, and the ZFC rows 16 and 17 would need FR anyway.
- **D3. ZFC rows 16 and 17.** Recommended: the explicit sum spaces FR ⊔ C and FR^ℕ ⊔ C as base
  spaces (no framework change). Alternative: allow base spaces with partially known rows (FR
  itself as a base space whose unknown entry is killed by a summand), which needs three-valued
  rows in `decide`, the slice check and `Horn.lean`'s `Library`/`Covers`. That is cleaner for
  readers, but costs more and adds risk.
- **D4. Ψ-type space.** Recommended: the **rational sequence topology** (book #65, π-Base S000057)
  and its one-point compactification. Alternative: the Cantor tree (research's choice), which
  is equally easy and fully explicit, but has no book or π-Base id.
- **D5. Double arrow variant.** Options:
  - `unitInterval ×ₗ Bool` as is (two extra isolated points; no cross-ids, or a terminology note);
  - the π-Base/book version without the endpoints (cross-ids S000093 / #95, at the cost of
    re-proving the complete-order and order-topology facts on a subtype);
  - Helly space (book #107, π-Base S000105), which has the same row but harder proofs.

  Recommended: the first, with a note on the page. Switch to the second only if the owner wants
  the cross-ids.
- **D6. New operators.** Recommended: add **open extension** (book Example 16; two uses now, more
  later) and **one-point compactification** (one use now; makes the compactification's page and
  proofs factored). Alternative: model both as base spaces with directly proved values.
- **D7. `--strict` and open problems.** Recommended: a published study may be "complete" with rows
  that are open because of a recorded open problem. `--strict` fails only on unformalised or
  unexplained rows. Otherwise the merged study can never pass `--strict`.
- **D8. Chains: explicit or computed.** Recommended: explicit `chains:` in the slice record (the
  owner chooses the natural chain; the tooling validates it and checks completeness with the
  projection). Alternative: take chains from the SAT projection's provenance automatically.
- **D9. Publication order.** The merged study stays `in_progress` until all 86 ZFC rows and the
  grid are Lean-verified. Recommended: publish then, with the two combinations open, and add the
  conditional theorems (N) when ready, without waiting for them.

## 7. Where the repository differs from the earlier research

- The research expected to add regular, Fréchet–Urysohn and sequential, "metrizable ∧ sc ⇒
  compact" and "Lindelöf ∧ WLC ⇒ σ-compact" (the last "not found in Mathlib"). All of them now
  exist in `content/` with status `lean` (the last as
  `TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace`). The theory
  needs no new theorem.
- The research listed ℚ, discrete ℕ, βℕ, ω₁ and ω₁^ℕ as new spaces. They are now in `content/`
  (Lean types `ℚ`, `ℕ`, `Ultrafilter ℕ`, `(ω₁ : Ordinal.{0}).ToType`, `ℕ → OmegaOne`).
  ℕ^ℕ is still new; here it is a construction, not a base space.
- "18 meet-irreducible rows" in the research is 17 meet-irreducible rows plus the top row. Its
  CSV includes the one-point space, so the library size of 18 agrees.
- FR × C (research) becomes FR ⊔ C here. The sum needs only existing transfer theorems; a
  product would need countable compactness of products, which fails in general.
- The research's CH-specific FR (recursion over `[ω]^ω` under CH) is replaced by the ZFC FR from
  a 𝔱-tower plus the axiom 𝔱 = ℵ₁ (D2).
- The "dense open point" extension is the book's open extension topology (Example 16), here an
  operator.
- The Cantor tree is replaced by the rational sequence topology (D4).
- The research's Lean names `IsCountablyCompact.isSeqCompact` and `IsSeqCompact.isCountablyCompact`
  are not what the content uses: the content's theorems use instances (`lean: instance`). Mathlib's
  separable-not-second-countable example is `RealProdLexBool` in `Counterexamples/` (not a
  library dependency), so it is adapted, not imported.
