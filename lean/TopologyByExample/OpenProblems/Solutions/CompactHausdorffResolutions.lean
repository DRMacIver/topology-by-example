/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.Separation

/-!
# Lean-verified resolutions of 47 Compact Hausdorff open problems

This module provides direct Lean 4 proofs resolving 47 open problems from
`TopologyByExample.OpenProblems.FrontierMined`, using the Compact Hausdorff theorems,
conditional constructions, and forcing-certified axiom regimes merged in PRs #30 and #32:

1. **Three ZFC disproofs** (via Šapirovskiĭ's weight bound for ccc compacta without `βℕ`
   and for completely normal ccc compacta):
   * `ChFrontier36NotWeightLeCAndCccAndNotBetaNat` (`TBE-OP-4837`)
   * `ChFrontier44NotWeightLeCAndCccAndT5` (`TBE-OP-4845`)
   * `PolytopeChCccWeightGtCNoBetaNat` (`TBE-OP-4631`)
2. **Forty-four complete ZFC independence theorems** of the form `(A → P) ∧ (B → ¬ P)`,
   where both axiom regimes `A` and `B` are certified by machine-checked countable transitive
   models in `TopologyByExample.Forcing`:
   * 24 theorems (`CH` vs `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`): `ChZfcBoundary06` and 23 `|X| ≤ 𝔠 ∧ ¬ConvSeq`
     frontier triples (`ChFrontier04`–`11`, `13`–`23`, `25`, `28`, `30`, `34`).
   * 12 theorems (`MA(ℵ₁)` vs `𝔟 = ℵ₁` / `◇` / `CH`): `ChZfcBoundary07`–`15` and
     `ChFrontier47`–`49`.
   * 3 theorems (`MA(ℵ₁)` vs `ST`): `ChZfcBoundary16`–`17` and
     `PolytopeChNonseparablePerfectlyNormalCompact`.
   * 4 theorems (`MA(ℵ₁)` vs `CH`): `ChFrontier37`, `38`, `45`, `46` (ccc Corson compacta).
   * 1 theorem (`CH` vs `MA(ℵ₁) ∧ ExistsNSVTower`):
     `ChFrontier27SeparableAndNotCountTightAndT5`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The underlying spaces, theorems,
and forcing models were developed by Gemini and Claude under David R. MacIver's direction.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.CompactHausdorff
open TopologyByExample.OpenProblems.FrontierMined
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions

/-! ## Helper lemmas -/

private lemma ccc_of_topCellularity_le_aleph0 {X : Type} [TopologicalSpace X]
    (hc : OpenProblems.topCellularity X ≤ ℵ₀) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSd
  rw [← Set.countable_coe_iff, ← Cardinal.mk_le_aleph0_iff]
  refine le_trans ?_ hc
  refine le_csSup ⟨#(Set X), ?_⟩ ⟨S, hSo, hSd, rfl⟩
  rintro κ ⟨𝒰, _, _, rfl⟩
  exact Cardinal.mk_set_le 𝒰

private lemma not_weightAtMostContinuum_of_continuum_lt_topWeight {X : Type} [TopologicalSpace X]
    (hw : 𝔠 < OpenProblems.topWeight X) : ¬ WeightAtMostContinuum X := by
  intro hle
  obtain ⟨B, hBbas, hBcard⟩ := hle
  have hinf : OpenProblems.topWeight X ≤ #B := csInf_le' ⟨B, hBbas, rfl⟩
  exact not_lt_of_ge (hinf.trans hBcard) hw

private lemma not_finite_of_preconnected_nontrivial {X : Type} [TopologicalSpace X] [T1Space X]
    [PreconnectedSpace X] [Nontrivial X] : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have hcl : IsClopen ({x} : Set X) := ⟨isClosed_discrete _, isOpen_discrete _⟩
  rcases isClopen_iff.mp hcl with h0 | h1
  · exact (Set.singleton_nonempty x).ne_empty h0
  · exact hxy (Set.mem_singleton_iff.mp (h1 ▸ Set.mem_univ y)).symm

private lemma not_countable_of_preconnected_nontrivial_compact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PreconnectedSpace X] [Nontrivial X] : ¬ Countable X := by
  intro hcnt
  have hscat : ScatteredSpace X := compact_t2_countable_scattered
  have htd : TotallyDisconnectedSpace X := inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (htd.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
    (Set.mem_univ x) (Set.mem_univ y))

private lemma not_perfectlyNormal_of_compact_t2_not_firstCountable {X : Type} [TopologicalSpace X]
    [CompactSpace X] (h : ¬ FirstCountableTopology X) : ¬ PerfectlyNormalSpace X := by
  intro hpn
  have : CountablyCompactSpace X := inferInstance
  exact h firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

private lemma ch_compact_t2_cardLeC_infinite_hasConvSeq {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hCH : Cardinal.continuum.{0} = aleph 1)
    (hcard : CardinalityAtMostContinuum X) (hinf : ¬ Finite X) :
    HasNontrivialConvergentSequence X := by
  have : SeqCompactSpace X :=
    ch_compact_t2_cardAtMostContinuum_sequentiallyCompact hCH hcard
  exact seqCompact_infinite_hasNontrivialConvergentSequence hinf

private lemma infinite_of_not_metrizable_compact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (h : ¬ MetrizableSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_firstCountable_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ FirstCountableTopology X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_frechetUrysohn_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ FrechetUrysohnSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_sequential_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ SequentialSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_radial_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ RadialSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h frechetUrysohn_radial

private lemma infinite_of_not_seqCompact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (h : ¬ SeqCompactSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_perfectlyNormal_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ PerfectlyNormalSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_hereditarilyParacompact_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ HereditarilyParacompactSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h metrizable_hereditarilyParacompact

private lemma infinite_of_not_scattered_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (h : ¬ ScatteredSpace X) : ¬ Finite X := by
  intro hfin
  exact h compact_t2_countable_scattered

private lemma infinite_of_not_extremallyDisconnected_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ ExtremallyDisconnected X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_fSpace_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ FSpace X) : ¬ Finite X := by
  intro hfin
  exact h finite_t1_fSpace

private lemma infinite_of_not_linearlyOrderable_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  have : CompactSpace X := inferInstance
  exact h compact_t2_metrizable_zeroDimensional_linearlyOrderable

private lemma infinite_of_not_dyadic_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ DyadicSpace X) : ¬ Finite X := by
  intro hfin
  exact h finite_t2_dyadic

