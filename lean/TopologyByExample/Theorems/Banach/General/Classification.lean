/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Model

/-!
# Topological classification of real Fréchet spaces

Complete metrizability and local convexity suffice. Among
infinite-dimensional spaces density character is the sole invariant.
The finite-dimensional cases are classified by dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {Y : Type v} [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y]
  [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y]
  [IsCompletelyMetrizableSpace Y]

/-- Infinite-dimensional real Fréchet spaces are homeomorphic precisely
when they have the same density character. -/
theorem frechet_homeomorph_iff_lift_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y) :
    Nonempty (X ≃ₜ Y) ↔ lift.{v} (density X) = lift.{u} (density Y) := by
  refine ⟨fun ⟨e⟩ ↦ lift_density_homeomorph e, fun h ↦ ?_⟩
  obtain ⟨E, _, _, _, hi, ⟨a⟩⟩ := infinite_banach_model hx
  obtain ⟨F, _, _, _, hj, ⟨b⟩⟩ := infinite_banach_model hy
  rw [density_homeomorph a, density_homeomorph b] at h
  obtain ⟨c⟩ := (homeomorph_iff_lift_density_eq hi hj).mpr h
  exact ⟨(a.trans c).trans b.symm⟩

/-- Complete classification, including distinct universes and zero spaces. -/
theorem frechet_homeomorph_iff_lift :
    Nonempty (X ≃ₜ Y) ↔
      (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Y ∧
        Module.finrank ℝ X = Module.finrank ℝ Y) ∨
      (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Y ∧
        lift.{v} (density X) = lift.{u} (density Y)) := by
  constructor
  · rintro ⟨e⟩
    exact (dimensions_of_homeomorph e).imp_right fun ⟨hx, hy⟩ ↦
      ⟨hx, hy, lift_density_homeomorph e⟩
  rintro (⟨hx, hy, he⟩ | ⟨hx, hy, he⟩)
  · exact nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨hx, he⟩
  exact (frechet_homeomorph_iff_lift_density_eq hx hy).mpr he

variable {Z : Type u} [AddCommGroup Z] [Module ℝ Z] [TopologicalSpace Z]
  [IsTopologicalAddGroup Z] [ContinuousSMul ℝ Z] [LocallyConvexSpace ℝ Z]
  [IsCompletelyMetrizableSpace Z]

/-- Classification in the same universe. -/
theorem frechet_classification :
    Nonempty (X ≃ₜ Z) ↔
      (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Z ∧
        Module.finrank ℝ X = Module.finrank ℝ Z) ∨
      (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Z ∧ density X = density Z) := by
  simpa only [lift_id] using (frechet_homeomorph_iff_lift (X := X) (Y := Z))

theorem frechet_homeomorph_iff_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hz : ¬ FiniteDimensional ℝ Z) :
    Nonempty (X ≃ₜ Z) ↔ density X = density Z := by
  simpa only [lift_id] using frechet_homeomorph_iff_lift_density_eq hx hz

end TopologyByExample.Banach
