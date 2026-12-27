/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.RegularOpenMaps
import Mathlib.Tactic.TypeStar

/-!
# Counting open families in a disjoint sum

Restriction to the summands is injective for each of the three
families. The countable floor turns the resulting product of two
cardinals into their maximum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u}

private theorem sum_bound (P : Set (X ⊕ Y) → Prop) (Q : Set X → Prop) (R : Set Y → Prop)
    (hl : ∀ U, P U → Q (Sum.inl ⁻¹' U)) (hr : ∀ U, P U → R (Sum.inr ⁻¹' U)) :
    max ℵ₀ #{U | P U} ≤ max (max ℵ₀ #{U | Q U}) (max ℵ₀ #{V | R V}) := by
  let p : {U | P U} → {U | Q U} × {V | R V} := fun U ↦
    (⟨_, hl _ U.property⟩, ⟨_, hr _ U.property⟩)
  have hi : Injective p := by
    intro A B h
    have h₁ := congrArg (fun z : {U | Q U} × {V | R V} ↦ z.1.val) h
    have h₂ := congrArg (fun z : {U | Q U} × {V | R V} ↦ z.2.val) h
    apply Subtype.ext
    ext x
    cases x with
    | inl a => exact Set.ext_iff.mp h₁ a
    | inr b => exact Set.ext_iff.mp h₂ b
  apply max_le ((le_max_left _ _).trans (le_max_left _ _))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod, lift_id, lift_id, ← Cardinal.mul_eq_max (le_max_left _ _) (le_max_left _ _)]
  exact mul_le_mul' (le_max_right _ _) (le_max_right _ _)

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- A clopen set of a clopen copy of X is clopen in Y. -/
theorem clopenCount_le_of_clopenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (hc : IsClosedMap f) : clopenCount X ≤ clopenCount Y := by
  let p : {U : Set X | IsClopen U} → {V : Set Y | IsClopen V} := fun U ↦
    ⟨f '' U.val, hc _ (IsClopen.isClosed U.property), hf.isOpenMap _ (IsClopen.isOpen U.property)⟩
  exact max_le_max le_rfl (mk_le_of_injective (f := p) fun _ _ h ↦
    Subtype.ext (image_injective.mpr hf.injective (congrArg Subtype.val h)))

variable (X Y)

/-- The open count of a sum is the maximum of the two open counts. -/
theorem openSetCount_sum : openSetCount (X ⊕ Y) = max (openSetCount X) (openSetCount Y) := by
  refine le_antisymm ?_ (max_le
    (openSetCount_le_of_inducing IsEmbedding.inl.isInducing)
    (openSetCount_le_of_inducing IsEmbedding.inr.isInducing))
  simp only [openSetCount, mk_opens]
  exact sum_bound _ _ _ (fun _ h ↦ IsOpen.preimage continuous_inl h)
    (fun _ h ↦ IsOpen.preimage continuous_inr h)

/-- The clopen count of a sum is the maximum of the two clopen counts. -/
theorem clopenCount_sum : clopenCount (X ⊕ Y) = max (clopenCount X) (clopenCount Y) := by
  refine le_antisymm ?_ (max_le
    (clopenCount_le_of_clopenEmbedding IsOpenEmbedding.inl IsClosedEmbedding.inl.isClosedMap)
    (clopenCount_le_of_clopenEmbedding IsOpenEmbedding.inr IsClosedEmbedding.inr.isClosedMap))
  exact sum_bound IsClopen IsClopen IsClopen (fun _ h ↦ h.preimage continuous_inl)
    (fun _ h ↦ h.preimage continuous_inr)

/-- The regular open count of a sum is the maximum of the two regular open counts. -/
theorem regularOpenCount_sum :
    regularOpenCount (X ⊕ Y) = max (regularOpenCount X) (regularOpenCount Y) := by
  refine le_antisymm ?_ (max_le
    (regularOpenCount_le_of_openEmbedding IsOpenEmbedding.inl)
    (regularOpenCount_le_of_openEmbedding IsOpenEmbedding.inr))
  exact sum_bound IsRegularOpen IsRegularOpen IsRegularOpen
    (fun _ ↦ IsRegularOpen.preimage continuous_inl IsOpenEmbedding.inl.isOpenMap)
    (fun _ ↦ IsRegularOpen.preimage continuous_inr IsOpenEmbedding.inr.isOpenMap)

end TopologyByExample.Cardinals