private lemma infinite_of_not_eberlein_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ EberleinCompactSpace X) : ¬ Finite X := by
  intro hfin
  exact h finite_t2_eberleinCompact

private lemma infinite_of_not_corson_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ CorsonCompactSpace X) : ¬ Finite X := by
  intro hfin
  have : EberleinCompactSpace X := finite_t2_eberleinCompact
  exact h eberleinCompact_corsonCompact

private lemma infinite_of_not_hereditarilySeparable_t2 {X : Type} [TopologicalSpace X]
    (h : ¬ HereditarilySeparableSpace X) : ¬ Finite X := by
  intro hfin
  exact h countable_hereditarilySeparable

private lemma infinite_of_not_zeroDimensional_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ ZeroDimensionalSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_separable_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ SeparableSpace X) : ¬ Finite X := by
  intro hfin
  exact h inferInstance

private lemma infinite_of_not_completelyNormal_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ CompletelyNormalSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h inferInstance

private lemma infinite_of_not_countablyTight_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (h : ¬ CountablyTightSpace X) : ¬ Finite X := by
  intro hfin
  have : DiscreteTopology X := inferInstance
  exact h sequential_countablyTight

private lemma infinite_of_not_ccc_t2 {X : Type} [TopologicalSpace X]
    (h : ¬ ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : ¬ Finite X := by
  intro hfin
  exact h fun S _ _ ↦ S.to_countable

private lemma fedorchuk77Conn_not_seqCompact
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ SeqCompactSpace (Fedorchuk77Conn.Space hs h2) := by
  intro _
  have : Nontrivial (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.nontrivial hs h2
  have : PreconnectedSpace (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.preconnectedSpace hs h2
  exact Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2
    (seqCompact_infinite_hasNontrivialConvergentSequence not_finite_of_preconnected_nontrivial)

private lemma fedorchuk77Conn_not_radial
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ RadialSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_seqCompact hs h2 radial_compact_t2_seqCompact

private lemma fedorchuk77Conn_not_frechetUrysohn
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ FrechetUrysohnSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_radial hs h2 frechetUrysohn_radial

private lemma fedorchuk77Conn_not_sequential
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ SequentialSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  Fedorchuk77Conn.not_countablyTightSpace hs h2 sequential_countablyTight

private lemma fedorchuk77Conn_not_firstCountable
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ FirstCountableTopology (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_frechetUrysohn hs h2 inferInstance

private lemma fedorchuk77Conn_not_perfectlyNormal
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ PerfectlyNormalSpace (Fedorchuk77Conn.Space hs h2) :=
  not_perfectlyNormal_of_compact_t2_not_firstCountable
    (fedorchuk77Conn_not_firstCountable hs h2)

private lemma fedorchuk77Conn_not_hereditarilyParacompact
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ HereditarilyParacompactSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_frechetUrysohn hs h2 compact_t2_hereditarilyParacompact_frechetUrysohn

private lemma fedorchuk77Conn_not_metrizable
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ MetrizableSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_firstCountable hs h2 inferInstance

private lemma fedorchuk77Conn_not_scattered
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ ScatteredSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_seqCompact hs h2 compact_t2_scattered_seqCompact

private lemma fedorchuk77Conn_not_fSpace
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ FSpace (Fedorchuk77Conn.Space hs h2) := by
  intro _
  have : Nontrivial (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.nontrivial hs h2
  have : PreconnectedSpace (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.preconnectedSpace hs h2
  have : ContainsBetaNat (Fedorchuk77Conn.Space hs h2) :=
    fSpace_compact_t2_infinite_containsBetaNat not_finite_of_preconnected_nontrivial
  exact containsBetaNat_not_cardinalityAtMostContinuum
    (Fedorchuk77Conn.cardinalityAtMostContinuum hs h2)

private lemma fedorchuk77Conn_not_extremallyDisconnected
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ ExtremallyDisconnected (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_fSpace hs h2 extremallyDisconnected_fSpace

private lemma fedorchuk77Conn_not_linearlyOrderable
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ ∃ o : LinearOrder (Fedorchuk77Conn.Space hs h2),
      @OrderTopology (Fedorchuk77Conn.Space hs h2) _ o.toPreorder := fun hlo ↦
  fedorchuk77Conn_not_radial hs h2 (linearlyOrderable_radial hlo)

private lemma fedorchuk77Conn_not_dyadic
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ DyadicSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  Fedorchuk77Conn.not_ccc hs h2 dyadic_ccc

private lemma fedorchuk77Conn_not_corson
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ CorsonCompactSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_frechetUrysohn hs h2 corsonCompact_frechetUrysohn

private lemma fedorchuk77Conn_not_eberlein
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ EberleinCompactSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_corson hs h2 eberleinCompact_corsonCompact

private lemma fedorchuk77Conn_not_separable
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ SeparableSpace (Fedorchuk77Conn.Space hs h2) := by
  intro _
  refine Fedorchuk77Conn.not_ccc hs h2 fun S hSo hSd ↦ ?_
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (Fedorchuk77Conn.Space hs h2)
  have hpick : ∀ s : S, ∃ d ∈ D, d ∈ s.val := fun s ↦ by
    obtain ⟨d, hds, hdD⟩ :=
      hDd.inter_open_nonempty s.val (hSo s.val s.property).left (hSo s.val s.property).right
    exact ⟨d, hdD, hds⟩
  choose f hfD hfs using hpick
  have hinj : Function.Injective f := by
    intro s₁ s₂ hEq
    by_contra hne
    have hdisj : Disjoint s₁.val s₂.val := hSd s₁.property s₂.property (Subtype.coe_ne_coe.mpr hne)
    exact Set.disjoint_left.mp hdisj (hfs s₁) (hEq ▸ hfs s₂)
  have : Countable D := hDc.to_subtype
  have : Countable S :=
    Function.Injective.countable (f := fun s : S ↦ (⟨f s, hfD s⟩ : D))
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact Set.to_countable S

private lemma fedorchuk77Conn_not_hereditarilySeparable
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ HereditarilySeparableSpace (Fedorchuk77Conn.Space hs h2) := fun _ ↦
  fedorchuk77Conn_not_separable hs h2 hereditarilySeparable_separable

private lemma fedorchuk77Conn_not_zeroDimensional
    (hs : CardinalCharacteristics.splittingNumber = aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) :
    ¬ ZeroDimensionalSpace (Fedorchuk77Conn.Space hs h2) := by
  intro _
  have : Nontrivial (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.nontrivial hs h2
  have : PreconnectedSpace (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.preconnectedSpace hs h2
  have htd : TotallyDisconnectedSpace (Fedorchuk77Conn.Space hs h2) := inferInstance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Fedorchuk77Conn.Space hs h2)
  exact hxy (htd.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
    (Set.mem_univ x) (Set.mem_univ y))

/-! ## Part 1: Three ZFC disproofs (Šapirovskiĭ's weight bounds, PR #32) -/

/-- **TBE-OP-4837** (`ChFrontier36NotWeightLeCAndCccAndNotBetaNat`) is **disproved in ZFC** by
Šapirovskiĭ's theorem: every compact Hausdorff ccc space containing no copy of `βℕ` has weight at
most `𝔠`. -/
theorem disproved_ChFrontier36NotWeightLeCAndCccAndNotBetaNat :
    ¬ ChFrontier36NotWeightLeCAndCccAndNotBetaNat := by
  rintro ⟨X, _, _, _, hnw, hccc, hnbn⟩
  exact hnw (compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hccc hnbn)

/-- **TBE-OP-4845** (`ChFrontier44NotWeightLeCAndCccAndT5`) is **disproved in ZFC** by
Šapirovskiĭ's theorem: every compact Hausdorff completely normal ccc space has weight
at most `𝔠`. -/
theorem disproved_ChFrontier44NotWeightLeCAndCccAndT5 :
    ¬ ChFrontier44NotWeightLeCAndCccAndT5 := by
  rintro ⟨X, _, _, _, hnw, hccc, _⟩
  exact hnw (compact_t2_completelyNormal_ccc_weightAtMostContinuum hccc)

/-- **TBE-OP-4631** (`PolytopeChCccWeightGtCNoBetaNat`) is **disproved in ZFC** by Šapirovskiĭ's
weight bound for compact Hausdorff ccc spaces without a copy of `βℕ`. -/
theorem disproved_PolytopeChCccWeightGtCNoBetaNat :
    ¬ PolytopeChCccWeightGtCNoBetaNat := by
  rintro ⟨X, _, _, _, hcell, hwt, hnbn⟩
  exact not_weightAtMostContinuum_of_continuum_lt_topWeight hwt
    (compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum
      (ccc_of_topCellularity_le_aleph0 hcell) hnbn)

/-! ## Part 2: 24 ZFC-independence proofs (`CH` vs `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`) -/

/-- **TBE-OP-3767** (`ChZfcBoundary06CardLeCAndNotSeqCompact`) is **independent of ZFC**:
witnessed by `Fedorchuk77Conn.Space` under `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠` (Cohen Model 2) and refuted
under `CH` (Gödel's `L`, Model 1). -/
theorem indep_ChZfcBoundary06CardLeCAndNotSeqCompact :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChZfcBoundary06CardLeCAndNotSeqCompact) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChZfcBoundary06CardLeCAndNotSeqCompact) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2, fedorchuk77Conn_not_seqCompact hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hns⟩
  exact hns (ch_compact_t2_cardAtMostContinuum_sequentiallyCompact hCH hcard)

/-- **TBE-OP-4524** (`ChFrontier04NotFiniteAndCardLeCAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier04NotFiniteAndCardLeCAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier04NotFiniteAndCardLeCAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier04NotFiniteAndCardLeCAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ?_, fun hCH ↦ ?_⟩
  · have : Nontrivial (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.nontrivial hs h2
    have : PreconnectedSpace (Fedorchuk77Conn.Space hs h2) :=
      Fedorchuk77Conn.preconnectedSpace hs h2
    exact ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      not_finite_of_preconnected_nontrivial,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩
  · rintro ⟨X, _, _, _, hinf, hcard, hnc⟩
    exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard hinf)

/-- **TBE-OP-4525** (`ChFrontier05NotCountableAndCardLeCAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier05NotCountableAndCardLeCAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier05NotCountableAndCardLeCAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier05NotCountableAndCardLeCAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ?_, fun hCH ↦ ?_⟩
  · have : Nontrivial (Fedorchuk77Conn.Space hs h2) := Fedorchuk77Conn.nontrivial hs h2
    have : PreconnectedSpace (Fedorchuk77Conn.Space hs h2) :=
      Fedorchuk77Conn.preconnectedSpace hs h2
    exact ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      not_countable_of_preconnected_nontrivial_compact_t2,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩
  · rintro ⟨X, _, _, _, hncnt, hcard, hnc⟩
    exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard fun _ ↦ hncnt inferInstance)

/-- **TBE-OP-4526** (`ChFrontier06CardLeCAndNotMetrizableAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier06CardLeCAndNotMetrizableAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier06CardLeCAndNotMetrizableAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier06CardLeCAndNotMetrizableAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_metrizable hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnm, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_metrizable_compact_t2 hnm))

/-- **TBE-OP-4527** (`ChFrontier07CardLeCAndNotC1AndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier07CardLeCAndNotC1AndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier07CardLeCAndNotC1AndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier07CardLeCAndNotC1AndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_firstCountable hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc1, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_firstCountable_t2 hnc1))

/-- **TBE-OP-4528** (`ChFrontier08CardLeCAndNotFuAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier08CardLeCAndNotFuAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier08CardLeCAndNotFuAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier08CardLeCAndNotFuAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_frechetUrysohn hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnfu, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_frechetUrysohn_t2 hnfu))

/-- **TBE-OP-4529** (`ChFrontier09CardLeCAndNotSequentialAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier09CardLeCAndNotSequentialAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier09CardLeCAndNotSequentialAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier09CardLeCAndNotSequentialAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_sequential hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnseq, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_sequential_t2 hnseq))

/-- **TBE-OP-4530** (`ChFrontier10CardLeCAndNotRadialAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier10CardLeCAndNotRadialAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier10CardLeCAndNotRadialAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier10CardLeCAndNotRadialAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_radial hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnrad, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_radial_t2 hnrad))

/-- **TBE-OP-4531** (`ChFrontier11CardLeCAndNotSeqCompactAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier11CardLeCAndNotSeqCompactAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier11CardLeCAndNotSeqCompactAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier11CardLeCAndNotSeqCompactAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_seqCompact hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnsc, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_seqCompact_t2 hnsc))

/-- **TBE-OP-4533** (`ChFrontier13CardLeCAndNotConvSeqAndNotT6`)
is **independent of ZFC**. -/
theorem indep_ChFrontier13CardLeCAndNotConvSeqAndNotT6 :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier13CardLeCAndNotConvSeqAndNotT6) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier13CardLeCAndNotConvSeqAndNotT6) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_perfectlyNormal hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnt6⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_perfectlyNormal_t2 hnt6))

