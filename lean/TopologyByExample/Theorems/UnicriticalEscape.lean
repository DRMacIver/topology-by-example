/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Tactic.Linarith

/-!
# An escape test for every unicritical degree

Once an orbit of the map sending a point to its d-th power
plus a constant has passed both the constant and radius two,
its norm grows at least geometrically.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Bornology

namespace TopologyByExample.Unicritical

variable {K : Type*} [NormedField K] {d : ℕ} {c w z : K} {R : ℝ}

/-- Every point beyond the escape radius is stretched by at
least the radius minus one. -/
theorem mul_norm_le_norm_pow_add (hd : 1 < d) (hr : 2 ≤ R) (hc : ‖c‖ ≤ R)
    (hw : R ≤ ‖w‖) : (R - 1) * ‖w‖ ≤ ‖w ^ d + c‖ := by
  have hh := norm_sub_le (w ^ d + c) c
  rw [add_sub_cancel_right, norm_pow] at hh
  have he := pow_le_pow_right₀ (by linarith : 1 ≤ ‖w‖) (show 2 ≤ d from hd)
  nlinarith [norm_nonneg w]

/-- The closed escape disc contains its full inverse image. -/
theorem le_of_norm_pow_add_le (hd : 1 < d) (hr : max 2 ‖c‖ ≤ R)
    (hw : ‖w ^ d + c‖ ≤ R) : ‖w‖ ≤ R := by
  by_contra! hs
  obtain ⟨h₂, hc⟩ := max_le_iff.mp hr
  exact hs.not_ge ((le_mul_of_one_le_left (norm_nonneg w)
    (show 1 ≤ R - 1 by linarith)).trans ((mul_norm_le_norm_pow_add hd h₂ hc hs.le).trans hw))

/-- The escape rate beyond the test radius depends only on the
norm of the initial point. -/
theorem pow_mul_norm_le_norm_iterate (hd : 1 < d) (hz : max 2 ‖c‖ < ‖z‖) (n : ℕ) :
    (‖z‖ - 1) ^ n * ‖z‖ ≤ ‖(fun w ↦ w ^ d + c)^[n] z‖ := by
  obtain ⟨h₂, hc⟩ := max_lt_iff.mp hz
  have hr : 1 < ‖z‖ - 1 := by linarith
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc, iterate_succ_apply']
    exact (mul_le_mul_of_nonneg_left ih (zero_le_one.trans hr.le)).trans
      (mul_norm_le_norm_pow_add hd h₂.le hc.le
        ((le_mul_of_one_le_left (norm_nonneg _) (one_le_pow₀ hr.le)).trans ih))

/-- Every bounded orbit lies in the closed escape disc. -/
theorem norm_le_of_mem_boundedOrbitSet (hd : 1 < d)
    (hz : z ∈ boundedOrbitSet (fun w ↦ w ^ d + c)) : ‖z‖ ≤ max 2 ‖c‖ := by
  by_contra! h
  obtain ⟨B, hb⟩ := isBounded_iff_forall_norm_le.mp hz
  have h₂ : 2 < ‖z‖ := (le_max_left _ _).trans_lt h
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt B (show 1 < ‖z‖ - 1 by linarith)
  have hp := (pow_mul_norm_le_norm_iterate hd h n).trans (hb _ ⟨n, rfl⟩)
  exact hn.not_ge ((le_mul_of_one_le_right
    (pow_nonneg (by linarith : 0 ≤ ‖z‖ - 1) n) (by linarith : 1 ≤ ‖z‖)).trans hp)

/-- Boundedness is equivalent to passing the escape test at all times. -/
theorem mem_boundedOrbitSet_iff (hd : 1 < d) :
    z ∈ boundedOrbitSet (fun w ↦ w ^ d + c) ↔
      ∀ n : ℕ, ‖(fun w ↦ w ^ d + c)^[n] z‖ ≤ max 2 ‖c‖ := by
  refine ⟨fun hz n ↦ norm_le_of_mem_boundedOrbitSet hd
    ((iterate_mem_boundedOrbitSet_iff n).mpr hz), fun h ↦ ?_⟩
  refine isBounded_iff_forall_norm_le.mpr ⟨max 2 ‖c‖, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact h n

end TopologyByExample.Unicritical
