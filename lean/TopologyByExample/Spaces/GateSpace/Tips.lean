/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Maps
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# The lower tips and the weighted gates

The lower tips form a continuous copy of the parameter space. At the
middle height one of the label weights is one. The positive labels
give compatible choices above the required thresholds. Their supports
are locally finite off the apex by the radius bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped NNReal

namespace TopologyByExample.GateSpace

open Gate

variable {B : Type} [TopologicalSpace B] (π : C(B, Parameters))

/-- Bounds on each available radius. -/
theorem inverse_bound {s : ℝ} (hs : 0 ≤ s) :
    0 < 1 / (1 + s) ∧ 1 / (1 + s) ≤ 1 :=
  ⟨by positivity, (div_le_iff₀ (by positivity)).mpr (by linarith)⟩

/-- The end of the radius at height zero. -/
def tipRaw (b : B) : Raw π where
  r := 1 / (1 + (π b 0 : ℝ))
  h := 0
  b := b
  w _ := 0
  rad := ⟨(inverse_bound (π b 0).coe_nonneg).1.le, (inverse_bound (π b 0).coe_nonneg).2⟩
  ht := left_mem_Icc.mpr zero_le_one
  wt _ := left_mem_Icc.mpr zero_le_one
  bound _ := le_rfl
  full h := (lt_irrefl _ h).elim
  large h := (lt_irrefl _ h).elim
  pair h := (lt_irrefl _ h).elim

variable [MetrizableSpace B] [SecondCountableTopology B]

/-- The lower tip over a parameter. -/
def tip (b : B) : X π := place (tipRaw π b)

@[simp] theorem radius_tip (b : B) : radius (tip π b) = 1 / (1 + (π b 0 : ℝ)) :=
  radius_place _

@[simp] theorem height_tip (b : B) : height (tip π b) = 0 :=
  height_place _ (inverse_bound (π b 0).coe_nonneg).1

@[simp] theorem base_tip (b : B) : base (tip π b) = b :=
  base_place _ (inverse_bound (π b 0).coe_nonneg).1 zero_lt_one

variable [Nonempty B]

theorem tip_ne_apex (b : B) : tip π b ≠ apex π := by
  rw [← radius_pos_iff, radius_tip]
  exact (inverse_bound (π b 0).coe_nonneg).1

theorem continuous_tip : Continuous (tip π) := by
  refine continuous_iff_continuousAt.mpr fun b ↦
    continuousAt_place (f := tipRaw π) ?_ (fun _ ↦ continuousAt_const)
      (fun _ _ ↦ continuousAt_id) (fun _ h ↦ (lt_irrefl _ h).elim)
  change ContinuousAt (fun b ↦ 1 / (1 + (π b 0 : ℝ))) b
  exact continuousAt_const.div (continuousAt_const.add
    (NNReal.continuous_coe.continuousAt.comp
      ((continuous_apply 0).continuousAt.comp π.continuous.continuousAt))) (by
        change (1 : ℝ) + (π b 0 : ℝ) ≠ 0
        positivity)

variable {π}

omit [Nonempty B] in
theorem active_height (x : X π) {i : ℕ} (hi : 0 < weight i x) :
    0 < height x ∧ height x < 1 ∧ 0 < (raw x).w i := by
  have hh := amp_pos.mp (pos_of_mul_pos_left hi ((raw x).wt i).1)
  exact ⟨hh.1, hh.2, pos_of_mul_pos_right hi (amp_bounds (height_mem x)).1⟩

theorem active_large (x : X π) (_hx : x ≠ apex π) {i : ℕ} (hi : 0 < weight i x) :
    (π (base x) 0 : ℝ) < i := by
  obtain ⟨h, h', h''⟩ := active_height x hi
  exact ((raw x).large h h' i h'').1

theorem active_pair (x : X π) (_hx : x ≠ apex π) {i j : ℕ} (hij : i < j)
    (hi : 0 < weight i x) (hj : 0 < weight j x) : (π (base x) i : ℝ) < j := by
  obtain ⟨h, h', h''⟩ := active_height x hi
  exact (raw x).pair h h' i j hij h'' (active_height x hj).2.2

theorem exists_weight (x : X π) (_hx : x ≠ apex π) (h : height x = 1 / 2) :
    ∃ i, weight i x = 1 := by
  obtain ⟨i, hi⟩ := (raw x).full (show 0 < height x by rw [h]; norm_num)
    (show height x < 1 by rw [h]; norm_num)
  exact ⟨i, by rw [weight, h, amp_half, hi, one_mul]⟩

omit [Nonempty B] in
theorem active_bound (x : X π) {i : ℕ} (hi : 0 < weight i x) :
    radius x * i ≤ 1 := by
  obtain ⟨h, h', h''⟩ := active_height x hi
  have hr := ((raw x).large h h' i h'').2
  apply le_trans _ ((le_div_iff₀ (by positivity)).mp hr)
  exact mul_le_mul_of_nonneg_left (by linarith [(π (raw x).b i).coe_nonneg]) (radius_mem x).1

/-- Locally only finitely many labels can occur at positive radius. -/
theorem locally_finite (x : X π) (hx : x ≠ apex π) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ i ≥ N, weight i y = 0 := by
  have hr := (radius_pos_iff x).mpr hx
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / (radius x / 2))
  have hN' := (div_lt_iff₀ (half_pos hr)).mp hN
  refine ⟨N, ?_⟩
  filter_upwards [(continuous_radius π).continuousAt.eventually (lt_mem_nhds (half_lt_self hr))]
    with y hy
  intro i hi
  by_contra h
  have hp := active_bound y ((weight_mem i y).1.lt_of_ne (Ne.symm h))
  have he : (N : ℝ) * (radius x / 2) ≤ i * radius y :=
    mul_le_mul (Nat.cast_le.mpr hi) (le_of_lt hy) (half_pos hr).le (by positivity)
  rw [mul_comm] at hp
  exact (hN'.trans_le (he.trans hp)).false

end TopologyByExample.GateSpace
