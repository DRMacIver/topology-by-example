/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.NiemytzkiQSet
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Theorems.CountablyParacompactSeparation

/-!
# One side of four catalogue statements from known results

Each theorem below proves one direction of a catalogue statement under a hypothesis certified
consistent with ZFC, by applying a known result:

* TBE-OP-1257, under `CH`: a closed discrete subset of a separable countably paracompact space
  has cardinality less than `𝔠` (Fleissner), so it is countable;
* TBE-OP-3444, under `MA(σ-centred) + ¬CH`: the Gruenhage–Nyikos space `D(Q)` over a symmetric
  set `Q` of size `ℵ₁` is a nonmetrizable compactum with completely normal square;
* TBE-OP-1726, under `CH`: a Tychonoff space of weight less than `𝔠 = ℵ₁` is second countable,
  hence a dense subspace of a metrizable compactum;
* TBE-OP-3412, from a Souslin tree: a compact interval of a Souslin line is a compact, hence
  Lindelöf paracompact `p`-space, which is ccc and first countable but not separable;
* the conclusion of the follow-up TBE-OP-11160 (TBE-OP-1257 with collectionwise normality as
  the conclusion), refuted under `MA(σ-centred) + ¬CH`: in a separable collectionwise normal `T₁`
  space every closed discrete set is countable, so the Niemytzki plane over a `Q`-set of size
  `ℵ₁` is not collectionwise normal. TBE-OP-11160 itself asks whether `2^{ℵ₀} < 2^{ℵ₁}` implies
  the conclusion, which this does not answer (the model has `2^{ℵ₀} = 2^{ℵ₁}`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves

open TopologyByExample.SetTheory TopologyByExample.SuslinLine

/-! ### TBE-OP-1257 under `CH` -/

/-- TBE-OP-1257: under `CH`, every closed discrete subset of a separable countably paracompact
space is countable. -/
theorem op1257 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    EncyclopediaAndHandbook.JonesInequalityCountablyParacompactSeparableNoUncountableClosedDiscrete
    := by
  intro X _ _ _ _ _ D hDc hDd
  have := hDd.to_subtype
  have h := hDc.mk_lt_continuum_of_countablyParacompactSpace
  rw [hCH] at h
  exact Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 h)

/-! ### TBE-OP-3444 under `MA(σ-centred) + ¬CH` -/

/-- TBE-OP-3444: under `MA(σ-centred) + ¬CH` there is a nonmetrizable compact Hausdorff space
whose square is completely normal. -/
theorem op3444 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    CompactaAndHomogeneity.GruenhageLuzinImpliesHereditarilyNormalSquareNonmetrizable := by
  open GruenhageNyikos in
  have hQ := gapQ_sub
  have : CompactSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.compactSpace hQ
  have : SeparableSpace (PartialDoubleArrow gapQ) := PartialDoubleArrow.separableSpace hQ
  refine ⟨PartialDoubleArrow gapQ, inferInstance, inferInstance, inferInstance, fun hm ↦ ?_,
    completelyNormalSpace_sq h.2.1 h.2.2.1 hQ gapQ_symm gapQ_card.le⟩
  have : SecondCountableTopology (PartialDoubleArrow gapQ) := by
    let := metrizableSpaceMetric (PartialDoubleArrow gapQ)
    infer_instance
  exact (not_hereditarilyParacompact_and_not_hereditarilySeparable_sq hQ gapQ_symm
    gapQ_uncountable).2 CompactHausdorff.secondCountable_hereditarilySeparable

/-! ### TBE-OP-1726 under `CH` -/

/-- A space whose weight is countable is second countable. -/
theorem secondCountableTopology_of_topWeight_le {X : Type} [TopologicalSpace X]
    (h : topWeight X ≤ ℵ₀) : SecondCountableTopology X := by
  have hne : {κ : Cardinal | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, hBk⟩ := csInf_mem hne
  have hc : B.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, hBk]
    exact h
  exact hB.secondCountableTopology hc

/-- TBE-OP-1726: under `CH`, every first-countable Tychonoff space of weight less than `𝔠`
embeds densely in a first-countable countably compact Tychonoff space. -/
theorem op1726 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SpmAndArxivSurveys.BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact := by
  intro X _ _ _ hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  obtain ⟨F, hF⟩ := HilbertCube.exists_isEmbedding X
  let Y := closure (range F)
  have : CompactSpace Y := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let := metrizableSpaceMetric (ℕ → unitInterval)
  refine ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x ↦ ⟨F x, subset_closure (mem_range_self x)⟩, ?_, ?_⟩
  · exact hF.codRestrict _ _
  · rw [DenseRange, Subtype.dense_iff]
    rw [← range_comp]
    exact subset_rfl

