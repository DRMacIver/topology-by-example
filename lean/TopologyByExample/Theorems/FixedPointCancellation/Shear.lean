/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Linear
public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Prescribing the slope of an affine crossing

A vertical shear of arbitrary slope is obtained by repeating a small
one. Preceding and following it by translations allows the location
of a crossing and its image to be fixed in advance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open Cancellation

/-- The change in the height coordinate in a vertical shear. -/
def slope (i : Fin m) (c : ℝ) : E m →ₗ[ℝ] E m where
  toFun x := (0, x.1 i * c)
  map_add' x y := by
    change ((0 : V m), (x.1 i + y.1 i) * c) = (0 + 0, x.1 i * c + y.1 i * c)
    rw [add_mul, add_zero]
  map_smul' r x := by
    change ((0 : V m), r * x.1 i * c) = (r • 0, r * (x.1 i * c))
    rw [mul_assoc, smul_zero]

private theorem slope_bound (i : Fin m) (c : ℝ) (x : E m) : ‖slope i c x‖ ≤ |c| * ‖x‖ := by
  rw [show slope i c x = (0, x.1 i * c) from rfl, Prod.norm_def, norm_zero,
    max_eq_right (norm_nonneg _), Real.norm_eq_abs, abs_mul, mul_comm]
  refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
  rw [← Real.norm_eq_abs, Prod.norm_def]
  exact (norm_le_pi_norm x.1 i).trans (le_max_left _ _)

private theorem repeat_shear (i : Fin m) {c : ℝ} (hc : 3 * |c| < 1) (n : ℕ) :
    ∃ g : E m ≃ₜ E m, Inside g univ ∧ ∀ᶠ x in 𝓝 0, g x = x + slope i (n * c) x := by
  induction n with
  | zero =>
    refine ⟨_, Inside.refl _, Eventually.of_forall fun x ↦ ?_⟩
    change x = x + (0, x.1 i * ((0 : ℕ) * c))
    simp
  | succ n ih =>
    obtain ⟨g, hg, he⟩ := ih
    obtain ⟨k, hk, hk'⟩ := linear_perturb (slope i c) (abs_nonneg _) hc (slope_bound i c)
    have hs : Inside k univ :=
      ⟨closedBall 0 1, subset_univ _, isCompact_closedBall _ _, fun x hx ↦
        hk x (le_of_not_ge (mt mem_closedBall_zero_iff.mpr hx))⟩
    have h0 : g 0 = 0 := by rw [he.self_of_nhds, map_zero, add_zero]
    have hne := g.continuous.continuousAt (x := 0)
    rw [ContinuousAt, h0] at hne
    refine ⟨_, hg.trans hs, ?_⟩
    filter_upwards [he, hne.eventually (ball_mem_nhds 0 (by norm_num : (0:ℝ) < 1/2))]
      with x hx h
    rw [Homeomorph.trans_apply, hk' _ (mem_ball_zero_iff.mp h).le, hx]
    refine Prod.ext (by simp [slope]) ?_
    simp [slope]
    ring

/-- Prescribe an affine crossing at a point with chosen target. -/
theorem install_shear (i : Fin m) (c : ℝ) (a b : E m) :
    ∃ g : E m ≃ₜ E m, Inside g univ ∧
      ∀ᶠ x in 𝓝 a, g x = x - a + slope i c (x - a) + b := by
  obtain ⟨n, hn⟩ := exists_nat_gt (3 * |c|)
  have hn' : 0 < (n : ℝ) := lt_of_le_of_lt (by positivity) hn
  have hc : 3 * |c / n| < 1 := by
    rw [abs_div, abs_of_pos hn', ← mul_div_assoc, div_lt_iff₀ hn', one_mul]
    exact hn
  obtain ⟨k, hk, he⟩ := repeat_shear i hc n
  rw [mul_div_cancel₀ _ hn'.ne'] at he
  obtain ⟨f, hf, hf'⟩ := local_translation a 0
  obtain ⟨g, hg, hg'⟩ := local_translation 0 b
  have h0 : f a = 0 := by rw [hf'.self_of_nhds, sub_self, add_zero]
  have h0' : k 0 = 0 := by rw [he.self_of_nhds, map_zero, add_zero]
  have hf0 : Tendsto f (𝓝 a) (𝓝 0) := h0 ▸ f.continuous.continuousAt
  have hk0 : Tendsto k (𝓝 0) (𝓝 0) := by
    simpa only [ContinuousAt, h0'] using k.continuous.continuousAt (x := 0)
  refine ⟨_, (hf.trans hk).trans hg, ?_⟩
  filter_upwards [hf', hf0.eventually he, (hk0.comp hf0).eventually hg'] with x hx hy hz
  rw [Function.comp_apply] at hz
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hz, hy, hx, add_zero, sub_zero]

theorem affine_of_shear {H : E m ≃ₜ E m} {i : Fin m} {c : ℝ} {a b : E m}
    (h : ∀ᶠ x in 𝓝 a, H x = x - a + slope i c (x - a) + b) : AffineAt H a := by
  refine ⟨LinearMap.id + slope i c, b - a - slope i c a, ?_⟩
  filter_upwards [h] with x hx
  rw [hx, map_sub, LinearMap.add_apply, LinearMap.id_apply]
  abel

end TopologyByExample.FixedPointIndex.Sweep
