/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Coordinate

/-!
# Lifting the covering of a torus through a compact group

Lift the factors in succession. The resulting map need only be continuous, so any
fixed order of the factors suffices and the compact group may be noncommutative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TorusRigidity

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] {ι : Type*} [Finite ι]

/-- The universal covering of a finite torus lifts through any continuous epimorphism from
a compact Hausdorff group, with the origin lifting to the identity. -/
theorem exists_exp_lift {χ : G →ₜ* (ι → Circle)} (hχ : Surjective χ) :
    ∃ s : C((ι → ℝ), G), s 0 = 1 ∧ ∀ x i, χ (s x) i = Circle.exp (x i) := by
  classical
  let := Fintype.ofFinite ι
  suffices h : ∀ I : Finset ι, ∃ s : C((ι → ℝ), G), s 0 = 1 ∧
      ∀ x j, χ (s x) j = if j ∈ I then Circle.exp (x j) else 1 by
    obtain ⟨s, hs, h⟩ := h Finset.univ
    exact ⟨s, hs, by simpa using h⟩
  intro I
  induction I using Finset.induction_on with
  | empty =>
    refine ⟨ContinuousMap.const _ 1, rfl, ?_⟩
    simp
  | @insert i I hi ih =>
    obtain ⟨s, hs, he⟩ := ih
    obtain ⟨r, hr, hr₁, hr₂⟩ := exists_coordinate_curve hχ i
    refine ⟨⟨fun x ↦ s x * r (x i), by fun_prop⟩, ?_, ?_⟩
    · change s 0 * r 0 = 1
      simp [hs, hr]
    · intro x j
      change χ (s x * r (x i)) j = _
      rw [map_mul, Pi.mul_apply, he]
      by_cases h : j = i
      · simp [h, hi, hr₁]
      · simp [h, hr₂ _ _ h]

end TopologyByExample.TorusRigidity
