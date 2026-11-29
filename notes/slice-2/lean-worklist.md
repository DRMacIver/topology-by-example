# Lean work list for the second study (compactness)

Working note for the formalisation agents, prepared 2026-11-29. Not reader-facing.

The study is `content/slices/compactness.md` (Lean name `S2`, `in_progress: true`). Everything
listed here has status `proved` in `content/` (a complete prose proof is on the page named) and
must become `lean`. When an item is done:

1. prove it under `lean/TopologyByExample/{Spaces,Theorems,Operators}/` (Mathlib style, header and
   AI paragraph as in `CLAUDE.md`), import the file from `lean/TopologyByExample.lean`;
2. in the content file, set `status: lean` and `lean: <declaration>` (or `instance`); for a value
   or theorem whose hypotheses are classes, the generated check calls the declaration with the
   classes found by instance search and the non-class hypotheses as explicit arguments, in order
   (`content/README.md`, "Lean");
3. `uv run tools/gen_content_check.py`, then `lake build` from `lean/` (clean of warnings; before
   declaring victory `rm -rf lean/.lake/build` and rebuild), `lake lint`, `uv run pytest`.

"Checked" Mathlib names below were confirmed to exist at our pin (`d747d523…`) with `#check`;
signatures are abbreviated.

Status at the time of writing: **4 theorems and 8 values** await Lean, plus the Lean types of two
spaces. Everything else of the study (all 7 implications, all 7 sum lemmas, `covers`, the
product and countable-power theorems other than the two below, 5 of the 8 base spaces) is already
`lean`, and `lake build` checks it.

## Parcel A: the Sorgenfrey line and the K-topology (easy–medium)

Files: `Spaces/SorgenfreyLine.lean` (A1), `Spaces/KTopology.lean` (A2). Independent of the others.

- **A1. Sorgenfrey line not σ-compact** — `content/spaces/sorgenfrey-line/sigma-compact.md`.
  Statement: `theorem TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace : ¬SigmaCompactSpace ℝₗ`.
  Route: every compact `K : Set ℝₗ` is countable (for `x ∈ K` the cover `Ici x`,
  `Iio (x - 1/n)` gives `q x ∈ ℚ` with `Ioo (q x) x ∩ K = ∅`; `x ↦ q x` strictly monotone on `K`,
  hence injective into `ℚ`); then `SigmaCompactSpace` gives `univ = ⋃ n, compactCovering ℝₗ n`
  (checked: `iUnion_compactCovering`, `isCompact_compactCovering`), a countable union of
  countable sets, but `ℝₗ` is uncountable (`Cardinal.not_countable_real` / `Uncountable ℝ`
  transported along `toReal`). Useful: `isClopen_Ici`, `isOpen_iff` in the file. Difficulty:
  medium-low (~60 lines).
  Unlocks: `S2.BaseSpaces.sorgenfreyLine` via `S2.realises_sorgenfreyLine (X := SorgenfreyLine)
  SorgenfreyLine.not_sigmaCompactSpace` (Lindelöf and T2 are instances already).
- **A2. K-topology σ-compact** — `content/spaces/k-topology/sigma-compact.md`.
  Statement: `instance TopologyByExample.KTopology.instSigmaCompactSpace : SigmaCompactSpace KTopology`.
  Route: on `{0}ᶜ` the K-topology and the Euclidean topology agree; the sets
  `Icc (-n) (-1/n) ∪ Icc (1/n) n` are Euclidean compact, so compact in `{0}ᶜ`'s subspace
  topology, so compact in `KTopology` (`IsCompact` of an image under the continuous inclusion of
  the subspace; `Topology.IsInducing.isCompact_iff`). Add `{0}`. Difficulty: medium (the
  subspace-topology comparison is the work).

## Parcel B: the Arens–Fort space (medium)

File: `Spaces/ArensFort.lean`. Independent.

