/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPointExtension.Basis
public import TopologyByExample.Operators.Sum

/-!
# Two points at infinity

Embed a sum into the sum of the one-point extensions. Its image omits
just the two points at infinity and is dense if both sides are noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwoPointExtension

open Set Filter Topology TopologicalSpace
open scoped _root_.OnePoint

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The compact sum. -/
abbrev Pair (X Y : Type u) := OnePoint X ⊕ OnePoint Y

/-- Insert each summand into its own one-point extension. -/
def add : X ⊕ Y → Pair X Y := Sum.map OnePoint.some OnePoint.some

theorem open_add : IsOpenEmbedding (add : X ⊕ Y → Pair X Y) :=
  .of_continuous_injective_isOpenMap (OnePoint.continuous_coe.sumMap OnePoint.continuous_coe)
    (OnePoint.coe_injective.sumMap OnePoint.coe_injective)
    (OnePoint.isOpenEmbedding_coe.isOpenMap.sumMap OnePoint.isOpenEmbedding_coe.isOpenMap)

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem remainder : range (add : X ⊕ Y → Pair X Y) =
    ({Sum.inl ∞, Sum.inr ∞} : Set (Pair X Y))ᶜ := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    cases x <;> simp [add]
  intro h
  cases z with
  | inl z =>
    obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show z ≠ ∞ from by simpa using h)
    exact ⟨Sum.inl x, rfl⟩
  | inr z =>
    obtain ⟨y, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show z ≠ ∞ from by simpa using h)
    exact ⟨Sum.inr y, rfl⟩

theorem dense [NoncompactSpace X] [NoncompactSpace Y] :
    DenseRange (add : X ⊕ Y → Pair X Y) := by
  have hl : MapsTo Sum.inl (range (OnePoint.some : X → OnePoint X))
      (range (add : X ⊕ Y → Pair X Y)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨Sum.inl x, rfl⟩
  have hr : MapsTo Sum.inr (range (OnePoint.some : Y → OnePoint Y))
      (range (add : X ⊕ Y → Pair X Y)) := by
    rintro _ ⟨y, rfl⟩
    exact ⟨Sum.inr y, rfl⟩
  rintro (x | y)
  · exact hl.closure continuous_inl (OnePoint.denseRange_coe x)
  exact hr.closure continuous_inr (OnePoint.denseRange_coe y)

theorem closed_insert {H : Set X} (h : IsClosed H) :
    IsClosed (insert ∞ (OnePoint.some '' H) : Set (OnePoint X)) := by
  apply (OnePoint.isClosed_iff_of_mem (mem_insert _ _)).mpr
  have he : OnePoint.some ⁻¹' insert ∞ (OnePoint.some '' H) = H := by
    ext x
    simp [OnePoint.coe_injective.eq_iff]
  rwa [he]

end TopologyByExample.TwoPointExtension
