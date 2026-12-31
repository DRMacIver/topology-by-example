/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Flags
public import Mathlib.Order.Sum.Order

/-!
# Cubical cones and ordinal sums

Supports in an ordinal sum are chains exactly when both restrictions
are chains. Splitting coordinates therefore changes the ordinal sum
into a product of cones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace OrderCone

variable {α β : Type*} [PartialOrder α] [PartialOrder β]

/-- Restrict a chain vector to the two summands. -/
def parts (p : OrderCone (α ⊕ₗ β)) : OrderCone α × OrderCone β :=
  (⟨fun i ↦ p.val (Sum.inlₗ i), fun _ _ ↦ mem_univ _, fun i j hi hj ↦
    (p.property.2 (Sum.inlₗ i) (Sum.inlₗ j) hi hj).imp
      Sum.Lex.inl_le_inl_iff.mp Sum.Lex.inl_le_inl_iff.mp⟩,
   ⟨fun i ↦ p.val (Sum.inrₗ i), fun _ _ ↦ mem_univ _, fun i j hi hj ↦
    (p.property.2 (Sum.inrₗ i) (Sum.inrₗ j) hi hj).imp
      Sum.Lex.inr_le_inr_iff.mp Sum.Lex.inr_le_inr_iff.mp⟩)

/-- Join two chain vectors by concatenating their coordinates. -/
def combine (p : OrderCone α × OrderCone β) : OrderCone (α ⊕ₗ β) := by
  refine ⟨Sum.elim p.1.val p.2.val ∘ ofLex, fun _ _ ↦ mem_univ _, fun i j ↦ ?_⟩
  obtain ⟨i | i, rfl⟩ := toLex.surjective i <;>
    obtain ⟨j | j, rfl⟩ := toLex.surjective j
  · exact fun hi hj ↦ (p.1.property.2 i j hi hj).imp
      Sum.Lex.inl_le_inl_iff.mpr Sum.Lex.inl_le_inl_iff.mpr
  · exact fun _ _ ↦ .inl (Sum.Lex.inl_le_inr _ _)
  · exact fun _ _ ↦ .inr (Sum.Lex.inl_le_inr _ _)
  · exact fun hi hj ↦ (p.2.property.2 i j hi hj).imp
      Sum.Lex.inr_le_inr_iff.mpr Sum.Lex.inr_le_inr_iff.mpr

/-- The cubical cone on an ordinal sum is the product of the cubical
cones on the summands. -/
def split (α β : Type*) [PartialOrder α] [PartialOrder β] :
    OrderCone (α ⊕ₗ β) ≃ₜ OrderCone α × OrderCone β where
  toFun := parts
  invFun := combine
  left_inv p := by
    refine Subtype.ext (funext fun i ↦ ?_)
    obtain ⟨i | i, rfl⟩ := toLex.surjective i <;> rfl
  right_inv _ := rfl
  continuous_toFun := by
    unfold parts
    refine Continuous.prodMk ?_ ?_
    · refine (continuous_pi fun i ↦ ?_).subtype_mk _
      exact (continuous_apply (Sum.inlₗ i)).comp continuous_subtypeVal
    · refine (continuous_pi fun i ↦ ?_).subtype_mk _
      exact (continuous_apply (Sum.inrₗ i)).comp continuous_subtypeVal
  continuous_invFun := by
    refine (continuous_pi fun i ↦ ?_).subtype_mk _
    obtain ⟨i | i, rfl⟩ := toLex.surjective i
    · exact (continuous_apply i).comp continuous_fst.subtypeVal
    · exact (continuous_apply i).comp continuous_snd.subtypeVal

/-- Splitting carries the apex to the pair of apices. -/
theorem split_origin (α β : Type*) [PartialOrder α] [PartialOrder β] :
    split α β (flags.origin univ) = (flags.origin univ, flags.origin univ) := rfl

end OrderCone

end TopologyByExample.ConeSquare