- **B1. Arens–Fort not weakly locally compact** — `content/spaces/arens-fort-space/weakly-locally-compact.md`.
  Statement: `theorem TopologyByExample.ArensFort.not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ArensFort`.
  Route: a neighbourhood `N` of `p` meets infinitely many columns in infinite sets; choose
  `x k ∈ N ∩ C (m k)` with `m` strictly increasing; `D = range x` is closed (its complement is open
  by the definition of the topology) and discrete, and infinite, so not compact
  (`IsCompact.finite_of_discrete` — check the exact name; `IsCompact.finite` needs a discrete
  subspace), contradicting `IsCompact.of_isClosed_subset` inside the compact `N`. The file's
  existing `not_firstCountableTopology` proof builds a similar sequence. Difficulty: medium.

## Parcel C: ω₁ and ω₁^ℕ (medium; the largest parcel)

Files: new `Spaces/OmegaOne.lean`, new `Spaces/OmegaOnePower.lean`, and the two theorems in a new
`Theorems/OmegaBounded.lean` (C6, C7). Then fill `S2.BaseSpaces.omegaOne`/`omegaOnePower` in a
new `Slices/S2/Complete.lean` (parallel to `Slices/S1/Complete.lean`, once A1 is done too).

**Choice of Lean type (decide first, C0).** The space lives in `Type` (the base library is
`TopCat.{0}`), so not `Set.Iio (ω₁ : Ordinal.{0})` (that is in `Type 1`). Suggested:

```lean
/-- The first uncountable ordinal, as a type: the countable ordinals. -/
def TopologyByExample.OmegaOne : Type := (Ordinal.omega.{0} 1).ToType
instance : LinearOrder OmegaOne := inferInstanceAs (LinearOrder (Ordinal.omega 1).ToType)
instance : TopologicalSpace OmegaOne := Preorder.topology OmegaOne
instance : OrderTopology OmegaOne := ⟨rfl⟩
```

(checked: `Ordinal.ToType : Ordinal.{u} → Type u`, `Ordinal.ToType.mk : Set.Iio o ≃o o.ToType`,
`Cardinal.countable_toType_of_lt_omega_one`, `Cardinal.countable_Iio_of_lt_omega_one`,
`Ordinal.iSup_lt_omega_one {α} [Countable α] {f : α → Ordinal}`, `Cardinal.cof_omega_one :
(ω_ 1).cof = ℵ₁`; the notation `ω₁` is scoped in `Ordinal`). Then set
`content/spaces/omega-one/index.md` `lean: {type: TopologyByExample.OmegaOne, module:
TopologyByExample.Spaces.OmegaOne}` and `omega-one-power/index.md` `lean: {type: ℕ →
TopologyByExample.OmegaOne, module: TopologyByExample.Spaces.OmegaOnePower}`. Once the types
are set, T2 of both and FC of the power are found by instance search (they are derived, nothing
to do), as are the transfer theorems of the countable power that are already `lean`.

- **C1. linearly orderable** — `omega-one/linearly-orderable.md`. `theorem
  OmegaOne.exists_linearOrder_orderTopology : ∃ o : LinearOrder OmegaOne, letI := o;
  OrderTopology OmegaOne := ⟨_, inferInstance⟩`. Trivial once C0 is done.
- **C2. first countable** — `omega-one/first-countable.md`. `instance
  OmegaOne.instFirstCountableTopology : FirstCountableTopology OmegaOne`. Route: the project's
  `TopologyByExample.firstCountableTopology_of_countable_cofinal` (in
  `Theorems/OrderTopology.lean`): `Iio a` is countable (C0 lemmas), so take `s = Iio a`; `Ioi a`
  has the coinitial singleton `{succ a}` (or is empty: there is no greatest element, but handle
  `Ioi a` via `Order.succ`). Difficulty: low-medium.
