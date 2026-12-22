/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.SumRigidSeparation
import Mathlib.Tactic.TypeStar

/-!
# Appending a smaller rigid summand to a connected space

A preconnected subset of a disjoint sum lies in one summand, so a
preconnected summand larger than its complement is invariant under
every self-homeomorphism. If the complement is rigid the full group
is the group of the large summand.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [PreconnectedSpace X] [RigidSpace Y]

/-- Adding a smaller rigid summand preserves the homeomorphism group of
a preconnected space. -/
theorem sum_actions_of_smaller (h : ∀ f : X → Y, ¬ Function.Injective f) :
    Nonempty ((X ≃ₜ X) ≃* (X ⊕ Y ≃ₜ X ⊕ Y)) := by
  let F : (X ≃ₜ X) →* (X ⊕ Y ≃ₜ X ⊕ Y) :=
    { toFun := sumMapLeft
      map_one' := by apply Homeomorph.ext; rintro (_ | _) <;> rfl
      map_mul' _ _ := by apply Homeomorph.ext; rintro (_ | _) <;> rfl }
  refine ⟨MulEquiv.ofBijective F ⟨sumMapLeft_injective, fun e ↦ ?_⟩⟩
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv
    (image_range_inl_eq_of_forall_not_isClopen fun k hk _ ↦ h k hk.injective) e
  rw [RigidSpace.out g]
  exact ⟨f, rfl⟩

/-- A preconnected rigid space remains rigid on adjoining a smaller rigid summand. -/
theorem sum_rigid_of_smaller [RigidSpace X] (h : ∀ f : X → Y, ¬ Function.Injective f) :
    RigidSpace (X ⊕ Y) :=
  rigidSpace_sum_of_forall_not_isClopen_left fun f hf _ ↦ h f hf.injective

/-- An uncountable preconnected rigid space and a countable rigid space
have rigid disjoint sum. -/
theorem sum_rigid_of_uncountable [RigidSpace X] [Uncountable X] [Countable Y] :
    RigidSpace (X ⊕ Y) :=
  sum_rigid_of_smaller fun _ hf ↦ not_countable hf.countable

/-- A nontrivial preconnected rigid space stays rigid after adding an
isolated point. -/
theorem sum_rigid_of_nontrivial [RigidSpace X] [Nontrivial X] [Subsingleton Y] :
    RigidSpace (X ⊕ Y) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact sum_rigid_of_smaller fun f hf ↦ hxy (hf (Subsingleton.elim (f x) (f y)))

end TopologyByExample.HomeoGroups
