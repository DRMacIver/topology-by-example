/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# Permuting the coordinates of an ℓᵖ space

A permutation of the index set acts by a linear isometry. The finite
sum estimate in the Hilbert case records the part of the squared norm
visible on a prescribed set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι κ V : Type*} [NormedAddCommGroup V]

/-- Pull the coordinates back along the inverse equivalence. -/
def permuteLp {p : ℝ≥0∞} (hp : 0 < p.toReal) (e : ι ≃ κ)
    (x : lp (fun _ : ι ↦ V) p) : lp (fun _ : κ ↦ V) p :=
  ⟨fun i ↦ x (e.symm i), (memℓp_gen_iff hp).mpr
    (e.symm.summable_iff.mpr ((lp.memℓp x).summable hp))⟩

/-- The linear isometry induced by reindexing an ℓᵖ sum. -/
def lpReindex [NormedSpace ℝ V] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 0 < p.toReal)
    (e : ι ≃ κ) : lp (fun _ : ι ↦ V) p ≃ₗᵢ[ℝ] lp (fun _ : κ ↦ V) p where
  toFun := permuteLp hp e
  invFun := permuteLp hp e.symm
  left_inv x := by ext i; change x (e.symm (e i)) = _; rw [e.symm_apply_apply]
  right_inv x := by ext i; change x (e (e.symm i)) = _; rw [e.apply_symm_apply]
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' x := by
    rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp x,
      e.symm.tsum_eq (fun i ↦ ‖x i‖ ^ p.toReal) |>.symm]
    rfl

/-- Reindexing acts on the argument by the inverse bijection. -/
theorem lpReindex_apply [NormedSpace ℝ V] {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 0 < p.toReal)
    (e : ι ≃ κ) (x : lp (fun _ : ι ↦ V) p) (i : κ) :
    lpReindex hp e x i = x (e.symm i) := rfl

/-- A finite coordinate projection does not increase the squared norm. -/
theorem lp_sum_sq_le (x : lp (fun _ : ι ↦ V) 2) (s : Finset ι) :
    ∑ i ∈ s, ‖x i‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have h : HasSum (fun i ↦ ‖x i‖ ^ 2) (‖x‖ ^ 2) := by
    simpa using lp.hasSum_norm (by simp) x
  exact sum_le_hasSum s (fun _ _ ↦ sq_nonneg _) h

end TopologyByExample.Banach