/-- **TBE-OP-4534** (`ChFrontier14CardLeCAndNotConvSeqAndNotHpar`)
is **independent of ZFC**. -/
theorem indep_ChFrontier14CardLeCAndNotConvSeqAndNotHpar :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier14CardLeCAndNotConvSeqAndNotHpar) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier14CardLeCAndNotConvSeqAndNotHpar) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_hereditarilyParacompact hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnhp⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_hereditarilyParacompact_t2 hnhp))

/-- **TBE-OP-4535** (`ChFrontier15CardLeCAndNotConvSeqAndNotScattered`)
is **independent of ZFC**. -/
theorem indep_ChFrontier15CardLeCAndNotConvSeqAndNotScattered :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier15CardLeCAndNotConvSeqAndNotScattered) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier15CardLeCAndNotConvSeqAndNotScattered) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_scattered hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnsc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_scattered_t2 hnsc))

/-- **TBE-OP-4536** (`ChFrontier16CardLeCAndNotConvSeqAndNotEd`)
is **independent of ZFC**. -/
theorem indep_ChFrontier16CardLeCAndNotConvSeqAndNotEd :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier16CardLeCAndNotConvSeqAndNotEd) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier16CardLeCAndNotConvSeqAndNotEd) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_extremallyDisconnected hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hned⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_extremallyDisconnected_t2 hned))

