/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
public import TopologyByExample.Operators.PointBlowUp
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Operators.WedgeBlowUpCovering
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# Shared wedge, blow-up, sum, tail, and zero-dimensionality helpers for Sweep30 E2

This module collects small transfer lemmas and convenience tactics used across the Sweep30 E2 open
row frontier solutions:

* Compactness transfers for `WedgeAt`, `ClosedPointWedge`, and `PointBlowUp`.
* Separability, first countability, weak local compactness, sequential compactness, and failure of
  σ-compactness for `RightOrderOmegaOneTail`.
* Disproof lemmas showing that a locally connected, zero-dimensional space that is either separable
  or Lindelöf must be second countable (every connected component is open and indiscrete, forming a
  basis of pairwise disjoint nonempty open sets).
* `sweep30SumTac` and `sweep30WedgeTac` for closing finite sum, wedge, and point-blow-up witness
  goals. (`sweep30SumTac` duplicates the tactic `sumWitnessTac` from pull request #358 by the same
  contributor.)

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

open TopologyByExample

/-! ### Compactness transfers for `WedgeAt`, `ClosedPointWedge`, and `PointBlowUp` -/

/-- `WedgeAt X Y x₀ y₀` is compact if and only if both `X` and `Y` are compact. -/
theorem wedgeAt_compactSpace_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x₀ : X} {y₀ : Y} :
    CompactSpace (WedgeAt X Y x₀ y₀) ↔ CompactSpace X ∧ CompactSpace Y := by
  constructor
  · intro _
    have hX : CompactSpace X := by
      rw [← isCompact_univ_iff]
      have hsub : range (WedgeAt.retractLeft (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) = univ :=
        eq_univ_of_forall fun x ↦ ⟨WedgeAt.inl x, WedgeAt.retractLeft_inl x⟩
      rw [← hsub, ← image_univ]
      exact isCompact_univ.image WedgeAt.continuous_retractLeft
    have hY : CompactSpace Y := by
      rw [← isCompact_univ_iff]
      have hsub : range (WedgeAt.retractRight (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) = univ :=
        eq_univ_of_forall fun y ↦ ⟨WedgeAt.inr y, WedgeAt.retractRight_inr y⟩
      rw [← hsub, ← image_univ]
      exact isCompact_univ.image WedgeAt.continuous_retractRight
    exact ⟨hX, hY⟩
  · rintro ⟨_, _⟩
    rw [← isCompact_univ_iff, ← WedgeAt.range_inl_union_range_inr (X := X) (Y := Y) (x₀ := x₀)
      (y₀ := y₀)]
    exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

/-- `ClosedPointWedge X Y` is compact if and only if both `X` and `Y` are compact. -/
theorem closedPointWedge_compactSpace_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] :
    CompactSpace (ClosedPointWedge X Y) ↔ CompactSpace X ∧ CompactSpace Y :=
  (Homeomorph.compactSpace_iff (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).trans
    wedgeAt_compactSpace_iff

/-- `PointBlowUp X p` is compact if and only if `X` is compact. -/
theorem pointBlowUp_compactSpace_iff {X : Type*} [TopologicalSpace X] {p : X} :
    CompactSpace (PointBlowUp X p) ↔ CompactSpace X := by
  constructor
  · intro _
    rw [← isCompact_univ_iff,
      ← (PointBlowUp.retract_surjective (X := X) (p := p)).range_eq, ← image_univ]
    exact isCompact_univ.image (PointBlowUp.continuous_retract (X := X) (p := p))
  · intro _
    rw [← isCompact_univ_iff, (PointBlowUp.isInducing_retract (X := X) (p := p)).isCompact_iff,
      image_univ_of_surjective (PointBlowUp.retract_surjective (X := X) (p := p))]
    exact isCompact_univ

/-- Every `ClosedPointWedge` has a closed point. -/
instance closedPointWedge_hasClosedPoint {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    HasClosedPoint (ClosedPointWedge X Y) :=
  ClosedPointWedge.hasClosedPoint

/-- The Sierpiński space `Prop` has a closed point (`False`). -/
instance sierpinski_hasClosedPoint : HasClosedPoint Prop :=
  hasClosedPoint_of_compactSpace_t0Space

/-- `OpenExtension X` always has a closed point. -/
instance openExtension_hasClosedPoint {X : Type*} [TopologicalSpace X] :
    HasClosedPoint (OpenExtension X) :=
  hasClosedPoint_openExtension

/-! ### Additional properties of `RightOrderOmegaOneTail` -/

/-- For nonempty `X`, `RightOrderOmegaOneTail X` is separable iff `X` is separable. -/
theorem rot_separableSpace_iff {X : Type*} [TopologicalSpace X] [Nonempty X] :
    SeparableSpace (RightOrderOmegaOneTail X) ↔ SeparableSpace X := by
  constructor
  · intro h
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    refine ⟨⟨RightOrderOmegaOneTail.inl ⁻¹' D, hDc.preimage RightOrderOmegaOneTail.inl_injective,
      ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨z, hzU, hzD⟩ := hDd.inter_open_nonempty (RightOrderOmegaOneTail.inl '' U)
      (RightOrderOmegaOneTail.isOpenEmbedding_inl.isOpenMap U hUo) (hUne.image _)
    obtain ⟨x, hxU, rfl⟩ := hzU
    exact ⟨x, hxU, hzD⟩
  · intro h
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    refine ⟨⟨RightOrderOmegaOneTail.inl '' D, hDc.image _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUo ⟨z, hzU⟩
    rcases z with x | α
    · obtain ⟨d, hdU, hdD⟩ := hDd.inter_open_nonempty (RightOrderOmegaOneTail.inl ⁻¹' U) hUo.1
        ⟨x, hzU⟩
      exact ⟨RightOrderOmegaOneTail.inl d, hdU, mem_image_of_mem _ hdD⟩
    · obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨d, -, hdD⟩ := hDd.inter_open_nonempty univ isOpen_univ ⟨x, trivial⟩
      exact ⟨RightOrderOmegaOneTail.inl d, hUo.2.2 ⟨α, hzU⟩ d, mem_image_of_mem _ hdD⟩

/-- `RightOrderOmegaOneTail X` is first countable iff `X` is first countable. -/
theorem rot_firstCountableTopology_iff {X : Type*} [TopologicalSpace X] :
    FirstCountableTopology (RightOrderOmegaOneTail X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact RightOrderOmegaOneTail.isOpenEmbedding_inl.isInducing.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    rcases z with x | α
    · change (𝓝 (RightOrderOmegaOneTail.inl x)).IsCountablyGenerated
      rw [← RightOrderOmegaOneTail.isOpenEmbedding_inl.map_nhds_eq x]
      exact inferInstance
    · have hnhds : 𝓝 (RightOrderOmegaOneTail.inr α : RightOrderOmegaOneTail X) =
          𝓟 (RightOrderOmegaOneTail.upTo α) := by
        refine le_antisymm ?_ ?_
        · exact le_principal_iff.2 ((RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds
            (le_rfl : α ≤ α))
        · intro S hS
          obtain ⟨U, hUS, hUo, hαU⟩ := mem_nhds_iff.1 hS
          refine mem_principal.2 (Subset.trans ?_ hUS)
          intro w hw
          rcases w with x | β
          · exact hUo.2.2 ⟨α, hαU⟩ x
          · exact hUo.2.1 α β hw hαU
      change (𝓝 (RightOrderOmegaOneTail.inr α : RightOrderOmegaOneTail X)).IsCountablyGenerated
      rw [hnhds]
      exact Filter.isCountablyGenerated_principal _

/-- Every basic open set `RightOrderOmegaOneTail.upTo α` is compact. -/
theorem rot_isCompact_upTo {X : Type*} [TopologicalSpace X] (α : OmegaOne) :
    IsCompact (RightOrderOmegaOneTail.upTo (X := X) α) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  have hαmem : RightOrderOmegaOneTail.inr α ∈ RightOrderOmegaOneTail.upTo (X := X) α :=
    (le_rfl : α ≤ α)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov hαmem)
  refine ⟨{i}, fun z hz ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  rcases z with x | β
  · exact (hUo i).2.2 ⟨α, hi⟩ x
  · exact (hUo i).2.1 α β hz hi

/-- `RightOrderOmegaOneTail X` is always weakly locally compact. -/
theorem rot_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | α
  · exact ⟨RightOrderOmegaOneTail.upTo ⊥, rot_isCompact_upTo ⊥,
      (RightOrderOmegaOneTail.isOpen_upTo ⊥).mem_nhds trivial⟩
  · exact ⟨RightOrderOmegaOneTail.upTo α, rot_isCompact_upTo α,
      (RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds (le_rfl : α ≤ α)⟩

/-- `RightOrderOmegaOneTail X` is always sequentially compact (every sequence converges to some
tail point `inr β`). -/
theorem rot_seqCompactSpace {X : Type*} [TopologicalSpace X] :
    SeqCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun f _ ↦ ?_⟩
  let S : Set OmegaOne := { α | ∃ n : ℕ, f n = RightOrderOmegaOneTail.inr α }
  have hSc : S.Countable := by
    have hsub : S ⊆ range (fun n : ℕ ↦ match f n with
        | Sum.inl _ => (⊥ : OmegaOne)
        | Sum.inr α => α) := by
      rintro α ⟨n, hn⟩
      exact ⟨n, by simp [hn, RightOrderOmegaOneTail.inr]⟩
    exact (countable_range _).mono hsub
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hSc
  refine ⟨RightOrderOmegaOneTail.inr β, trivial, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hUo hβU
  refine Filter.Eventually.of_forall fun n ↦ ?_
  change f n ∈ U
  rcases hf : f n with x | α
  · exact hUo.2.2 ⟨β, hβU⟩ x
  · exact hUo.2.1 β α (hβ ⟨n, hf⟩) hβU

/-- `RightOrderOmegaOneTail X` is never σ-compact. -/
theorem rot_not_sigmaCompactSpace {X : Type*} [TopologicalSpace X] :
    ¬SigmaCompactSpace (RightOrderOmegaOneTail X) := fun _ ↦
  RightOrderOmegaOneTail.not_lindelofSpace (X := X) inferInstance

/-! ### Locally connected zero-dimensional spaces -/

/-- In a zero-dimensional space, every connected component of a point in an open set is contained in
that open set (since clopen sets form a basis). -/
theorem connectedComponent_subset_of_isOpen {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {U : Set X} (hU : IsOpen U) {x : X}
    (hx : x ∈ U) : connectedComponent x ⊆ U := by
  obtain ⟨V, hVcl, hxV, hVU⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hU
  exact Subset.trans (hVcl.connectedComponent_subset hxV) hVU

/-- A locally connected, zero-dimensional space with a countable family of connected components is
second countable. -/
private theorem secondCountableTopology_of_countable_components {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] {B : Set (Set X)} (hBc : B.Countable)
    (hBsub : ∀ s ∈ B, ∃ x : X, s = connectedComponent x)
    (hBcov : ∀ x : X, connectedComponent x ∈ B) : SecondCountableTopology X := by
  have hB : TopologicalSpace.IsTopologicalBasis B :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      (fun s hs ↦ by
        obtain ⟨y, rfl⟩ := hBsub s hs
        exact isOpen_connectedComponent)
      (fun x U hxU hUo ↦ ⟨connectedComponent x, hBcov x, mem_connectedComponent,
        connectedComponent_subset_of_isOpen hUo hxU⟩)
  exact ⟨⟨B, hBc, hB.eq_generateFrom⟩⟩

/-- Every locally connected, zero-dimensional, separable space is second countable. -/
theorem secondCountableTopology_of_locallyConnected_zeroDimensional_separable {X : Type*}
    [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  let B : Set (Set X) := connectedComponent '' D
  refine secondCountableTopology_of_countable_components (hDc.image _)
    (by rintro s ⟨d, -, rfl⟩; exact ⟨d, rfl⟩) (fun x ↦ ?_)
  obtain ⟨d, hdC, hdD⟩ := hDd.inter_open_nonempty (connectedComponent x) isOpen_connectedComponent
    ⟨x, mem_connectedComponent⟩
  exact ⟨d, hdD, (connectedComponent_eq hdC).symm⟩

/-- Every locally connected, zero-dimensional, Lindelöf space is second countable. -/
theorem secondCountableTopology_of_locallyConnected_zeroDimensional_lindelof {X : Type*}
    [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X := by
  obtain ⟨s, hsc, hscov⟩ := isLindelof_univ_iff.2 ‹LindelofSpace X› |>.elim_countable_subcover
    (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent)
    (fun x _ ↦ mem_iUnion.2 ⟨x, mem_connectedComponent⟩)
  refine secondCountableTopology_of_countable_components (hsc.image _)
    (by rintro t ⟨y, -, rfl⟩; exact ⟨y, rfl⟩) (fun x ↦ ?_)
  obtain ⟨y, hys, hxy⟩ := mem_iUnion₂.1 (hscov (mem_univ x))
  exact ⟨y, hys, connectedComponent_eq hxy⟩

/-! ### Automation tactics -/

/-- Closes goals for rows realised by a finite sum. Duplicates the tactic `sumWitnessTac` pending
in pull request #358 (same contributor). -/
syntax "sweep30SumTac" : tactic

macro_rules
  | `(tactic| sweep30SumTac) => `(tactic| (
      repeat' apply And.intro
      all_goals first
        | exact not_preconnectedSpace_sum
        | exact not_pathPreconnectedSpace_sum
        | (simp only [t0Space_sum_iff, t1Space_sum_iff, t2Space_sum_iff, t25Space_sum_iff,
            regularSpace_sum_iff, completelyRegularSpace_sum_iff, normalSpace_sum_iff,
            completelyNormalSpace_sum_iff, perfectlyNormalSpace_sum_iff,
            locallyConnectedSpace_sum_iff, locallyPathConnectedSpace_sum_iff,
            totallyDisconnectedSpace_sum_iff, totallySeparatedSpace_sum_iff,
            zeroDimensionalSpace_sum_iff, firstCountableTopology_sum_iff,
            secondCountableTopology_sum_iff, TopologicalSpace.separableSpace_sum_iff,
            lindelofSpace_sum_iff, metrizableSpace_sum_iff, compactSpace_sum_iff,
            sigmaCompactSpace_sum_iff, countablyCompactSpace_sum_iff, seqCompactSpace_sum_iff,
            weaklyLocallyCompactSpace_sum_iff]
           repeat' apply And.intro
           all_goals first | infer_instance | tauto)))

/-- Closes goals for rows realised by iterated `ClosedPointWedge`, `PointBlowUp`, and
`OpenExtension`. -/
syntax "sweep30WedgeTac" : tactic

macro_rules
  | `(tactic| sweep30WedgeTac) => `(tactic| (
      repeat' apply And.intro
      all_goals (
        simp only [
          ClosedPointWedge.t0Space_iff, ClosedPointWedge.t1Space_iff,
          ClosedPointWedge.t2Space_iff, ClosedPointWedge.t25Space_iff,
          ClosedPointWedge.regularSpace_iff, ClosedPointWedge.completelyRegularSpace_iff,
          ClosedPointWedge.normalSpace_iff, ClosedPointWedge.completelyNormalSpace_iff,
          ClosedPointWedge.perfectlyNormalSpace_iff, ClosedPointWedge.preconnectedSpace_iff,
          ClosedPointWedge.pathPreconnectedSpace_iff, ClosedPointWedge.locallyConnectedSpace_iff,
          ClosedPointWedge.locallyPathConnectedSpace_iff,
          ClosedPointWedge.totallyDisconnectedSpace_iff,
          ClosedPointWedge.totallySeparatedSpace_iff, ClosedPointWedge.zeroDimensionalSpace_iff,
          ClosedPointWedge.firstCountableTopology_iff,
          ClosedPointWedge.secondCountableTopology_iff,
          ClosedPointWedge.separableSpace_iff, ClosedPointWedge.lindelofSpace_iff,
          ClosedPointWedge.metrizableSpace_iff, closedPointWedge_compactSpace_iff,
          ClosedPointWedge.sigmaCompactSpace_iff, ClosedPointWedge.countablyCompactSpace_iff,
          ClosedPointWedge.seqCompactSpace_iff, ClosedPointWedge.weaklyLocallyCompactSpace_iff,
          PointBlowUp.regularSpace_iff, PointBlowUp.completelyRegularSpace_iff,
          PointBlowUp.normalSpace_iff, PointBlowUp.completelyNormalSpace_iff,
          PointBlowUp.perfectlyNormalSpace_iff, PointBlowUp.preconnectedSpace_iff,
          PointBlowUp.pathPreconnectedSpace_iff, PointBlowUp.locallyConnectedSpace_iff,
          PointBlowUp.locallyPathConnectedSpace_iff, PointBlowUp.firstCountableTopology_iff,
          PointBlowUp.secondCountableTopology_iff, PointBlowUp.separableSpace_iff,
          PointBlowUp.lindelofSpace_iff, pointBlowUp_compactSpace_iff,
          PointBlowUp.sigmaCompactSpace_iff, PointBlowUp.countablyCompactSpace_iff,
          PointBlowUp.seqCompactSpace_iff, PointBlowUp.weaklyLocallyCompactSpace_iff,
          OpenExtension.t0Space_iff, OpenExtension.completelyNormalSpace_iff,
          OpenExtension.firstCountableTopology_iff, OpenExtension.secondCountableTopology_iff,
          OpenExtension.separableSpace_iff, OpenExtension.locallyConnectedSpace_iff,
          OpenExtension.locallyPathConnectedSpace_iff]
        repeat' apply And.intro
        all_goals first
          | infer_instance
          | exact PointBlowUp.not_t0Space
          | exact PointBlowUp.not_t1Space
          | exact PointBlowUp.not_t2Space
          | exact PointBlowUp.not_t25Space
          | exact PointBlowUp.not_metrizableSpace
          | exact OpenExtension.not_t1Space
          | exact OpenExtension.not_t2Space
          | exact OpenExtension.not_t25Space
          | exact OpenExtension.not_regularSpace
          | exact OpenExtension.not_completelyRegularSpace
          | exact OpenExtension.not_perfectlyNormalSpace
          | exact OpenExtension.not_metrizableSpace
          | tauto)))

end TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges
