/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Tips
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Stages of a small push

Choose a positive radial unit and a label exceeding its reciprocal.
The endpoint moves from the identity at six units to a constant on
the trunk at one unit. Each successive stage occupies an interval of
one radial unit. A further unit will support the radial homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateSpace

/-- Data for one small push. -/
structure Plan where
  /-- Width of one radial interval. -/
  u : ℝ
  /-- The width is positive. -/
  pos : 0 < u
  /-- Seven intervals fit inside the space. -/
  small : 7 * u ≤ 1
  /-- A common auxiliary label for this annulus. -/
  k : ℕ
  /-- It exceeds every active index and its corresponding parameter. -/
  big : 1 < u * k

namespace Plan

/-- Plans exist inside arbitrarily small radial neighbourhoods. -/
theorem exists_small {δ : ℝ} (hd : 0 < δ) : ∃ p : Plan, 7 * p.u < δ := by
  let u := min δ 1 / 8
  have hu : 0 < u := by unfold u; positivity
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / u)
  have hm := min_le_left δ 1
  have hn := min_le_right δ 1
  have h₁ : 7 * u ≤ 1 := by unfold u; linarith
  have h₂ : 1 < u * k := by rw [mul_comm]; exact (div_lt_iff₀ hu).mp hk
  exact ⟨⟨u, hu, h₁, k, h₂⟩, show 7 * u < δ by unfold u; linarith⟩

variable (p : Plan)

theorem mem : p.u ∈ Icc 0 1 := ⟨p.pos.le, by linarith [p.pos, p.small]⟩

/-- A stage ending at the next smaller radius in the list. -/
def stage (n : ℕ) (r : ℝ) : ℝ := min 1 (max 0 (n - r / p.u))

theorem stage_mem (n : ℕ) (r : ℝ) : p.stage n r ∈ Icc 0 1 :=
  ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

theorem continuous_stage (n : ℕ) : Continuous (p.stage n) :=
  continuous_const.min (continuous_const.max (continuous_const.sub (continuous_id.div_const _)))

theorem stage_zero {n : ℕ} {r : ℝ} (h : (n : ℝ) * p.u ≤ r) : p.stage n r = 0 := by
  rw [stage, max_eq_left (sub_nonpos.mpr ((le_div_iff₀ p.pos).mpr h)), min_eq_right zero_le_one]

theorem stage_one {n : ℕ} {r : ℝ} (h : r ≤ (n : ℝ) * p.u) : p.stage (n + 1) r = 1 := by
  have := (div_le_iff₀ p.pos).mpr h
  exact min_eq_left (le_max_of_le_right (by push_cast; linarith))

theorem earlier {n : ℕ} {r : ℝ} (h : 0 < p.stage n r) : p.stage (n + 1) r = 1 :=
  p.stage_one (le_of_not_ge fun hn ↦ h.ne' (p.stage_zero hn))

theorem before {n : ℕ} {r : ℝ} (h : p.stage (n + 1) r ≠ 1) : p.stage n r = 0 :=
  ((p.stage_mem _ _).1.eq_or_lt.resolve_right fun hn ↦ h (p.earlier hn)).symm

theorem large {x r : ℝ} (hr : p.u ≤ r) (hx : 0 ≤ x) (h : r * x ≤ 1) : x < p.k := by
  have := (mul_le_mul_of_nonneg_right hr hx).trans h
  exact lt_of_mul_lt_mul_left (this.trans_lt p.big) p.pos.le

end Plan
end TopologyByExample.GateSpace
