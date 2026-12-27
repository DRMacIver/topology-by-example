/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Classification

/-!
# The boundary of a Banach ball as a coordinate subspace

Transport the half-space description through a norm-preserving
homeomorphism with the countable c₀ sum. The second coordinate
vanishes precisely on the sphere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Metric
open scoped NNReal ZeroAtInfty

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- A positive-radius closed ball and its boundary form the same pair
as the square and one coordinate subspace. -/
theorem banach_closedBall_pair (hi : ¬ FiniteDimensional ℝ E) (x : E) {r : ℝ}
    (hr : 0 < r) :
    ∃ e : ↥(closedBall x r) ≃ₜ E × E, ∀ y, (e y).2 = 0 ↔ y.val ∈ sphere x r := by
  have : Nontrivial E := Shrinking.nontrivial_of_infinite hi
  obtain ⟨a, ha⟩ := banach_closedBall_halfSpace hi x hr
  have hj := infiniteDimensional_c0 E
  obtain ⟨u, hu, -⟩ := homogeneous_of_density_eq hj hi (density_c0_nat E)
  obtain ⟨s⟩ := banach_sphere_homeomorph hj 0 zero_lt_one
  obtain ⟨b, hb⟩ := C0Blocks.exists_halfSpace_square s.symm
  let d := a.trans (u.symm.prodCongr (Homeomorph.refl ℝ≥0))
  refine ⟨(d.trans b).trans (u.prodCongr u), fun y ↦ ?_⟩
  change u (b (d y)).2 = 0 ↔ _
  rw [← norm_eq_zero, hu, norm_eq_zero, hb]
  exact ha y

theorem banach_unitBall_pair (hi : ¬ FiniteDimensional ℝ E) :
    ∃ e : Shrinking.Disk E ≃ₜ E × E, ∀ y, (e y).2 = 0 ↔ ‖y.val‖ = 1 := by
  obtain ⟨e, he⟩ := banach_closedBall_pair hi 0 zero_lt_one
  exact ⟨e, fun y ↦ (he y).trans mem_sphere_zero_iff_norm⟩

end TopologyByExample.Banach
