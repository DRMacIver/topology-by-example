/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Motion
import Mathlib.Tactic

/-!
# Quantitative shrinking under suspension

Within each latitude apply the base-space perturbation at a rate that pays for the latitude's
possible increase in radius. A sufficiently small horizontal weight keeps the cost of all such
angular changes below the allowance in the vertical motion estimate.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)}

private theorem horizontal_same (l : ℝ) (hl : 0 ≤ l) (s : I) (x y : J → ℝ) :
    dist (horizontal l s x) (horizontal l s y) = l * radius s * dist x y := by
  simpa only [dist_lift, sub_self, abs_zero, zero_add] using same_height l hl s x y

omit [Nonempty J] in
private theorem base_dist_le (hS : BoundedCoords S) (u v : S) : dist u v ≤ 2 := by
  change dist u.val v.val ≤ 2
  apply (dist_pi_le_iff (by norm_num)).2
  intro j
  change |u.val j - v.val j| ≤ 2
  rw [abs_le]
  obtain ⟨hu₁, hu₂⟩ := abs_le.mp (hS _ u.property j)
  obtain ⟨hv₁, hv₂⟩ := abs_le.mp (hS _ v.property j)
  constructor <;> linarith

private theorem speed_cost {C l v : ℝ} (hC : 0 ≤ C) (hl : 0 < l)
    (hl' : l * (C + 1) ≤ 1 / 128) (hv : 8 * (C + 1) ≤ v) :
    4 * l * v + C * (1 + 8 * l * v) ≤ v / 2 := by
  have hv' : 0 ≤ v := by linarith
  nlinarith [mul_le_mul_of_nonneg_right hl' hv', mul_nonneg hl.le hv']

variable {a : Type} [Finite a] [Nonempty a]

private theorem move_one_group (hS : BoundedCoords S) {C l D : ℝ} (hC : 0 ≤ C)
    (hg : Shrinks S C) (hl : 0 < l) (hl' : l * (C + 1) ≤ 1 / 128) (hD : 0 < D)
    (s : I) (w : ℝ) (hw : 0 ≤ w) (hwt : s = 1 → w = 0)
    (hslow : s ≠ 1 → 8 * (C + 1) ≤ w) (u : a → S)
    (hd : ∀ i j, dist (liftPoint l s (u i).val) (liftPoint l s (u j).val) ≤ D) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
      (∀ i, dist (horizontal l (advance s w h) (y i).val) (horizontal l s (u i).val)
        ≤ w * h / 2) ∧
      ∀ i j, dist (liftPoint l (advance s w h) (y i).val)
        (liftPoint l (advance s w h) (y j).val) ≤ D - h := by
  classical
  let _ := Fintype.ofFinite a
  have hl0 : l ≤ 1 / 128 := by nlinarith [mul_nonneg hl.le hC]
  have he := advance_eq s hw hwt
  have ha : ∀ᶠ h in 𝓝[>] (0 : ℝ), |(advance s w h : ℝ) - s| = 4 * w * h := by
    filter_upwards [he, self_mem_nhdsWithin] with h e hh
    rw [e, add_sub_cancel_left, abs_of_nonneg (mul_nonneg (by linarith) (show 0 < h from hh).le)]
  by_cases hr : radius s = 0
  · have hc : ∀ᶠ h in 𝓝[>] (0 : ℝ), (8 * l * w + 1) * h < D := by
      apply mem_nhdsWithin_of_mem_nhds
      apply (isOpen_lt (by fun_prop) continuous_const).mem_nhds
      simpa using hD
    filter_upwards [ha, hc, self_mem_nhdsWithin] with h h1 h2 hh
    have wh : 0 ≤ w * h := mul_nonneg hw (show 0 < h from hh).le
    refine ⟨u, fun i ↦ ?_, fun i j ↦ ?_⟩
    · apply (horizontal_height hl.le hS _ _ (u i)).trans
      rw [h1]
      nlinarith [mul_le_mul_of_nonneg_right hl0 wh]
    · have hrad := radius_lipschitz (advance s w h) s
      rw [hr, sub_zero, abs_of_nonneg (radius_nonneg _), h1] at hrad
      rw [same_height l hl.le]
      have hb := mul_le_mul_of_nonneg_left (base_dist_le hS (u i) (u j))
        (mul_nonneg hl.le (radius_nonneg (advance s w h)))
      change l * radius (advance s w h) * dist (u i).val (u j).val ≤ D - h
      change l * radius (advance s w h) * dist (u i).val (u j).val ≤ _ at hb
      nlinarith [mul_le_mul_of_nonneg_left hrad hl.le]
  have hr' : 0 < radius s := (radius_nonneg s).lt_of_ne' hr
  have htop : s ≠ 1 := fun h ↦ hr (by simp [h, radius])
  let c := l * radius s
  have hcoef : 0 < c := mul_pos hl hr'
  let k := (1 + 8 * l * w) / c
  have hk : 0 < k := div_pos (by positivity) hcoef
  have hck : c * k = 1 + 8 * l * w := by dsimp [k]; field_simp
  have hd' (i j : a) : dist (u i) (u j) ≤ D / c := by
    apply (le_div_iff₀ hcoef).2
    rw [mul_comm]
    change l * radius s * dist (u i).val (u j).val ≤ D
    rw [← same_height l hl.le]
    exact hd i j
  have ht := eventually_nhdsGT_zero_mul_left hk (hg a u (D / c) (div_pos hD hcoef) hd')
  filter_upwards [ht, ha, self_mem_nhdsWithin] with h hres hmove hh
  obtain ⟨y, hy, hdiam⟩ := hres
  have hh' : 0 ≤ h := (show 0 < h from hh).le
  refine ⟨y, fun i ↦ ?_, fun i j ↦ ?_⟩
  · have hb := dist_triangle (horizontal l (advance s w h) (y i).val)
      (horizontal l s (y i).val) (horizontal l s (u i).val)
    rw [horizontal_same l hl.le] at hb
    have h₁ := horizontal_height hl.le hS (advance s w h) s (y i)
    rw [hmove] at h₁
    have h₂ := mul_le_mul_of_nonneg_left (hy i) hcoef.le
    change c * dist (y i).val (u i).val ≤ _ at h₂
    change _ ≤ _ + c * dist (y i).val (u i).val at hb
    have hprod : c * (C * (k * h)) = C * (1 + 8 * l * w) * h := by rw [← hck]; ring
    rw [hprod] at h₂
    nlinarith [mul_le_mul_of_nonneg_right (speed_cost hC hl hl' (hslow htop)) hh']
  · have hold := mul_le_mul_of_nonneg_left (hdiam i j) hcoef.le
    rw [mul_sub, mul_div_cancel₀ _ hcoef.ne', ← mul_assoc, hck] at hold
    have hrad := (le_abs_self _).trans (radius_lipschitz (advance s w h) s)
    rw [hmove] at hrad
    have hnew : l * (radius (advance s w h) - radius s) * dist (y i) (y j) ≤
        8 * l * w * h := by
      have h₁ := mul_le_mul_of_nonneg_left hrad hl.le
      have h₂ := mul_le_mul_of_nonneg_right h₁ (dist_nonneg (x := y i) (y := y j))
      have h₃ := mul_le_mul_of_nonneg_left (base_dist_le hS (y i) (y j))
        (show 0 ≤ l * (4 * w * h) by positivity)
      linarith
    rw [same_height l hl.le]
    change l * radius (advance s w h) * dist (y i) (y j) ≤ _
    dsimp only [c] at hold
    linarith

/-- A sufficiently small horizontal weight preserves the quantitative shrinking property. -/
theorem shrinks_susp {C l : ℝ} (hC : 0 ≤ C) (hS : BoundedCoords S)
    (hg : Shrinks S C) (hl : 0 < l) (hl' : l * (C + 1) ≤ 1 / 128) :
    Shrinks (susp l S) (motionBound J (8 * (C + 1))) := by
  classical
  intro a _ _ p D hD hd
  choose t u hu he using fun i : a ↦ (p i).property
  let x (i : a) : S := ⟨u i, hu i⟩
  have hd' (i j : a) : dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D := by
    simpa only [← he, x, Subtype.dist_eq] using hd i j
  change ∀ᶠ h in _, ∃ q : a → susp l S, (∀ i, dist (q i).val (p i).val ≤ _) ∧ _
  simp_rw [he]
  apply shrink_by_motion (by linarith : 1 ≤ 8 * (C + 1)) t x D hd'
  intro v hv1 hv hslow
  have hg' (s : range t) : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
      (∀ i, t i = s.val → dist (horizontal l (advance s.val (v s.val) h) (y i).val)
        (horizontal l s.val (x i).val) ≤ v s.val * h / 2) ∧
      ∀ i j, t i = s.val → t j = s.val → dist (liftPoint l (advance s.val (v s.val) h) (y i).val)
        (liftPoint l (advance s.val (v s.val) h) (y j).val) ≤ D - h := by
    obtain ⟨k, hk⟩ := s.property
    let idx (i : a) := if t i = s.val then i else k
    have hs (i : a) : t (idx i) = s.val := by dsimp [idx]; split <;> assumption
    have hd'' (i j : a) := hd' (idx i) (idx j)
    simp_rw [hs] at hd''
    filter_upwards [move_one_group hS hC hg hl hl' hD s.val (v s.val) (hv _)
      (fun h ↦ h ▸ hv1) (hslow _) (fun i ↦ x (idx i)) hd''] with h hh
    rcases hh with ⟨y, hy, heq⟩
    exact ⟨y, fun i hi ↦ by simpa [idx, hi] using hy i, fun i j _ _ ↦ heq i j⟩
  filter_upwards [Filter.eventually_all.mpr hg'] with h hh
  choose g hmove hdiam using hh
  let s (i : a) : range t := ⟨t i, mem_range_self _⟩
  refine ⟨fun i ↦ g (s i) i, fun i ↦ hmove (s i) i rfl, fun i j hij _ ↦ ?_⟩
  have hij' : s j = s i := Subtype.ext hij.symm
  dsimp only
  rw [hij', ← hij]
  exact hdiam (s i) i j rfl hij.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
