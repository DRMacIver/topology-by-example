/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Adjustment
public import TopologyByExample.Theorems.FixedPointSweep.RuleLipschitz
import TopologyByExample.Theorems.FixedPointCancellation.Perturb

/-!
# Short steps along an affine selection

On dividing the displacement function by a sufficiently large integer,
the resulting displacement is a contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep Cancellation
open scoped Topology

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  {g f : X ≃ₜ X} {O U S : Set X}

/-- Perform a sufficiently small fraction of a displacement. -/
theorem Adjustment.short_step [FiniteDimensional ℝ X] {w : X → X}
    (hc : Continuous w) (hr : Rules univ w) {L : Set X}
    (hs : L ⊆ O) (hl : IsCompact L) (hz : ∀ x ∉ L, w x = 0) :
    ∃ n : ℕ, 0 < n ∧ ∃ g : X ≃ₜ X, Adjustment O g ∧
      ∀ x, g x = x + (n : ℝ)⁻¹ • w x := by
  let := FiniteDimensional.completeSpace ℝ X
  obtain ⟨C, hC⟩ := hr.lipschitz hc
  obtain ⟨n, hn⟩ := exists_nat_gt (C : ℝ)
  have hn' : (0 : ℝ) < n := lt_of_le_of_lt C.coe_nonneg hn
  obtain ⟨g, hg⟩ := perturb (fun x ↦ (n : ℝ)⁻¹ • w x)
    (mul_nonneg (inv_pos.mpr hn').le C.coe_nonneg)
    ((inv_mul_lt_iff₀ hn').mpr (by rwa [mul_one]))
    (fun x y ↦ by
      rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hn'), mul_assoc]
      exact mul_le_mul_of_nonneg_left (hC.norm_sub_le x y) (inv_pos.mpr hn').le)
  refine ⟨n, by exact_mod_cast hn', g, ⟨⟨L, hs, hl, ?_⟩, ?_⟩, hg⟩
  · intro x hx
    rw [hg, hz _ hx, smul_zero, add_zero]
  · exact ((Rules.identity _).plus (hr.mul (n : ℝ)⁻¹)).congr fun x _ ↦ hg x

end TopologyByExample.FixedPointIndex.Cubical
