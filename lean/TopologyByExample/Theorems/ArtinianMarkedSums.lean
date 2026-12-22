/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDoubles
public import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.SumRigidSeparation

/-!
# Distinguishing summands and avoiding cancellation

An infinite connected summand cannot move into a finite summand.
For controlling the Euler characteristic we can choose one or two
copies of a summand with nonvanishing characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.HomeoGroups

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two criteria for the summands to be invariant and the sum to be
nonhomogeneous. -/
theorem distinguished_summands [Nonempty X] [Nonempty Y]
    (h : (PreconnectedSpace X ∧ ∀ f : X → Y, ¬Injective f) ∨
      (¬HasClosedPoint X ∧ VanDouwenDSpace Y)) :
    (∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl) ∧
      ¬HomogeneousSpace (X ⊕ Y) := by
  suffices hi : ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl from
    ⟨hi, sum_not_homogeneous_of_inv hi⟩
  rcases h with ⟨_, h⟩ | ⟨hx, hy⟩
  · exact image_range_inl_eq_of_forall_not_isClopen fun f hf _ ↦ h f hf.injective
  exact sum_invariant_of_closed_points hx hy

/-- With a summand of nonvanishing Euler characteristic one or two copies
avoid cancellation. Doubling admits a free exchange and has abelian
homeomorphism group exactly when the summand is rigid. -/
theorem avoid_cancellation (X : Type u) [TopologicalSpace X]
    (hy : ¬EulerCharacteristicZeroSpace Y) :
    (¬EulerCharacteristicZeroSpace (X ⊕ Y) ∨ ¬EulerCharacteristicZeroSpace (X ⊕ (Y ⊕ Y))) ∧
      ¬HomeomorphismFixedPointProperty (Y ⊕ Y) ∧
      (AbelianHomeomorphismGroup (Y ⊕ Y) ↔ RigidSpace Y) := by
  refine ⟨or_iff_not_imp_left.mpr fun h h' ↦ hy ?_, ?_, double_abelian⟩
  · exact CWComplexes.sum_eulerZero_right
      (eulerCharacteristicZeroSpace_of_homeomorph (Homeomorph.sumAssoc X Y Y).symm)
      (not_not.mp h)
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm Y Y)
  cases x <;> contradiction

end TopologyByExample.HomeoGroups
