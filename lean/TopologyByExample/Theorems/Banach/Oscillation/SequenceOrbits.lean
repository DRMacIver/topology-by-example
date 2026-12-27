/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Separated
public import TopologyByExample.Theorems.Banach.Sequence.Isometries

/-!
# Sphere orbit distortion for real sequence spaces

Every coordinate vector has an isolated orbit away from exponent two.
This gives a positive case of the orbit question, including when the
index set is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped lp ZeroAtInfty ENNReal
variable {ι : Type*} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- A unit vector on any isolated coordinate axis witnesses distortion. -/
theorem orbitDistortion_axis {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (A : Axes E ι) (h : ∀ g : E ≃ₗᵢ[ℝ] E, A.PreservesAxes A g) (i : ι) :
    OrbitDistortion (A.unit i) := by
  refine orbitDistortion_of_isolated ?_ zero_lt_one fun g ↦ (h g).isolated
  exact norm_pos_iff.mp (by rw [A.norm_unit]; exact zero_lt_one)

/-- The orbit formulation for the sphere in real ℓᵖ whenever p ≠ 2. -/
theorem sphereOrbit_lp [Nonempty ι] (hp : p ≠ 2) :
    ∃ x : ℓ^p(ι, ℝ), ‖x‖ = 1 ∧ OrbitDistortion x := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨_, (lpAxes ι p).norm_unit i, orbitDistortion_axis _ (preservesAxes_lp hp) i⟩

/-- The orbit formulation for the real c₀ sphere. -/
theorem sphereOrbit_c0 [TopologicalSpace ι] [DiscreteTopology ι] [Nonempty ι] :
    ∃ x : C₀(ι, ℝ), ‖x‖ = 1 ∧ OrbitDistortion x := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  exact ⟨_, (c0Axes ι).norm_unit i,
    orbitDistortion_axis _ (maxNorm_c0.preservesAxes maxNorm_c0) i⟩

end TopologyByExample.Banach.Oscillation
