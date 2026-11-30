# Parcel D: the first ω₁ levels of the Franklin–Rajagopalan space (FR₁) and FR₁ ⊕ ℕ

Working note by an AI agent (Claude), 2026-11-30. Lean: `lean/TopologyByExample/Wip/FranklinRajagopalanInitial.lean`
(module `TopologyByExample.Wip.FranklinRajagopalanInitial`, ~640 lines). It builds with no errors or warnings,
`lake exe runLinter` on the module passes, there is no `sorry`, and the axioms are only `propext`,
`Classical.choice` and `Quot.sound`. No existing file was edited.

## Verdict on normality: FR₁ is normal (ZFC), but the sizing note's argument was wrong

The note (research.md §2.3) said FR's proof carries over unchanged, including "a closed set with bounded indices
lies in a compact `downSet α` plus finitely many points". **That step is false in FR₁ when 𝔱 > ℵ₁.** The first ω₁
tower members, a ⊆*-decreasing family of length ω₁ < 𝔱, have an infinite pseudo-intersection S
(`exists_infinite_forall_finite_inter_cotower`). S meets each `cotower i` (i < ω₁) finitely, so S is an infinite
closed discrete set of naturals in FR₁. It is closed, has no indices, and is not compact.

The repair is short. Let A and B be disjoint closed sets.
1. One of them, say A, has its indices bounded by some b < ω₁. Otherwise pick indices alternately from A and B,
   increasing. They converge to their supremum, which is again below ω₁ (ω₁ is regular), and it lies in both sets.
2. D = downSet(b) is compact and clopen. A ∖ D consists of naturals only, so it is open, and it is closed (A closed,
   D open). Hence A = (A ∩ D) ∪ (A ∖ D), a compact set plus a clopen set.
3. In a regular space, a compact set K and a clopen set N, each disjoint from a closed set B, have K ∪ N separated
   from B. Take U ⊇ K, V ⊇ B disjoint, then use U ∪ N and V ∖ N (`separatedNhds_union_of_isCompact_of_isClopen`).

So the SN combination (separable, first countable, normal, not Lindelöf, Hausdorff) has a ZFC witness: FR₁ ⊕ ℕ, or
FR₁ itself where countable compactness does not matter.

## Definitions

- `FranklinRajagopalan.initialIndex : OmegaOne → Index` is the index whose ordinal is the countable ordinal x. It is
  strictly monotone and its range is `{i | towerOrd i < ω₁}`.
- `FranklinRajagopalan.initialSet : Set FranklinRajagopalan` is `range nat ∪ index '' {i | towerOrd i < ω₁}`.
- `FranklinRajagopalanInitial` is `abbrev … := ↥initialSet`, with the subspace topology. Because it is an `abbrev`,
  subtype instances apply to it.
- Points: `natPoint n` and `indexPoint x` (x : OmegaOne). `natPoint_or_indexPoint` says these are all the points.
- `downSetOf x := (↑) ⁻¹' downSet (initialIndex x)`, the points below x: compact, open and countable.

Content `lean.type` fields would be `TopologyByExample.FranklinRajagopalanInitial` and
`TopologyByExample.FranklinRajagopalanInitial ⊕ ℕ`.

## Declarations (plain statements; what each backs)

In namespace `TopologyByExample`:
- `separatedNhds_union_of_isCompact_of_isClopen`: in a regular space, (compact ∪ clopen) is separated from any
  disjoint closed set. General; used by normality.

In namespace `TopologyByExample.FranklinRajagopalan` (lemmas about FR):
- `towerOrd_initialIndex`, `towerOrd_initialIndex_lt`, `initialIndex_strictMono`, `initialIndex_injective`,
  `initialIndex_lt_initialIndex`, `initialIndex_le_initialIndex`, `exists_initialIndex_eq`, `range_initialIndex`:
  bookkeeping.
- `countable_Iio_of_towerOrd_lt`: an index with countable ordinal has countably many predecessors.
- `isCountablyGenerated_nhds_index`: an index with countably many predecessors has a countable neighbourhood basis.
  This is the FR file's first-countability argument, localised. **It is missing from the FR file**: there it is
  inlined in `firstCountableTopology_of_towerNumber_eq`.
