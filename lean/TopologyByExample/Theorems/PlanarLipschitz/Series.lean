/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Shells
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Summable ratios of squared distances to excess expansion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K : Set ℂ} {f : ℂ → ℂ} {r e : ℕ → ℝ}

/-- In the absence of fixed points, positive upper bounds on the
excess expansion at well-separated scales have summable ratios of
the squared scale to the upper bound. -/
theorem Displacement.summable_excess (D : Displacement K f)
    (hr : ∀ i, 0 < r i) (hd : ∀ i, 3 * r (i + 1) ≤ r i)
    (he : ∀ i, 0 < e i)
    (h : ∀ᶠ i in atTop, ∀ x ∈ K, ∀ y ∈ K, dist x y < r i →
      dist (f x) (f y) ≤ dist x y + e i) :
    Summable fun i ↦ r i ^ 2 / e i := by
  let c := Real.pi * D.a / 8
  let δ i := r i / 8
  let A i := volume.real (shell K (δ i)) + c * δ i
  have hc : 0 < c := div_pos (mul_pos Real.pi_pos D.pos) (by norm_num)
  have hp (i) : 0 < δ i := div_pos (hr _) (by norm_num)
  have hq (i) : 3 * δ (i + 1) ≤ δ i := by unfold δ; linarith [hd i]
  have hs := summable_scales hp hq
  have hs' : Summable A := (summable_shells D.compact hp hq).add (hs.mul_left c)
  have hR := hs.tendsto_atTop_zero.eventually
    (eventually_lt_nhds (show 0 < D.R / 4 by linarith [D.radius_pos]))
  have hA := hs'.tendsto_atTop_zero.eventually
    (eventually_lt_nhds (show 0 < D.a * c / 128 by linarith [mul_pos D.pos hc]))
  refine (hs'.mul_left (128 / c)).of_norm_bounded_eventually_nat ?_
  filter_upwards [hR, hA, h] with i hi hi' hi''
  have hb : volume.real (shell K (δ i)) ≤ A i :=
    le_add_of_nonneg_right (mul_pos hc (hp _)).le
  have ha : c * δ i ≤ A i := le_add_of_nonneg_left measureReal_nonneg
  obtain ⟨x, hx, y, hy, hxy, ht⟩ := D.product_gap
    (hp i) (by linarith) (c := c) rfl hb ha (by linarith)
  have hg : dist (f x) (f y) - dist x y ≤ e i :=
    sub_le_iff_le_add'.mpr (hi'' x hx y hy (by unfold δ at hxy; linarith))
  have hu := ht.trans_le (mul_le_mul_of_nonneg_left hg
    (show 0 ≤ 2 * A i by linarith [mul_pos hc (hp i)]))
  rw [Real.norm_of_nonneg (div_nonneg (sq_nonneg _) (he _).le), div_le_iff₀ (he i),
    div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ hc]
  unfold δ at hu
  linarith

end TopologyByExample.PlanarLipschitz
