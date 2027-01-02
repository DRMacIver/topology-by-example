/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.All
public import TopologyByExample.Theorems.AlphaMoving.Tests

/-!
# Testing preservation with compact partners

The countable test for productive α₄ can instead use one-point
compactifications of Ψ-spaces. Also, a single almost disjoint
presentation of a countable space suffices at every power, even
when a further factor is left unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

open Companion

/-- The compact and countable tests for preservation of α₄ agree. -/
theorem Product.four_iff_compact (Z : Type*) [TopologicalSpace Z] :
    FourTest Z ↔ ∀ A : Set (Set ℕ), IsAlmostDisjointFamily A →
      Space .four (OnePoint (PsiSpace A)) → Space .four (Z × OnePoint (PsiSpace A)) := by
  refine ⟨fun h _ _ ↦ h.prod, fun h ↦ ?_⟩
  intro u hu
  have := hu.hausdorff
  obtain ⟨A, ha, he⟩ := exists_compact hu.isolated
  exact he.of_prod (h A ha ((he.profile _).mpr hu.strong.alphaFour))

/-- The same one-point compactification works for all five properties,
every power and every further factor at once. -/
theorem Companion.powers {X : Type} [TopologicalSpace X] [Countable X] [T1Space X]
    {x : X} (ho : ∀ z ≠ x, IsOpen {z}) (hs : HasNontrivialConvergentSequence X) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧
      ∀ (I : Type) (Z : Type) [TopologicalSpace Z] (k : Kind),
        Space k (Z × (I → OnePoint (PsiSpace A))) ↔ Space k (Z × (I → X)) := by
  obtain ⟨a, -, hi, -⟩ := hs.out
  have : Infinite X := Infinite.of_injective a hi
  obtain ⟨A, ha, he⟩ := exists_compact ho
  exact ⟨A, ha, fun I Z _ ↦ Represents.products
    (X := fun _ : I ↦ X) (K := fun _ ↦ OnePoint (PsiSpace A)) (fun _ ↦ he) (fun _ ↦ hs) Z⟩

end TopologyByExample.Alpha