/-! ### TBE-OP-3412 from a Souslin tree -/

/-- A space satisfying the countable chain condition has countable cellularity. -/
theorem topCellularity_le_aleph0 {X : Type} [TopologicalSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hd, rfl⟩
  exact Cardinal.le_aleph0_iff_set_countable.2 (h 𝒰 h𝒰 hd)

/-- A compact Hausdorff space is a paracompact `p`-space: the map to a point is perfect. -/
theorem isParacompactPSpace_of_compactSpace {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty X] : PearlTopologyProceedings2.IsParacompactPSpace X :=
  ⟨inferInstance, Unit, inferInstance, fun _ ↦ (), inferInstance, continuous_const,
    fun _ _ ↦ (Set.toFinite _).isClosed, fun _ ↦ ⟨Classical.arbitrary X, rfl⟩,
    fun _ ↦ isClosed_univ.isCompact.of_isClosed_subset (by
      convert isClosed_univ (X := X)
      ext; simp) (subset_univ _)⟩

/-- TBE-OP-3412: if there is a Souslin tree, some Lindelöf ccc paracompact `p`-space of countable
tightness is not separable. -/
theorem not_op3412 (h : ExistsBinarySouslinTree) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS32MaNotChLindelofCccPSpaceCountablyTightSeparable := by
  intro hQ
  let X := SuslinProductCone.Interval h
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact SuslinProductCone.interval_not_separable h
    (hQ X inferInstance isParacompactPSpace_of_compactSpace
      (topCellularity_le_aleph0 countableChainCondition_of_hereditarilyLindelofSpace)
      inferInstance)

/-! ### TBE-OP-11160 under `MA(σ-centred) + ¬CH` -/

/-- The singletons of a closed discrete subset of a space form a discrete family. -/
theorem isDiscreteFamily_singleton {X : Type} [TopologicalSpace X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D) :
    IsDiscreteFamily (fun d : D ↦ ({(d : X)} : Set X)) := by
  have := hDd.to_subtype
  intro x
  by_cases hx : x ∈ D
  · obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 (isOpen_discrete {(⟨x, hx⟩ : D)})
    refine ⟨U, hU, ?_, ?_⟩
    · have : (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' U := hUx ▸ rfl
      exact this
    · have key : ∀ i : D, (U ∩ {(i : X)}).Nonempty → i = ⟨x, hx⟩ := by
        rintro i ⟨y, hyU, rfl⟩
        have : i ∈ Subtype.val ⁻¹' U := hyU
        rw [hUx] at this
        exact this
      exact fun i j hi hj ↦ (key i hi).trans (key j hj).symm
  · refine ⟨Dᶜ, hDc.isOpen_compl, hx, ?_⟩
    rintro i j ⟨y, hy, rfl⟩
    exact absurd i.property hy

/-- In a separable collectionwise normal `T₁` space every closed discrete set is countable. -/
theorem countable_of_isCollectionwiseNormal {X : Type} [TopologicalSpace X] [T1Space X]
    [SeparableSpace X] (hX : IsCollectionwiseNormal X) {D : Set X} (hDc : IsClosed D)
    (hDd : IsDiscrete D) : D.Countable := by
  obtain ⟨U, hU, hdisj⟩ := hX D (fun d ↦ {(d : X)}) (fun _ ↦ isClosed_singleton)
    (isDiscreteFamily_singleton hDc hDd)
  have := NiemytzkiQSet.countable_of_separated U
    (fun d ↦ ⟨(hU d).1, (hU d).2 (mem_singleton _)⟩) hdisj
  exact Cardinal.le_aleph0_iff_set_countable.1 this

/-- The conclusion of TBE-OP-11160 fails in a model of `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`: some
regular separable countably paracompact space is not collectionwise normal. -/
theorem not_op11160 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ EncyclopediaAndHandbook.TallCountablyParacompactSeparableCollectionwiseNormal := by
  intro hQ
  refine NiemytzkiQSet.not_op1257 h fun X _ hr ht hs hcp D hDc hDd ↦ ?_
  have := hs
  exact countable_of_isCollectionwiseNormal (hQ X hr ht hs hcp) hDc hDd

end TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves
