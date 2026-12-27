/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.NetworkConstructions
public import TopologyByExample.Cardinals.TwoPowerBounds
import Mathlib.Tactic.TypeStar

/-!
# Powers with as many open sets as the factor

The bound by the power set of a network is sharp when there is a discrete
subspace as large as the network. The same bound then gives equality for
every nonzero power with at most that many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A discrete subspace as large as a least infinite network realizes the upper bound. -/
theorem openSetCount_eq_two_pow_of_discrete {D : Set X} (hd : IsDiscrete D)
    (hs : networkWeight X ≤ #D) : openSetCount X = 2 ^ networkWeight X :=
  le_antisymm (openSetCount_le_two_pow_networkWeight X)
    ((Cardinal.power_le_power_left (by norm_num) hs).trans (two_pow_discrete_le_openSetCount hd))

/-- Pullback along one projection gives the lower bound. For the upper bound use
a network of cylinders and sharpness of the power set estimate on the factor. -/
theorem openSetCount_power_of_eq (I : Type) [Nonempty I] (hi : lift.{u} #I ≤ networkWeight X)
    (h : openSetCount X = 2 ^ networkWeight X) : openSetCount (I → X) = openSetCount X := by
  obtain ⟨i⟩ := ‹Nonempty I›
  refine le_antisymm ?_ (openSetCount_le_of_surjective (continuous_apply i)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩)
  rw [h]
  exact (openSetCount_le_two_pow_networkWeight _).trans (Cardinal.power_le_power_left
    (by norm_num) (networkWeight_power_le I X hi le_rfl))

/-- For an infinite T₀ space with a discrete subspace of network size the two
topologies themselves have the same cardinality. -/
theorem mk_opens_countablePower_of_discrete [T0Space X] [Infinite X]
    {D : Set X} (hd : IsDiscrete D) (hs : networkWeight X ≤ #D) :
    #{U : Set (ℕ → X) | IsOpen U} = #{U : Set X | IsOpen U} := by
  rw [← openSetCount_eq_mk, ← openSetCount_eq_mk]
  exact openSetCount_power_of_eq ℕ (by simpa using aleph0_le_networkWeight X)
    (openSetCount_eq_two_pow_of_discrete hd hs)

end TopologyByExample.Cardinals