- `exists_infinite_forall_finite_inter_cotower (h : 𝔱 ≠ ℵ₁)`: an infinite S ⊆ ℕ with `S ∩ cotower i` finite for every
  i < ω₁. Otherwise the first ω₁ tower members would form a tower, giving 𝔱 ≤ ℵ₁.
- `initialSet`, `nat_mem_initialSet`, `index_mem_initialSet`, `downSet_subset_initialSet`.
- `isOpen_initialSet`: FR₁ is open in FR.
- `initialSet_eq_univ_iff : initialSet = univ ↔ 𝔱 = ℵ₁` (FR₁ = FR exactly when 𝔱 = ℵ₁).

In namespace `TopologyByExample.FranklinRajagopalanInitial`:
- `natPoint`, `indexPoint`, `natPoint_or_indexPoint`, `natPoint_inj`, `isOpenEmbedding_val`.
- `isOpen_of_forall_eq_natPoint`: every set of naturals is open.
- `instLocallyCompactSpace`, `instWeaklyLocallyCompactSpace` (WLC), `instT2Space` (T2), `instSeparableSpace` (sep).
- `instFirstCountableTopology` (FC, in ZFC).
- `isClosedEmbedding_indexPoint`: the indices are a closed copy of ω₁ (`OmegaOne` with its order topology).
- `not_lindelofSpace` (¬Lin), `not_compactSpace` (¬cpt), `not_perfectlyNormalSpace` (¬PN, from the closed copy of ω₁
  and `OmegaOne.not_perfectlyNormalSpace`).
- `exists_strictMono_forall_mem`: a cofinal-sequence helper on `OmegaOne`.
- `exists_forall_le_of_disjoint`: of two disjoint closed sets, one has its indices bounded below ω₁.
- `downSetOf`, `isOpen_downSetOf`, `isCompact_downSetOf`, `indexPoint_mem_downSetOf`, `countable_downSetOf`.
- `separatedNhds_of_forall_le`, and `instNormalSpace` (nor, in ZFC).
- `homeomorphOfTowerNumberEq (h : 𝔱 = ℵ₁) : FR₁ ≃ₜ FR`.
- `seqCompactSpace_of_towerNumber_eq`, `countablyCompactSpace_of_towerNumber_eq`: sc and cc under 𝔱 = ℵ₁.
- `not_countablyCompactSpace_of_towerNumber_ne`, `not_seqCompactSpace_of_towerNumber_ne`: ¬cc and ¬sc under 𝔱 ≠ ℵ₁.
- `countablyCompactSpace_iff`, `seqCompactSpace_iff`: cc and sc each hold iff 𝔱 = ℵ₁.
- `discreteTopology_range_indexPoint_succ`: the successor indices are discrete.
- `two_pow_aleph_one_le_continuum`: if FR₁ is completely normal then 2^ℵ₁ ≤ 𝔠.
- `not_completelyNormalSpace_of_continuum_lt (𝔠 < 2^ℵ₁)`, `not_completelyNormalSpace_of_continuum_eq_aleph_one`
  (¬CN under CH).
- `completelyNormalSpace_of_completelyNormalSpace`: if FR is CN then FR₁ is CN.
- `isCompact_closure_image_indexPoint`: countable sets of indices have compact closure.
- `example`s for T0, T1, T25, regular and completely regular, all by instance.
- Sum with ℕ:
  - `not_countablyCompactSpace_nat`: discrete ℕ is not cc. A general fact; when integrating, move it elsewhere or
    drop it in favour of a content derivation.
  - `instNormalSpaceSumNat`, `instFirstCountableTopologySumNat`, `instSeparableSpaceSumNat`, `instT2SpaceSumNat`.
  - `weaklyLocallyCompactSpace_sum_nat`.
  - `not_lindelofSpace_sum_nat`, `not_countablyCompactSpace_sum_nat`, `not_seqCompactSpace_sum_nat`,
    `not_perfectlyNormalSpace_sum_nat`.
  - `completelyNormalSpace_sum_nat_iff` (CN of the sum ⇔ CN of FR₁), `not_completelyNormalSpace_sum_nat_of_continuum_lt`.

## The two rows on the nineteen properties

Order: FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN. Both rows agree with `grid-19.csv`.

**FR₁ (`franklin-rajagopalan-omega-one`): `10100100??1 | 111111?0`**

