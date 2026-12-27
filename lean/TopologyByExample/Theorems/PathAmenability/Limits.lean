/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# Choosing the mesh size

For fixed step law and fixed translating Lipschitz path, the product estimate is of
order `1/n`. Choose the auxiliary parameter in the variation bound first, then refine
the mesh.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PathAmenability

private theorem error_tends (C L : ℝ) :
    Tendsto (fun n : ℕ ↦ (n + 1 : ℝ) * (C * (L / n)) ^ 2) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ ↦ (1 : ℝ) / n) atTop (𝓝 0) :=
    tendsto_one_div_atTop_nhds_zero_nat
  have h' := (h.add (h.pow 2)).const_mul ((C * L) ^ 2)
  simp only [zero_pow (by decide : 2 ≠ 0), add_zero, mul_zero] at h'
  apply h'.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hne : (n : ℝ) ≠ 0 := (Nat.cast_pos.mpr hn).ne'
  field_simp

/-- Choose `t` and a sufficiently fine mesh for a prescribed translation error. -/
theorem eventual_error (C L : ℝ) {M r ε : ℝ} (hM : 0 < M) (hr : 0 < r) (hε : 0 < ε) :
    ∃ t : ℝ, 0 < t ∧ ∀ᶠ n : ℕ in atTop, 0 < n ∧ L / (n : ℝ) ≤ r ∧
      ((n + 1 : ℝ) * (C * (L / n)) ^ 2 + 2 * t ^ 2) * M / t < ε := by
  let t := ε / (4 * M)
  have ht : 0 < t := by unfold t; positivity
  have hsmall : (0 + 2 * t ^ 2) * M / t < ε := by
    rw [zero_add, div_lt_iff₀ ht]
    have he : t * (4 * M) = ε := div_mul_cancel₀ _ (by positivity)
    linarith only [congrArg (· * t) he, mul_pos hε ht]
  have h := (((error_tends C L).add_const (2 * t ^ 2)).mul_const M).div_const t
  refine ⟨t, ht, ?_⟩
  filter_upwards [eventually_gt_atTop 0,
    (tendsto_const_div_atTop_nhds_zero_nat L).eventually (gt_mem_nhds hr),
    h.eventually (gt_mem_nhds hsmall)] with n hn hL he
  exact ⟨hn, hL.le, he⟩

end TopologyByExample.PathAmenability
