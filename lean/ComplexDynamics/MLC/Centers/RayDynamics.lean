/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Rays

@[expose] public section

/-! # Centers, Dynamics of external rays

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

lemma uc_double (ϑ : ℝ) : uc ϑ ^ 2 = uc (2 * ϑ) := by
  rw [uc, uc, ← exp_natCast_mul]; congr 1; push_cast; ring

lemma wd_sq (ϑ d : ℝ) : wd ϑ d ^ 2 = wd (2 * ϑ) (d - 1) := by
  rw [wd, wd, mul_pow, uc_double, ← ofReal_pow, ← Real.exp_natCast_mul]
  congr 4
  rw [show -(d - 1) = -d + 1 by ring, Real.rpow_add two_pos, Real.rpow_one]; push_cast; ring

variable {Y : ℂ → ℂ → ℂ} {c : ℂ}

lemma f_ray (hY : Ext Y) (h0 : Gr c 0 = 0) (ϑ d : ℝ) : f c (ray Y c ϑ d) = ray Y c (2 * ϑ) (d - 1) := by
  rw [ray, hY.dyn _ _ (one_lt_wd ϑ d) (by rw [h0]; exact Real.log_pos (one_lt_wd ϑ d)), wd_sq, ray]

lemma Lands.f (hY : Ext Y) (h0 : Gr c 0 = 0) {ϑ : ℝ} {x : ℂ} (h : Lands Y c ϑ x) : Lands Y c (2 * ϑ) (f c x) := by
  have h1 := ((differentiable_f c).continuous.tendsto x).comp h
  have h2 : Tendsto (fun d : ℝ => d + 1) atTop atTop := tendsto_atTop_add_const_right _ _ tendsto_id
  refine (h1.comp h2).congr fun d => ?_
  simp only [Function.comp]
  rw [f_ray hY h0]; congr 1; ring

end MLC.Centers

end