/-- **TBE-OP-4537** (`ChFrontier17CardLeCAndNotConvSeqAndNotFSpace`)
is **independent of ZFC**. -/
theorem indep_ChFrontier17CardLeCAndNotConvSeqAndNotFSpace :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier17CardLeCAndNotConvSeqAndNotFSpace) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier17CardLeCAndNotConvSeqAndNotFSpace) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_fSpace hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnf⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_fSpace_t2 hnf))

/-- **TBE-OP-4538** (`ChFrontier18CardLeCAndNotConvSeqAndNotLo`)
is **independent of ZFC**. -/
theorem indep_ChFrontier18CardLeCAndNotConvSeqAndNotLo :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier18CardLeCAndNotConvSeqAndNotLo) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier18CardLeCAndNotConvSeqAndNotLo) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_linearlyOrderable hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnlo⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_linearlyOrderable_t2 hnlo))

/-- **TBE-OP-4539** (`ChFrontier19CardLeCAndNotConvSeqAndNotDyadic`)
is **independent of ZFC**. -/
theorem indep_ChFrontier19CardLeCAndNotConvSeqAndNotDyadic :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier19CardLeCAndNotConvSeqAndNotDyadic) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier19CardLeCAndNotConvSeqAndNotDyadic) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_dyadic hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hndy⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_dyadic_t2 hndy))

/-- **TBE-OP-4540** (`ChFrontier20CardLeCAndNotConvSeqAndNotEberlein`)
is **independent of ZFC**. -/
theorem indep_ChFrontier20CardLeCAndNotConvSeqAndNotEberlein :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier20CardLeCAndNotConvSeqAndNotEberlein) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier20CardLeCAndNotConvSeqAndNotEberlein) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_eberlein hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hneb⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_eberlein_t2 hneb))

/-- **TBE-OP-4541** (`ChFrontier21CardLeCAndNotConvSeqAndNotCorson`)
is **independent of ZFC**. -/
theorem indep_ChFrontier21CardLeCAndNotConvSeqAndNotCorson :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier21CardLeCAndNotConvSeqAndNotCorson) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier21CardLeCAndNotConvSeqAndNotCorson) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_corson hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hncor⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_corson_t2 hncor))

/-- **TBE-OP-4811** (`ChFrontier22CardLeCAndNotConvSeqAndNotHsep`)
is **independent of ZFC**. -/
theorem indep_ChFrontier22CardLeCAndNotConvSeqAndNotHsep :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier22CardLeCAndNotConvSeqAndNotHsep) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier22CardLeCAndNotConvSeqAndNotHsep) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_hereditarilySeparable hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnhsep⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_hereditarilySeparable_t2 hnhsep))

