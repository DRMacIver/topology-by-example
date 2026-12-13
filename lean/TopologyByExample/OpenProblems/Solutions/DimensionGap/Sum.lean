/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Solutions.DimensionGap.Comparison
import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
import TopologyByExample.Operators.Sum

/-!
# From a product to a square

A binary sum retains the larger of the two upper bounds on large inductive
dimension. Its square contains the product of its two summands as a closed
subspace. Thus a pair of spaces whose product raises dimension also gives a
single space whose square does so.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Sum

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem largeInductiveDimLe_subsum {n : ℕ} {S : Set (X ⊕ Y)} (hs : IsClosed S)
    (h : LargeInductiveDimLe n (↥(inl ⁻¹' S) ⊕ ↥(inr ⁻¹' S))) :
    LargeInductiveDimLe n S := by
  let f : ↥(inl ⁻¹' S) ⊕ ↥(inr ⁻¹' S) → X ⊕ Y :=
    Sum.elim (inl ∘ Subtype.val) (inr ∘ Subtype.val)
  have hf : IsClosedEmbedding f :=
    (IsClosedEmbedding.inl.comp (hs.preimage continuous_inl).isClosedEmbedding_subtypeVal).sumElim
      (IsClosedEmbedding.inr.comp (hs.preimage continuous_inr).isClosedEmbedding_subtypeVal)
      (Sum.elim_injective.mpr ⟨inl_injective.comp Subtype.val_injective,
        inr_injective.comp Subtype.val_injective, fun _ _ ↦ by simp⟩)
  have he : range f = S := by
    ext z
    constructor
    · rintro ⟨x | y, rfl⟩
      · exact x.property
      · exact y.property
    · cases z with
      | inl x => exact fun hx ↦ ⟨inl ⟨x, hx⟩, rfl⟩
      | inr y => exact fun hy ↦ ⟨inr ⟨y, hy⟩, rfl⟩
  exact he ▸ largeInductiveDimLe_of_homeomorph hf.isEmbedding.toHomeomorph h

/-- Shrink separately on each summand, then take the sum of the two frontiers. -/
theorem largeInductiveDimLe_sum {n : ℕ} (hi : LargeInductiveDimLe n X)
    (hj : LargeInductiveDimLe n Y) : LargeInductiveDimLe n (X ⊕ Y) := by
  induction n generalizing X Y with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨A, ha, hfa, hau, hxa⟩ := hi _ _ (hF.preimage continuous_inl)
      (hU.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨B, hb, hfb, hbu, hyb⟩ := hj _ _ (hF.preimage continuous_inr)
      (hU.preimage continuous_inr) (preimage_mono hFU)
    have ho := (isOpenMap_inl A ha).union (isOpenMap_inr B hb)
    have hc := (isClosedMap_inl A (isClopen_of_frontier_eq_empty ha hxa).isClosed).union
      (isClosedMap_inr B (isClopen_of_frontier_eq_empty hb hyb).isClosed)
    refine ⟨_, ho, ?_, union_subset (image_subset_iff.mpr hau) (image_subset_iff.mpr hbu),
      (show IsClopen _ from ⟨hc, ho⟩).frontier_eq⟩
    rintro (x | y) h
    · exact Or.inl ⟨x, hfa h, rfl⟩
    · exact Or.inr ⟨y, hfb h, rfl⟩
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨A, ha, hfa, hau, hxa⟩ := hi _ _ (hF.preimage continuous_inl)
      (hU.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨B, hb, hfb, hbu, hyb⟩ := hj _ _ (hF.preimage continuous_inr)
      (hU.preimage continuous_inr) (preimage_mono hFU)
    refine ⟨_, (isOpenMap_inl A ha).union (isOpenMap_inr B hb), ?_,
      union_subset (image_subset_iff.mpr hau) (image_subset_iff.mpr hbu),
      largeInductiveDimLe_subsum isClosed_frontier ?_⟩
    · rintro (x | y) h
      · exact Or.inl ⟨x, hfa h, rfl⟩
      · exact Or.inr ⟨y, hfb h, rfl⟩
    rw [isOpenMap_inl.preimage_frontier_eq_frontier_preimage continuous_inl,
      isOpenMap_inr.preimage_frontier_eq_frontier_preimage continuous_inr]
    have hal : (inl : X → X ⊕ Y) ⁻¹' (inl '' A ∪ inr '' B) = A := by ext; simp
    have hbr : (inr : Y → X ⊕ Y) ⁻¹' (inl '' A ∪ inr '' B) = B := by ext; simp
    rw [hal, hbr]
    exact ih hxa hyb

/-- A product of covering dimension above one gives a counterexample to
Mrówka's square question via the disjoint sum. -/
theorem sum_square [MetrizableSpace X] [MetrizableSpace Y]
    (hx : SmallInductiveDimLe 0 X) (hy : SmallInductiveDimLe 0 Y)
    (hi : LargeInductiveDimLe 1 X) (hj : LargeInductiveDimLe 1 Y)
    (h : ¬ CoveringDimLe 1 (X × Y)) :
    ¬ Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := by
  intro hs
  have : ZeroDimensionalSpace X := smallInductiveDimLe_zero_iff.mp hx
  have : ZeroDimensionalSpace Y := smallInductiveDimLe_zero_iff.mp hy
  have hd := hs (X ⊕ Y) inferInstance smallInductiveDimLe_zero 1 (largeInductiveDimLe_sum hi hj)
  have he : IsClosedEmbedding (Prod.map (inl : X → X ⊕ Y) (inr : Y → X ⊕ Y)) :=
    IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inr
  exact h (coveringDimLe_of_homeomorph he.isEmbedding.toHomeomorph.symm
    (coveringDimLe_subspace_of_isClosed (coveringDimLe_of_largeInductiveDimLe hd)
      he.isClosed_range))

end TopologyByExample.OpenProblems.DimensionGap