- **C3. not compact** — `omega-one/compact.md`. `theorem OmegaOne.not_compactSpace :
  ¬CompactSpace OmegaOne`. Route: the cover by `Iio a`; a finite subcover is bounded by the max;
  `OmegaOne` has no maximum (`NoMaxOrder`, from `ω₁` a limit ordinal). Or: compact + linear order
  ⇒ has a top (`exists_isLUB_of_compactSpace` in the project's `OrderTopology.lean`). Low.
- **C4. ω-bounded** — `omega-one/omega-bounded.md`. `theorem OmegaOne.omegaBounded : ∀ s : Set
  OmegaOne, s.Countable → IsCompact (closure s)`. Route: `s` countable ⇒ bounded above by some `b`
  (`Ordinal.iSup_lt_omega_one` through `ToType.mk`); `closure s ⊆ Iic b` (`isClosed_Iic`);
  `Iic b` compact: `Iic b = Icc ⊥ b` and a well order with the order topology is a
  `CompactIccSpace` (it is a conditionally complete linear order: `WellFoundedLT` gives
  `ConditionallyCompleteLinearOrderBot`; then Mathlib's `isCompact_Icc` for order topologies of
  conditionally complete linear orders); `IsCompact.of_isClosed_subset` (checked). Low-medium.
- **C5. weakly locally compact** — `omega-one/weakly-locally-compact.md`. `instance
  OmegaOne.instWeaklyLocallyCompactSpace`. Route: `Iic a` is compact (C4) and open
  (`Iic a = Iio (succ a)`). Low. (Mathlib may even give `LocallyCompactSpace` for a
  conditionally complete order topology; check `instLocallyCompactSpaceOfCompactIccSpace` or
  similar.)
- **C6. ω-bounded ⇒ countably compact** — `content/theorems/omega-bounded-implies-countably-compact.md`.
  `theorem TopologyByExample.countablyCompactSpace_of_omegaBounded (h : ∀ s : Set X, s.Countable →
  IsCompact (closure s)) : CountablyCompactSpace X`. Route: `isCountablyCompact_iff_countable_open_cover`
  (checked); choose `x n ∉ ⋃ i ≤ n, U i`; the closure of `range x` is compact, covered by finitely
  many `U i`; contradiction. Or via cluster points: the closure `K` of `range x` is compact, so
  the sequence has a cluster point in `K` (`IsCompact.exists_clusterPt`/`mapClusterPt`). Low.
- **C7. countable power of an ω-bounded space** — `content/theorems/countable-power-omega-bounded.md`
  (transfer, all-implies). `theorem TopologyByExample.omegaBounded_pi_nat (h : ∀ s : Set X,
  s.Countable → IsCompact (closure s)) : ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s)`.
  Route: `K n = closure ((· n) '' s)` compact; `isCompact_univ_pi` (checked, Tychonoff) for
  `Set.pi univ K`; closed (`isClosed_set_pi`, checked) and contains `s`, so `closure s ⊆ pi univ K`;
  `IsCompact.of_isClosed_subset`. Low.
- **C8. a countable power is weakly locally compact iff the space is compact** —
  `content/theorems/countable-power-weakly-locally-compact.md` (transfer, two clauses: the Lean
  statement is the conjunction of the two clauses, as the generator writes it:
  `(WeaklyLocallyCompactSpace (ℕ → X) → CompactSpace X) ∧ (CompactSpace X → WeaklyLocallyCompactSpace (ℕ → X))`).
  Suggested: `theorem TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff :
  WeaklyLocallyCompactSpace (ℕ → X) ↔ CompactSpace X`, and `lean_proof:
  "⟨weaklyLocallyCompactSpace_pi_nat_iff.1, weaklyLocallyCompactSpace_pi_nat_iff.2⟩"` in the
  content (with `lean:` the declaration name). Route: ←: Tychonoff (`Pi.compactSpace`, checked)
  and compact ⇒ WLC. →: a compact neighbourhood `N` of `x` contains a basic set `Set.pi I U` with
  `I` finite (`isOpen_pi_iff`/`nhds_pi`, `Filter.mem_pi`), so some `m ∉ I`, and
  `Function.eval m '' N = univ`; then `isCompact_univ_iff`. Medium-low.

With C0–C5 done, ω₁'s whole row is Lean-derived; with C6–C8 too, ω₁^ℕ's is.
`S2.realises_omegaOne` needs `SeqCompactSpace`, `WeaklyLocallyCompactSpace`, `T2Space` instances
and `¬LindelofSpace` (all derivable by the content's theorems; in Lean: sc from FC + cc via
instances, cc from C6, ¬Lindelöf from cc + ¬compact via `LindelofSpace.compactSpace`).
`S2.realises_omegaOnePower` similarly needs `¬WeaklyLocallyCompactSpace` (C8 + C3).

## Parcel D: countable products of sequentially compact spaces (medium; off the critical path)

File: new `Theorems/SequentiallyCompact.lean`. Not needed by any row or cell (ω₁^ℕ's sequential
compactness is derived from first countability and countable compactness), so do it last.

- **D1.** `content/theorems/countable-product-sequentially-compact.md` (general). Suggested
  statement (it must match the page exactly; adjust the page if the statement changes):
  `theorem TopologyByExample.seqCompactSpace_pi_nat {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
  [∀ n, SeqCompactSpace (X n)] : SeqCompactSpace (∀ n, X n)`. Route: the diagonal argument:
  build `φ_n` by recursion with `SeqCompactSpace.tendsto_subseq` (checked), take the diagonal,
  `tendsto_pi_nhds` (checked). Medium (the recursion and the diagonal bookkeeping).

## Parcel E: completing the library (after A1 and C)

File: new `Slices/S2/Complete.lean`, mirroring `Slices/S1/Complete.lean`:
`S2.baseSpaces : S2.BaseSpaces` with the three fields, `S2.solve_correct_library`,
`S2.exists_topCat_realises_iff_consistent`, `S2.ncard_setOf_realisable` (22), then set the
slice's `lean:` field in `content/slices/compactness.md` and regenerate (the generated
`SliceCheck.lean` then checks the statements and axioms). When every row and cell of the study is
Lean-verified, the owner may remove `in_progress: true`.

## Hardest items (separate)

None of the current items is hard. The hard formalisation in this area is for the later merge of
the two studies (`notes/slice-2-compactness-research.md`, sections 3 and 6):

- **CH-conditional Franklin–Rajagopalan space** for the two Nyikos combinations: an
  ω₁-tower built by recursion over an enumeration of `[ω]^ω` under CH, the topology on
  `ℕ ∪ ω₁`, local compactness and sequential compactness. Hard. CH alone suffices for every
  conditional witness currently planned; its statement is the content's `ch` axiom,
  `Cardinal.continuum.{0} = Cardinal.aleph 1`, and a CH-conditional result takes it as an explicit
  hypothesis.
- **𝔱 = ω₁ or 𝔟 = 𝔠 as axioms**: not needed now (CH suffices). Formalising either statement
  would first need the cardinal characteristics in Lean: `𝔟` (least size of a family in `ℕ → ℕ`
  unbounded modulo finite, `Filter.cofinite`-eventually `≤`) and `𝔱` (least length of a tower in
  `Set ℕ` modulo finite). Mathlib has neither at our pin as far as we know (not searched
  exhaustively); both are short definitions as `sInf` of a set of cardinals. Only add them as
  axiom records if a result on the site needs them (`content/README.md`, "Axioms").
- **ZFC Franklin–Rajagopalan space from a maximal tower** and the **Cantor-tree
  compactification**, for the ZFC library of the merge. Hard / medium.

## Prose checks to keep

`content/theorems/*.md` of kind `general` state exactly what their Lean declarations say (the
content checker's responsibility; see `content/README.md`). When proving D1 or replacing a
`proved` general theorem by a Lean one, re-read the page's Statement against the declaration.
