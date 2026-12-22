/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay

/-!
# An open interval beyond the closed long ray

Adjoin a copy of the unit interval to the closed long ray. Its points all
specialise to the last point of the ray, so every neighbourhood of this
endpoint contains the entire new interval. The ray is closed and the copy
of the interval is open. The interval provides a nonempty open set in every
endpoint neighbourhood without creating any isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.IntervalTip

/-- The closed long ray with an open copy of the unit interval over its last point. -/
inductive Space
  /-- The original closed long ray. -/
  | base (x : OnePoint LongRay)
  /-- An extra interval point. -/
  | tip (t : unitInterval)

open Space

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ IsOpen (tip ⁻¹' U) ∧ (base ∞ ∈ U → range tip ⊆ U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ ↦ subset_univ _⟩
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, h.2.1.inter k.2.1, fun hx ↦ subset_inter (h.2.2 hx.1) (k.2.2 hx.2)⟩
  isOpen_sUnion _ h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).2.1
    · rintro ⟨U, hU, hx⟩
      exact ((h U hU).2.2 hx).trans (subset_sUnion_of_mem hU)

/-- Openness is checked on both pieces together with the endpoint condition. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧ IsOpen (tip ⁻¹' U) ∧ (base ∞ ∈ U → range tip ⊆ U) :=
  Iff.rfl

/-- The projection collapsing the extra interval to the last point. -/
def proj : Space → OnePoint LongRay
  | base x => x
  | tip _ => ∞

/-- The original closed ray is a section of the projection. -/
@[simp] theorem proj_base (x : OnePoint LongRay) : proj (base x) = x := rfl

/-- The whole interval projects to the last point. -/
@[simp] theorem proj_tip (t : unitInterval) : proj (tip t) = ∞ := rfl

/-- Continuity of the inclusion of the ray. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1

/-- Continuity of the inclusion of the interval. -/
theorem continuous_tip : Continuous tip :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).2.1

/-- The projection onto the closed long ray is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine continuous_def.mpr fun U h ↦ isOpen_iff.mpr ⟨h, ?_, ?_⟩
  · exact h.preimage (continuous_const (y := (∞ : OnePoint LongRay)))
  · rintro hx _ ⟨t, rfl⟩
    exact hx

/-- Each point specialises to the corresponding point of the ray. -/
theorem specializes_proj (x : Space) : x ⤳ base (proj x) := by
  cases x with
  | base _ => exact specializes_rfl
  | tip t => exact specializes_iff_forall_open.mpr fun U h he ↦
      (isOpen_iff.mp h).2.2 he (mem_range_self t)

/-- The tip is open with its usual topology. -/
theorem open_tip : IsOpenEmbedding tip := by
  refine .of_continuous_injective_isOpenMap continuous_tip (fun _ _ ↦ Space.tip.inj) ?_
  intro U h
  have he : base ⁻¹' (tip '' U) = ∅ := by
    ext x
    exact iff_of_false (by rintro ⟨_, _, h⟩; contradiction) (notMem_empty _)
  refine isOpen_iff.mpr ⟨he.symm ▸ isOpen_empty, ?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective tip from fun _ _ ↦ Space.tip.inj)]
  · rintro ⟨_, _, h⟩
    contradiction

/-- The ray is closed with its usual topology. -/
theorem closed_base : IsClosedEmbedding base := by
  refine ⟨.of_comp continuous_base continuous_proj (.id (X := OnePoint LongRay)), ?_⟩
  have he : (range base)ᶜ = range tip := by
    ext x
    cases x <;> simp only [mem_compl_iff, mem_range, Space.base.injEq, Space.tip.injEq,
      not_false_eq_true, reduceCtorEq, exists_const, exists_eq, not_true_eq_false]
  exact isOpen_compl_iff.mp (he.symm ▸ open_tip.isOpen_range)

/-- The two compact pieces cover the space. -/
theorem union_pieces : range base ∪ range tip = univ := by
  apply eq_univ_of_forall
  rintro (x | t)
  · exact .inl (mem_range_self x)
  · exact .inr (mem_range_self t)

instance : CompactSpace Space := by
  constructor
  rw [← union_pieces]
  exact (isCompact_range continuous_base).union (isCompact_range continuous_tip)

instance : Nontrivial Space :=
  ⟨base ∞, tip 0, nofun⟩

end TopologyByExample.IntervalTip