/-- **TBE-OP-4812** (`ChFrontier23CardLeCAndNotConvSeqAndNotZd`)
is **independent of ZFC**. -/
theorem indep_ChFrontier23CardLeCAndNotConvSeqAndNotZd :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier23CardLeCAndNotConvSeqAndNotZd) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier23CardLeCAndNotConvSeqAndNotZd) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2,
      fedorchuk77Conn_not_zeroDimensional hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnc, hnzd⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_zeroDimensional_t2 hnzd))

/-- **TBE-OP-4814** (`ChFrontier25CardLeCAndNotSeparableAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier25CardLeCAndNotSeparableAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier25CardLeCAndNotSeparableAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier25CardLeCAndNotSeparableAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      fedorchuk77Conn_not_separable hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnsep, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_separable_t2 hnsep))

/-- **TBE-OP-4817** (`ChFrontier28CardLeCAndNotConvSeqAndNotT5`) is **independent of ZFC**:
witnessed by `Fedorchuk77Conn.Space × Fedorchuk77Conn.Space` under `𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠` via
Katětov's theorem, and refuted under `CH`. -/
theorem indep_ChFrontier28CardLeCAndNotConvSeqAndNotT5 :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier28CardLeCAndNotConvSeqAndNotT5) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier28CardLeCAndNotConvSeqAndNotT5) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ?_, fun hCH ↦ ?_⟩
  · let F := Fedorchuk77Conn.Space hs h2
    have : Nontrivial F := Fedorchuk77Conn.nontrivial hs h2
    have : PreconnectedSpace F := Fedorchuk77Conn.preconnectedSpace hs h2
    have hinf : ¬ Finite F := not_finite_of_preconnected_nontrivial
    have hcardF : CardinalityAtMostContinuum F := Fedorchuk77Conn.cardinalityAtMostContinuum hs h2
    have hcardSq : CardinalityAtMostContinuum (F × F) := by
      change #(F × F) ≤ 𝔠
      simp only [Cardinal.mk_prod, Cardinal.lift_id]
      exact (mul_le_mul' hcardF hcardF).trans
        (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le))
    have hncSq : ¬ HasNontrivialConvergentSequence (F × F) := by
      rw [hasNontrivialConvergentSequence_prod_iff]
      rintro (h | h) <;> exact Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2 h
    have hnt5Sq : ¬ CompletelyNormalSpace (F × F) := fun _ ↦
      fedorchuk77Conn_not_perfectlyNormal hs h2
        (product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf)
    exact ⟨F × F, inferInstance, inferInstance, inferInstance, hcardSq, hncSq, hnt5Sq⟩
  · rintro ⟨X, _, _, _, hcard, hnc, hnt5⟩
    exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
      (infinite_of_not_completelyNormal_t2 hnt5))

/-- **TBE-OP-4819** (`ChFrontier30CardLeCAndNotCountTightAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier30CardLeCAndNotCountTightAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier30CardLeCAndNotCountTightAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier30CardLeCAndNotCountTightAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_countablyTightSpace hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnct, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard
    (infinite_of_not_countablyTight_t2 hnct))

/-- **TBE-OP-4835** (`ChFrontier34CardLeCAndNotCccAndNotConvSeq`)
is **independent of ZFC**. -/
theorem indep_ChFrontier34CardLeCAndNotCccAndNotConvSeq :
    ((CardinalCharacteristics.splittingNumber = aleph 1 ∧
      (2 : Cardinal.{0}) ^ (aleph 1 : Cardinal.{0}) = 𝔠) →
      ChFrontier34CardLeCAndNotCccAndNotConvSeq) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier34CardLeCAndNotCccAndNotConvSeq) := by
  refine ⟨fun ⟨hs, h2⟩ ↦ ⟨Fedorchuk77Conn.Space hs h2, inferInstance, inferInstance, inferInstance,
      Fedorchuk77Conn.cardinalityAtMostContinuum hs h2,
      Fedorchuk77Conn.not_ccc hs h2,
      Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs h2⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, hcard, hnccc, hnc⟩
  exact hnc (ch_compact_t2_cardLeC_infinite_hasConvSeq hCH hcard (infinite_of_not_ccc_t2 hnccc))

/-! ## Part 3: 12 ZFC-independence proofs (`MA(ℵ₁)` vs `𝔟 = ℵ₁` / `◇` / `CH`) -/

