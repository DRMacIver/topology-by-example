/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Bond

/-!
# Continuous lifts along the edges of the Ingram word

The preimage of a radial parametrization on any of the designated edges has a continuous
parametrization by the same parameter. The final edge is allowed to stop anywhere in the
outer half of its leg.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

variable {n : ℕ} {v : ℝ}

/-- Inverse to the scaled parameter, including the change of slope on the last edge. -/
def unscale (n : ℕ) (s : ℝ) : ℝ := max (s / slope n) (s - (2 * (n : ℝ) + 1))

@[fun_prop] theorem continuous_unscale (n : ℕ) : Continuous (unscale n) := by
  unfold unscale
  fun_prop

@[simp] theorem scale_unscale (n : ℕ) (s : ℝ) : scale n (unscale n s) = s := by
  have hp := slope_pos n
  refine le_antisymm ?_ (le_min ((div_le_iff₀' hp).mp (le_max_left _ _))
    (sub_le_iff_le_add.mp (le_max_right _ _)))
  unfold unscale
  rcases le_total (s / slope n) (s - (2 * (n : ℝ) + 1)) with h | h
  · rw [max_eq_right h]
    exact (min_le_right _ _).trans (sub_add_cancel _ _).le
  · rw [max_eq_left h]
    exact (min_le_left _ _).trans (mul_div_cancel₀ _ hp.ne').le

@[simp] theorem unscale_scale (n : ℕ) (r : ℝ) : unscale n (scale n r) = r :=
  (scale_strictMono n).injective (scale_unscale _ _)

theorem unscale_mem {s b : ℝ} (hs : s ∈ Icc 0 (scale n b)) :
    unscale n s ∈ Icc 0 b := by
  rw [mem_Icc, ← (scale_strictMono n).le_iff_le (a := 0),
    ← (scale_strictMono n).le_iff_le (b := b)]
  simpa only [scale_zero, scale_unscale] using (show 0 ≤ s ∧ s ≤ scale n b from hs)

/-- A parametrization of the portion of input leg `i` from radius `s` to radius `t`,
traversing the output leg `j` at constant speed from the origin to radius `1+w`. -/
def Lift (i j : Fin (n + 1)) (s t v w : ℝ) : Prop :=
  ∃ f : unitInterval → ℝ, Continuous f ∧ f 0 = s ∧ f 1 = t ∧
    (∀ u, f u ∈ Icc 0 (1 + v)) ∧ ∀ u, bond (leg i (f u)) = leg j (u.val * (1 + w))

theorem lift_of_scaled {i j : Fin (n + 1)} {s t w : ℝ} (hv : v ∈ Icc 0 1)
    (g : unitInterval → ℝ) (hg : Continuous g)
    (h₀ : g 0 = scale n s) (h₁ : g 1 = scale n t)
    (hm : ∀ u, g u ∈ Icc 0 (scale n (1 + v)))
    (he : ∀ u, trace i (g u) = leg j (u.val * (1 + w))) : Lift i j s t v w := by
  refine ⟨fun u ↦ unscale n (g u), (continuous_unscale n).comp hg, by simp [h₀],
    by simp [h₁], fun u ↦ unscale_mem (hm u), fun u ↦ ?_⟩
  have h := unscale_mem (hm u)
  rw [bond_leg i ⟨h.1, by linarith [h.2, hv.2]⟩, scale_unscale, he]

theorem lift_first (i : Fin (n + 1)) (hv : v ∈ Icc 0 1) :
    Lift i 0 (cut n 1) 0 v 1 := by
  refine lift_of_scaled hv (fun u ↦ 1 - u.val) (by fun_prop) ?_ ?_ ?_ ?_
  · rw [scale_cut n 1 (by omega)]
    simp
  · simp
  · intro u
    rw [scale_outer n (by linarith [hv.1])]
    have hn : 0 ≤ (n : ℝ) := by positivity
    exact ⟨by linarith [u.property.2], by linarith [u.property.1, hv.1]⟩
  · intro u
    rw [trace_first i (by linarith [u.property.1])]
    congr 1
    ring

theorem lift_left (i q : Fin (n + 1)) (hq : q ≠ 0) (hv : v ∈ Icc 0 1) :
    Lift i q (cut n (2 * q.val - 1)) (cut n (2 * q.val)) v (1 - (i.val : ℝ) / n) := by
  have hp := one_le_index hq
  have hp' : 1 ≤ q.val := Nat.one_le_iff_ne_zero.mpr (fun e ↦ hq (Fin.ext e))
  refine lift_of_scaled hv (fun u ↦ 2 * (q.val : ℝ) - 1 + u.val) (by fun_prop) ?_ ?_ ?_ ?_
  · rw [scale_cut n _ (by omega), Nat.cast_sub (by omega)]
    simp
  · rw [scale_cut n _ (by omega)]
    push_cast
    simp
  · intro u
    rw [scale_outer n (by linarith [hv.1])]
    exact ⟨by linarith [u.property.1], by linarith [index_le q, hv.1, u.property.2]⟩
  · intro u
    rw [trace_middle i hq (by linarith [u.property.1]) (by linarith [u.property.2]),
      abs_of_nonpos (by linarith [u.property.2])]
    congr 1
    unfold peak
    ring

theorem lift_right (i q : Fin (n + 1)) (hq : q ≠ 0) (hv : v ∈ Icc 0 1) :
    Lift i q (cut n (2 * q.val + 1)) (cut n (2 * q.val)) v (1 - (i.val : ℝ) / n) := by
  have hp := one_le_index hq
  refine lift_of_scaled hv (fun u ↦ 2 * (q.val : ℝ) + 1 - u.val) (by fun_prop) ?_ ?_ ?_ ?_
  · rw [scale_cut n _ (by omega)]
    simp
  · rw [scale_cut n _ (by omega)]
    simp
  · intro u
    rw [scale_outer n (by linarith [hv.1])]
    exact ⟨by linarith [u.property.2], by linarith [index_le q, hv.1, u.property.1]⟩
  · intro u
    rw [trace_middle i hq (by linarith [u.property.2]) (by linarith [u.property.1]),
      abs_of_nonneg (by linarith [u.property.2])]
    congr 1
    unfold peak
    ring

theorem lift_last (i : Fin (n + 1)) (hv : v ∈ Icc 0 1) :
    Lift i 0 (cut n (2 * n + 1)) (1 + v) v v := by
  have hv' : 0 ≤ 1 + v := by linarith [hv.1]
  refine lift_of_scaled hv (fun u ↦ u.val * (1 + v) + (2 * (n : ℝ) + 1))
    (by fun_prop) ?_ ?_ ?_ ?_
  · rw [scale_cut n _ (by omega)]
    simp
  · rw [scale_outer n (by linarith [hv.1])]
    simp
  · intro u
    rw [scale_outer n (by linarith [hv.1])]
    exact ⟨add_nonneg (mul_nonneg u.property.1 hv') (by positivity),
      add_le_add_left (mul_le_of_le_one_left hv' u.property.2) _⟩
  · intro u
    rw [trace_last i (le_add_of_nonneg_left (mul_nonneg u.property.1 hv')), add_sub_cancel_right]

end TopologyByExample.OdSpace
