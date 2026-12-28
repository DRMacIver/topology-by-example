/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphShift

/-!
# Shifting a graph inside a narrow strip

Centre and rescale each real fibre before applying a graph shift.
The width of the resulting strip is controlled by the bound on the
prescribed shift, independently of the position of the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [MetricSpace E] {A : ℝ}

private def fibre_scale (hA : 0 < A) {s : E → ℝ} (hs : Continuous s) :
    (ℝ × E) ≃ₜ ℝ × E where
  toFun p := (s p.2 + 4 * A * p.1, p.2)
  invFun p := ((p.1 - s p.2) / (4 * A), p.2)
  left_inv p := Prod.ext (by
    dsimp only
    rw [add_sub_cancel_left, mul_div_cancel_left₀ _ (by positivity)]) rfl
  right_inv p := Prod.ext (by
    dsimp only
    rw [mul_div_cancel₀ _ (by positivity), add_sub_cancel]) rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Shift the graph of a continuous scalar function by at most A on each
fibre, without moving points at distance at least 2A along the fibre
from the original graph. -/
theorem local_graph_shift [ProperSpace E] [Nonempty E] (hA : 0 < A)
    {s v : E → ℝ} (hs : Continuous s) (hv : Continuous v) (hb : ∀ z, |v z| ≤ A) :
    ∃ H : Isotopy (ℝ × E), (∀ t p, (H.map t p).2 = p.2) ∧
      (∀ t p, dist (H.map t p).1 p.1 ≤ A) ∧
      (∀ t p, 2 * A ≤ dist p.1 (s p.2) ∨ v p.2 = 0 → H.map t p = p) ∧
      ∀ z, H.map 1 (s z, z) = (s z + v z, z) := by
  have h : 0 < 4 * A := by positivity
  let w (z : E) := v z / (4 * A)
  have hw (z) : |w z| ≤ 1 / 4 := by
    unfold w
    rw [abs_div, abs_of_pos h, div_le_iff₀ h]
    linarith [hb z]
  obtain ⟨G, hg, hd, ho, he⟩ := graph_shift_isotopy
    (s := fun _ : E ↦ 0) continuous_const (show Continuous w by unfold w; fun_prop)
    (by intro z; norm_num) hw
  let e := fibre_scale hA hs
  let H := G.conjugate e
  have hmap (t) (p : ℝ × E) : H.map t p =
      (s p.2 + 4 * A * (G.map t (e.symm p)).1, p.2) := by
    change (s (G.map t (e.symm p)).2 + _, (G.map t (e.symm p)).2) = _
    rw [hg]
    rfl
  refine ⟨H, fun t p ↦ by rw [hmap], fun t p ↦ ?_, fun t p hp ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨⟨u, z⟩, rfl⟩ := e.surjective p
    rw [hmap, e.symm_apply_apply]
    change dist (s z + 4 * A * (G.map t (u, z)).1) (s z + 4 * A * u) ≤ A
    rw [Real.dist_eq, add_sub_add_left_eq_sub, ← mul_sub, abs_mul, abs_of_pos h, ← Real.dist_eq]
    exact (mul_le_mul_of_nonneg_left ((hd t (u, z)).trans (hw z)) h.le).trans (by linarith)
  · change e (G.map t (e.symm p)) = p
    apply e.symm.injective
    rw [e.symm_apply_apply]
    apply ho
    rcases hp with hp | hp
    · left
      rw [Real.dist_eq] at hp
      change 1 / 2 ≤ |(p.1 - s p.2) / (4 * A)|
      rw [abs_div, abs_of_pos h, le_div_iff₀ h]
      linarith
    · right
      change v p.2 / (4 * A) = 0
      rw [hp, zero_div]
  · have hz : e.symm (s z, z) = (0, z) :=
      e.symm_apply_eq.mpr (Prod.ext (by change s z = s z + 4 * A * 0; ring) rfl)
    rw [hmap, hz, he 0 z (Or.inl rfl)]
    dsimp only [w]
    rw [zero_add, mul_div_cancel₀ _ h.ne']

end TopologyByExample.FixedPointIndex
