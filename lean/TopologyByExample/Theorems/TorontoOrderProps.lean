/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.TorontoOrder
import TopologyByExample.Theorems.OrderMoreUpper
import TopologyByExample.Theorems.RankedTrees
import Mathlib.Tactic.TypeStar

/-!
# The two countable orders of Toronto spaces

Both orientations of the natural numbers have the Scott topology when equipped
with their upper sets as open sets. The reverse ordering is locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.TorontoOrder

private theorem right_order_scott {A : Type*} [LinearOrder A]
    [AlexandrovDiscrete (WithUpper A)] {r : A → ℤ} (hr : StrictMono r) :
    ScottTopologySpace (WithUpper A) := by
  have : Topology.IsUpperSet (WithUpper A) := by
    constructor
    ext U
    change IsOpen U ↔ _root_.IsUpperSet U
    refine ⟨IsUpper.isUpperSet_of_isOpen, fun hu ↦ isOpen_iff_forall_specializes.mpr ?_⟩
    intro x y hxy hy
    have h := specializes_iff_mem_closure.mp hxy
    rw [IsUpper.closure_singleton] at h
    exact hu h hy
  exact scott_of_integer_rank (r := fun x ↦ r (WithUpper.ofUpper x)) fun _ _ h ↦ hr h

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X] [Countable X] [T0Space X]

/-- Failure of Noetherianity selects the reverse order on the naturals. -/
theorem locallyFinite (h : ¬T1Space X) (hn : ¬NoetherianSpace X) : LocallyFiniteSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ hn inferInstance
  rcases countable h with he | he <;> obtain ⟨e⟩ := he
  · exact (hn ((Homeomorph.noetherianSpace_iff e).mpr
      RightOrderSourceRepresentatives.naturals_noetherian)).elim
  exact (Homeomorph.locallyFiniteSpace_iff e).mpr LocallyFiniteSpace.reverse_naturals

/-- In either orientation of the natural numbers the bounded nonempty subsets
have greatest elements. -/
theorem scott (h : ¬T1Space X) (hi : ¬Finite X) : ScottTopologySpace X := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  rcases countable h with he | he <;> obtain ⟨e⟩ := he
  · have := RightOrderSourceRepresentatives.naturals_alexandrov
    apply (Homeomorph.scottTopologySpace_iff e).mpr
    exact right_order_scott (r := fun n : ℕ ↦ (n : ℤ)) fun _ _ h ↦ Int.ofNat_lt.mpr h
  have := LocallyFiniteSpace.reverse_naturals
  have : AlexandrovDiscrete (WithUpper ℕᵒᵈ) := LocallyFiniteSpace.alexandrov
  apply (Homeomorph.scottTopologySpace_iff e).mpr
  exact right_order_scott (r := fun n : ℕᵒᵈ ↦ -((OrderDual.ofDual n : ℕ) : ℤ))
    fun _ _ h ↦ neg_lt_neg (Int.ofNat_lt.mpr h)

end TopologyByExample.TorontoOrder
