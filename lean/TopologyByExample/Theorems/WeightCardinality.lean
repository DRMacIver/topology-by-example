/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Weight at most the continuum bounds the cardinality of a `T₀` space

A point of a `T₀` space is determined by the members of a basis that contain it. Hence a `T₀`
space with a basis of cardinality at most `𝔠` has at most `2 ^ 𝔠` points
(`WeightAtMostContinuum.mk_le_two_power`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A `T₀` space of weight at most the continuum has at most `2 ^ 𝔠` points. -/
theorem WeightAtMostContinuum.mk_le_two_power [T0Space X] (hw : WeightAtMostContinuum X) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hB, hBcard⟩ := hw.out
  let φ : X → Set B := fun x => {U : B | x ∈ U.val}
  have hφ : Injective φ := fun x y hxy => by
    have key : ∀ W (hW : W ∈ B), x ∈ W ↔ y ∈ W := fun W hW => by
      have h : (⟨W, hW⟩ : B) ∈ φ x ↔ (⟨W, hW⟩ : B) ∈ φ y := by rw [hxy]
      exact h
    refine (inseparable_iff_forall_isOpen.2 fun s hs => ⟨fun hx => ?_, fun hy => ?_⟩).eq
    · obtain ⟨W, hWB, hxW, hWs⟩ := hB.exists_subset_of_mem_open hx hs
      exact hWs ((key W hWB).1 hxW)
    · obtain ⟨W, hWB, hyW, hWs⟩ := hB.exists_subset_of_mem_open hy hs
      exact hWs ((key W hWB).2 hyW)
  calc #X ≤ #(Set B) := Cardinal.mk_le_of_injective hφ
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hBcard

end TopologyByExample