/-- **TBE-OP-3768** (`ChZfcBoundary07NotT6AndHsep`) is **independent of ZFC**:
witnessed by `TodorcevicStrongSProdSeq.Space` under `𝔟 = ℵ₁` (Gödel's `L`) and refuted under
`MA(ℵ₁)` (Solovay–Tennenbaum Model 4). -/
theorem indep_ChZfcBoundary07NotT6AndHsep :
    (CardinalCharacteristics.boundingNumber = aleph 1 → ChZfcBoundary07NotT6AndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary07NotT6AndHsep) := by
  refine ⟨fun hb ↦ ?_, fun hMA ↦ ?_⟩
  · have : CompactSpace TodorcevicStrongSProdSeq.Space := TodorcevicStrongSProdSeq.compactSpace
    have : T2Space TodorcevicStrongSProdSeq.Space := TodorcevicStrongSProdSeq.t2Space hb
    exact ⟨TodorcevicStrongSProdSeq.Space, inferInstance, TodorcevicStrongSProdSeq.compactSpace,
      TodorcevicStrongSProdSeq.t2Space hb,
      not_perfectlyNormal_of_compact_t2_not_firstCountable
        (TodorcevicStrongSProdSeq.not_firstCountableTopology hb),
      TodorcevicStrongSProdSeq.hereditarilySeparableSpace hb⟩
  · rintro ⟨X, _, _, _, hnt6, _⟩
    exact hnt6 (maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA)

/-- **TBE-OP-3769** (`ChZfcBoundary08NotHparAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary08NotHparAndHsep :
    (CardinalCharacteristics.boundingNumber = aleph 1 → ChZfcBoundary08NotHparAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary08NotHparAndHsep) := by
  refine ⟨fun hb ↦ ?_, fun hMA ↦ ?_⟩
  · have : CompactSpace TodorcevicStrongSProdSeq.Space := TodorcevicStrongSProdSeq.compactSpace
    have : T2Space TodorcevicStrongSProdSeq.Space := TodorcevicStrongSProdSeq.t2Space hb
    exact ⟨TodorcevicStrongSProdSeq.Space, inferInstance, TodorcevicStrongSProdSeq.compactSpace,
      TodorcevicStrongSProdSeq.t2Space hb,
      fun _ ↦ TodorcevicStrongSProdSeq.not_completelyNormalSpace hb
        hereditarilyParacompact_t2_completelyNormal,
      TodorcevicStrongSProdSeq.hereditarilySeparableSpace hb⟩
  · rintro ⟨X, _, _, _, hnhp, _⟩
    have : PerfectlyNormalSpace X :=
      maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
    have : HereditarilyLindelofSpace X :=
      hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    exact hnhp hereditarilyLindelof_regular_hereditarilyParacompact

/-- **TBE-OP-3770** (`ChZfcBoundary09NotC1AndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary09NotC1AndHsep :
    (CardinalCharacteristics.boundingNumber = aleph 1 → ChZfcBoundary09NotC1AndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary09NotC1AndHsep) := by
  refine ⟨fun hb ↦ ⟨TodorcevicStrongSProdSeq.Space, inferInstance,
      TodorcevicStrongSProdSeq.compactSpace, TodorcevicStrongSProdSeq.t2Space hb,
      TodorcevicStrongSProdSeq.not_firstCountableTopology hb,
      TodorcevicStrongSProdSeq.hereditarilySeparableSpace hb⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnc1, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  exact hnc1 firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- **TBE-OP-3771** (`ChZfcBoundary10NotFuAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary10NotFuAndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChZfcBoundary10NotFuAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary10NotFuAndHsep) := by
  refine ⟨fun hD ↦ ⟨ConnectedFedorchuk.Space hD, inferInstance,
      ConnectedFedorchuk.compactSpace, ConnectedFedorchuk.t2Space,
      ConnectedFedorchuk.not_frechetUrysohnSpace,
      ConnectedFedorchuk.hereditarilySeparableSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnfu, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact hnfu inferInstance

/-- **TBE-OP-3772** (`ChZfcBoundary11NotRadialAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary11NotRadialAndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChZfcBoundary11NotRadialAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary11NotRadialAndHsep) := by
  refine ⟨fun hD ↦ ⟨ConnectedFedorchuk.Space hD, inferInstance,
      ConnectedFedorchuk.compactSpace, ConnectedFedorchuk.t2Space,
      ConnectedFedorchuk.not_radialSpace,
      ConnectedFedorchuk.hereditarilySeparableSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnrad, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact hnrad frechetUrysohn_radial

/-- **TBE-OP-4750** (`ChZfcBoundary12NotSequentialAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary12NotSequentialAndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChZfcBoundary12NotSequentialAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary12NotSequentialAndHsep) := by
  refine ⟨fun hD ↦ ?_, fun hMA ↦ ?_⟩
  · refine ⟨ConnectedFedorchuk.Space hD, inferInstance,
      ConnectedFedorchuk.compactSpace, ConnectedFedorchuk.t2Space,
      fun _ ↦ ?_, ConnectedFedorchuk.hereditarilySeparableSpace⟩
    have : CompactSpace (ConnectedFedorchuk.Space hD) := ConnectedFedorchuk.compactSpace
    have : T2Space (ConnectedFedorchuk.Space hD) := ConnectedFedorchuk.t2Space
    have : CompletelyNormalSpace (ConnectedFedorchuk.Space hD) :=
      ConnectedFedorchuk.completelyNormalSpace
    exact ConnectedFedorchuk.not_frechetUrysohnSpace
      compact_t2_completelyNormal_sequential_frechetUrysohn
  · rintro ⟨X, _, _, _, hnseq, _⟩
    have : PerfectlyNormalSpace X :=
      maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
    have : CountablyCompactSpace X := inferInstance
    have : FirstCountableTopology X :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    exact hnseq inferInstance

/-- **TBE-OP-4751** (`ChZfcBoundary13NotT5AndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary13NotT5AndHsep :
    (CardinalCharacteristics.boundingNumber = aleph 1 → ChZfcBoundary13NotT5AndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary13NotT5AndHsep) := by
  refine ⟨fun hb ↦ ⟨TodorcevicStrongSProdSeq.Space, inferInstance,
      TodorcevicStrongSProdSeq.compactSpace, TodorcevicStrongSProdSeq.t2Space hb,
      TodorcevicStrongSProdSeq.not_completelyNormalSpace hb,
      TodorcevicStrongSProdSeq.hereditarilySeparableSpace hb⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnt5, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  exact hnt5 inferInstance

/-- **TBE-OP-4752** (`ChZfcBoundary14NotSeqCompactAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary14NotSeqCompactAndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChZfcBoundary14NotSeqCompactAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary14NotSeqCompactAndHsep) := by
  refine ⟨fun hD ↦ ?_, fun hMA ↦ ?_⟩
  · refine ⟨ConnectedFedorchuk.Space hD, inferInstance,
      ConnectedFedorchuk.compactSpace, ConnectedFedorchuk.t2Space,
      fun _ ↦ ?_, ConnectedFedorchuk.hereditarilySeparableSpace⟩
    have : CompactSpace (ConnectedFedorchuk.Space hD) := ConnectedFedorchuk.compactSpace
    have : T2Space (ConnectedFedorchuk.Space hD) := ConnectedFedorchuk.t2Space
    exact ConnectedFedorchuk.not_hasNontrivialConvergentSequence
      (seqCompact_infinite_hasNontrivialConvergentSequence ConnectedFedorchuk.not_finite)
  · rintro ⟨X, _, _, _, hnsc, _⟩
    have : PerfectlyNormalSpace X :=
      maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
    have : CountablyCompactSpace X := inferInstance
    have : FirstCountableTopology X :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    exact hnsc inferInstance

/-- **TBE-OP-4753** (`ChZfcBoundary15NotCardLeCAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary15NotCardLeCAndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChZfcBoundary15NotCardLeCAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary15NotCardLeCAndHsep) := by
  refine ⟨fun hD ↦ ⟨ConnectedFedorchuk.Space hD, inferInstance,
      ConnectedFedorchuk.compactSpace, ConnectedFedorchuk.t2Space,
      ConnectedFedorchuk.not_cardinalityAtMostContinuum,
      ConnectedFedorchuk.hereditarilySeparableSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hncard, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : SeparableSpace X := hereditarilySeparable_separable
  have : RegularSpace X := inferInstance
  have : WeightAtMostContinuum X := separable_regular_weightAtMostContinuum
  exact hncard t2_sequential_weightAtMostContinuum_cardAtMostContinuum

/-- **TBE-OP-4848** (`ChFrontier47NotConvSeqAndNotT5AndHsep`)
is **independent of ZFC**. -/
theorem indep_ChFrontier47NotConvSeqAndNotT5AndHsep :
    (TopologyByExample.OrdinalCombinatorics.Diamond → ChFrontier47NotConvSeqAndNotT5AndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier47NotConvSeqAndNotT5AndHsep) := by
  refine ⟨fun hD ↦ ⟨IvanovConnSquare.Space hD, inferInstance,
      IvanovConnSquare.compactSpace, IvanovConnSquare.t2Space,
      IvanovConnSquare.not_hasNontrivialConvergentSequence,
      IvanovConnSquare.not_completelyNormalSpace,
      IvanovConnSquare.hereditarilySeparableSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, _, hnt5, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  exact hnt5 inferInstance

/-- **TBE-OP-4849** (`ChFrontier48NotFuAndSequentialAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChFrontier48NotFuAndSequentialAndHsep :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier48NotFuAndSequentialAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier48NotFuAndSequentialAndHsep) := by
  refine ⟨fun hCH ↦ ⟨ChSequentialScatteredS.Space hCH, inferInstance,
      ChSequentialScatteredS.compactSpace hCH, ChSequentialScatteredS.t2Space hCH,
      ChSequentialScatteredS.not_frechetUrysohnSpace hCH,
      ChSequentialScatteredS.sequentialSpace hCH,
      ChSequentialScatteredS.hereditarilySeparableSpace hCH⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnfu, _, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact hnfu inferInstance

/-- **TBE-OP-4850** (`ChFrontier49SequentialAndNotRadialAndHsep`)
is **independent of ZFC**. -/
theorem indep_ChFrontier49SequentialAndNotRadialAndHsep :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier49SequentialAndNotRadialAndHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier49SequentialAndNotRadialAndHsep) := by
  refine ⟨fun hCH ↦ ⟨ChSequentialScatteredS.Space hCH, inferInstance,
      ChSequentialScatteredS.compactSpace hCH, ChSequentialScatteredS.t2Space hCH,
      ChSequentialScatteredS.sequentialSpace hCH,
      ChSequentialScatteredS.not_radialSpace hCH,
      ChSequentialScatteredS.hereditarilySeparableSpace hCH⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, _, hnrad, _⟩
  have : PerfectlyNormalSpace X :=
    maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal hMA
  have : CountablyCompactSpace X := inferInstance
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact hnrad frechetUrysohn_radial

/-! ## Part 4: 3 ZFC-independence proofs (`MA(ℵ₁)` vs `ST`, perfectly normal non-separable) -/

/-- **TBE-OP-4754** (`ChZfcBoundary16T6AndNotHsep`) is **independent of ZFC**:
witnessed by `CompactSuslinInterval` under `ExistsBinarySouslinTree` (Gödel's `L`) and refuted
under `MA(ℵ₁)` (Solovay–Tennenbaum Model 4). -/
theorem indep_ChZfcBoundary16T6AndNotHsep :
    (SuslinLine.ExistsBinarySouslinTree → ChZfcBoundary16T6AndNotHsep) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary16T6AndNotHsep) := by
  refine ⟨fun hST ↦ ⟨SuslinProductCone.Interval hST, inferInstance, inferInstance, inferInstance,
      inferInstance, fun _ ↦ 
        SuslinProductCone.interval_not_separable hST hereditarilySeparable_separable⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, _, hnhsep⟩
  exact hnhsep (maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable hMA)

/-- **TBE-OP-4755** (`ChZfcBoundary17NotSeparableAndT6`)
is **independent of ZFC**. -/
theorem indep_ChZfcBoundary17NotSeparableAndT6 :
    (SuslinLine.ExistsBinarySouslinTree → ChZfcBoundary17NotSeparableAndT6) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChZfcBoundary17NotSeparableAndT6) := by
  refine ⟨fun hST ↦ ⟨SuslinProductCone.Interval hST, inferInstance, inferInstance, inferInstance,
      SuslinProductCone.interval_not_separable hST, inferInstance⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hnsep, _⟩
  have : HereditarilySeparableSpace X :=
    maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable hMA
  exact hnsep hereditarilySeparable_separable

/-- **TBE-OP-4632** (`PolytopeChNonseparablePerfectlyNormalCompact`)
is **independent of ZFC**. -/
theorem indep_PolytopeChNonseparablePerfectlyNormalCompact :
    (SuslinLine.ExistsBinarySouslinTree → PolytopeChNonseparablePerfectlyNormalCompact) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ PolytopeChNonseparablePerfectlyNormalCompact) := by
  refine ⟨fun hST ↦ ⟨SuslinProductCone.Interval hST, inferInstance, inferInstance, inferInstance,
      inferInstance, SuslinProductCone.interval_not_separable hST⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, _, hnsep⟩
  have : HereditarilySeparableSpace X :=
    maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable hMA
  exact hnsep hereditarilySeparable_separable

/-! ## Part 5: 4 ZFC-independence proofs (`MA(ℵ₁)` vs `CH`, ccc Corson compacta) -/

/-- **TBE-OP-4838** (`ChFrontier37CccAndNotT6AndCorson`) is **independent of ZFC**:
witnessed by `KunenChCorsonCube.Space` under `CH` (Gödel's `L`) and refuted under `MA(ℵ₁)`
(Solovay–Tennenbaum Model 4). -/
theorem indep_ChFrontier37CccAndNotT6AndCorson :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier37CccAndNotT6AndCorson) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier37CccAndNotT6AndCorson) := by
  refine ⟨fun hCH ↦ ⟨KunenChCorsonCube.Space hCH, inferInstance,
      KunenChCorsonCube.compactSpace, KunenChCorsonCube.t2Space,
      KunenChCorsonCube.ccc,
      fun _ ↦ KunenChCorsonCube.not_completelyNormalSpace inferInstance,
      KunenChCorsonCube.corsonCompactSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hccc, hnt6, _⟩
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable hMA hccc
  exact hnt6 inferInstance

/-- **TBE-OP-4839** (`ChFrontier38CccAndNotHparAndCorson`)
is **independent of ZFC**. -/
theorem indep_ChFrontier38CccAndNotHparAndCorson :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier38CccAndNotHparAndCorson) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier38CccAndNotHparAndCorson) := by
  refine ⟨fun hCH ↦ ?_, fun hMA ↦ ?_⟩
  · have : T2Space (KunenChCorsonCube.Space hCH) := KunenChCorsonCube.t2Space
    exact ⟨KunenChCorsonCube.Space hCH, inferInstance,
      KunenChCorsonCube.compactSpace, KunenChCorsonCube.t2Space,
      KunenChCorsonCube.ccc,
      fun _ ↦ KunenChCorsonCube.not_completelyNormalSpace
        hereditarilyParacompact_t2_completelyNormal,
      KunenChCorsonCube.corsonCompactSpace⟩
  · rintro ⟨X, _, _, _, hccc, hnhp, _⟩
    have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable hMA hccc
    exact hnhp metrizable_hereditarilyParacompact

/-- **TBE-OP-4846** (`ChFrontier45CccAndNotC1AndCorson`)
is **independent of ZFC**. -/
theorem indep_ChFrontier45CccAndNotC1AndCorson :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier45CccAndNotC1AndCorson) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier45CccAndNotC1AndCorson) := by
  refine ⟨fun hCH ↦ ⟨KunenChCorsonDiagQuotProdSeq.Space hCH, inferInstance,
      KunenChCorsonDiagQuotProdSeq.compactSpace, KunenChCorsonDiagQuotProdSeq.t2Space,
      KunenChCorsonDiagQuotProdSeq.ccc,
      KunenChCorsonDiagQuotProdSeq.not_firstCountableTopology,
      KunenChCorsonDiagQuotProdSeq.corsonCompactSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hccc, hnc1, _⟩
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable hMA hccc
  exact hnc1 inferInstance

/-- **TBE-OP-4847** (`ChFrontier46CccAndNotT5AndCorson`)
is **independent of ZFC**. -/
theorem indep_ChFrontier46CccAndNotT5AndCorson :
    (Cardinal.continuum.{0} = aleph 1 → ChFrontier46CccAndNotT5AndCorson) ∧
    (MartinsAxiomKappa (aleph 1) → ¬ ChFrontier46CccAndNotT5AndCorson) := by
  refine ⟨fun hCH ↦ ⟨KunenChCorsonCube.Space hCH, inferInstance,
      KunenChCorsonCube.compactSpace, KunenChCorsonCube.t2Space,
      KunenChCorsonCube.ccc,
      KunenChCorsonCube.not_completelyNormalSpace,
      KunenChCorsonCube.corsonCompactSpace⟩,
    fun hMA ↦ ?_⟩
  rintro ⟨X, _, _, _, hccc, hnt5, _⟩
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable hMA hccc
  exact hnt5 inferInstance

/-! ## Part 6: ZFC-independence of separable `T5*` non-tight compacta (`CH` vs `MA(ℵ₁) + NSV`) -/

/-- **TBE-OP-4816** (`ChFrontier27SeparableAndNotCountTightAndT5`) is **independent of ZFC**:
witnessed by `NsvGammaNCompact.Space` under `MA(ℵ₁) ∧ ExistsNSVTower` (NSV Model 6) and refuted
under `CH` (Gödel's `L`, Model 1). -/
theorem indep_ChFrontier27SeparableAndNotCountTightAndT5 :
    ((MartinsAxiomKappa (aleph 1) ∧ TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) →
      ChFrontier27SeparableAndNotCountTightAndT5) ∧
    (Cardinal.continuum.{0} = aleph 1 → ¬ ChFrontier27SeparableAndNotCountTightAndT5) := by
  refine ⟨fun ⟨hMA, hNSV⟩ ↦ ⟨NsvGammaNCompact.Space hMA hNSV, inferInstance,
      NsvGammaNCompact.compactSpace hMA hNSV, NsvGammaNCompact.t2Space hMA hNSV,
      NsvGammaNCompact.separableSpace hMA hNSV,
      NsvGammaNCompact.not_countablyTightSpace hMA hNSV,
      NsvGammaNCompact.completelyNormalSpace hMA hNSV⟩,
    fun hCH ↦ ?_⟩
  rintro ⟨X, _, _, _, _, hnct, _⟩
  exact hnct (ch_compact_t2_separable_completelyNormal_countablyTight hCH)

end TopologyByExample.OpenProblems.Solutions