| prop | value | how |
|---|---|---|
| FC | 1 | direct: `instFirstCountableTopology` |
| SC | 0 | from ¬Lin by `second-countable-implies-lindelof` |
| sep | 1 | direct: `instSeparableSpace` |
| Lin | 0 | direct: `not_lindelofSpace` |
| met | 0 | from sep, ¬SC by `separable-metrizable-implies-second-countable` |
| T2 | 1 | direct: `instT2Space` |
| cpt | 0 | from ¬Lin (`compact-implies-sigma-compact`, `sigma-compact-implies-lindelof`); also direct: `not_compactSpace` |
| σc | 0 | from ¬Lin by `sigma-compact-implies-lindelof` |
| cc | independent | `countablyCompactSpace_of_towerNumber_eq` / `not_countablyCompactSpace_of_towerNumber_ne` (axiom `tower-number-aleph-one`) |
| sc | independent | `seqCompactSpace_of_towerNumber_eq` / `not_seqCompactSpace_of_towerNumber_ne` |
| WLC | 1 | direct: `instWeaklyLocallyCompactSpace` |
| T0, T1 | 1 | from T2 (`t2-implies-t1`, `t1-implies-t0`) |
| T2½ | 1 | from T2 + WLC: `t2-weakly-locally-compact-implies-regular`, then `t0-regular-implies-urysohn` |
| reg | 1 | `t2-weakly-locally-compact-implies-regular` |
| CR | 1 | `regular-weakly-locally-compact-implies-completely-regular` |
| nor | 1 | direct: `instNormalSpace` |
| CN | unknown | see "Open" below |
| PN | 0 | direct: `not_perfectlyNormalSpace`. Also derivable from the closed copy of ω₁: `well-order-not-perfectly-normal` and `subspace-perfectly-normal` |

**FR₁ ⊕ ℕ (`franklin-rajagopalan-omega-one-plus-naturals`): `10100100001 | 111111?0`.** Every value comes from the
summands by the `sum-*` transfers (all iff-all), with ℕ's row `1111110100111111111`. cc and sc are 0 in ZFC, via
`sum-countably-compact` and `sum-sequentially-compact` with ℕ's ¬cc/¬sc. CN is unknown exactly as for FR₁: by
`sum-completely-normal`, the sum is CN iff FR₁ is. Direct Lean for each is also given (the `…_sum_nat` declarations).

## Corrections to the sizing note

1. §2.3, normality bullet 3 ("a closed set with bounded indices lies in a compact `downSet α` plus finitely many
   points"): false when 𝔱 > ℵ₁. The repaired argument is above, and normality holds.
2. The brief's item 6, "FR₁ is the union of an increasing ω₁-sequence of compact open countable sets", is **false
   when 𝔱 > ℵ₁**. An increasing ω₁-chain of compact sets covering a space puts every countable set inside one
   member, so every countable set would have compact closure. But the infinite closed discrete set S would then lie
   in a compact set. (The `downSetOf x` are compact, open and countable, but they are only almost increasing, and
   some naturals may lie in none of them.) What is proved instead: each `downSetOf x` is compact, open and countable,
   and every countable set of indices has compact closure (`isCompact_closure_image_indexPoint`). Whether the
   statement holds under 𝔱 = ℵ₁ was not checked.
3. Otherwise the note's row claims are confirmed.

## Open

- **Complete normality of FR₁ (and of FR₁ ⊕ ℕ).** What is proved:
  - FR₁ CN ⇒ 2^ℵ₁ ≤ 𝔠, so FR₁ is not CN when 𝔠 < 2^ℵ₁ (e.g. under CH);
  - FR CN ⇒ FR₁ CN;
  - under 𝔱 = ℵ₁, FR₁ ≅ FR, so there the question is the existing `franklin-rajagopalan-complete-normality`
    problem.

  Not settled: 2^ℵ₁ = 𝔠, for instance under MA_ℵ₁ (where also 𝔱 > ℵ₁, so FR₁ ≠ FR). Suggest extending the FR
  complete-normality problem to list FR₁ and FR₁ ⊕ ℕ, with the 2^ℵ₁ vs 𝔠 condition. Under 𝔱 > ℵ₁, FR₁ also has the
  infinite closed discrete set S, which a Jones-type argument might use. Not pursued.

## Not done

Nothing in the brief is outstanding apart from the refuted item-6 claim (correction 2). No content records or slice
files were written: those are parcel A's.
