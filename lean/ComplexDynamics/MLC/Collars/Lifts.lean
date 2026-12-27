/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Scale

@[expose] public section

/-! # Collars, Lifts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open MLC.Moving (Based Motion Slodkowski dD)

/-! ## Section 17.3: chains of disks and their lifts -/

/-- one step of a chain: a disk without points of the complement of `Y` lifts, and by Schwarz's lemma the lifts of its center and of a
point at an eighth of the radius are at hyperbolic distance at most `1`. `l` is a logarithm of `ϖ - w₀`. -/
lemma step_lift {Y : Set ℂ} {α : ℂ} {ϖ l : ℂ → ℂ} (B : Based Y α ϖ) {w₀ : ℂ} (hw₀ : w₀ ∉ Y) (hl : ContinuousOn l (ball 0 1))
    (hle : ∀ v ∈ ball (0 : ℂ) 1, exp (l v) = (ϖ v - w₀) / (ϖ 0 - w₀)) {v z' : ℂ} (hv : ‖v‖ < 1)
    (h : ∀ w ∉ Y, 8 * ‖z' - ϖ v‖ ≤ ‖w - ϖ v‖) :
    ∃ v', ‖v'‖ < 1 ∧ ϖ v' = z' ∧ dD v' v ≤ 1 ∧ l v' - l v = log ((z' - w₀) / (ϖ v - w₀)) := by
  have hv' : v ∈ ball (0 : ℂ) 1 := by simpa using hv
  have hne : ∀ x ∈ Y, x - w₀ ≠ 0 := fun x hx h0 => hw₀ (sub_eq_zero.1 h0 ▸ hx)
  have hvY := B.maps v hv'
  rcases eq_or_ne z' (ϖ v) with rfl | hz
  · exact ⟨v, hv, rfl, by rw [Moving.dD_self]; exact zero_le_one, by rw [sub_self, div_self (hne _ hvY), log_one]⟩
  set z := ϖ v
  set r := 8 * ‖z' - z‖
  have hr : 0 < r := by have := norm_pos_iff.2 (sub_ne_zero.2 hz); positivity
  have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hgY : ∀ t ∈ ball (0 : ℂ) 1, z + r * t ∈ Y := fun t ht => by
    by_contra hcon
    have h1 := h _ hcon
    rw [add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg hr.le] at h1
    rw [mem_ball_zero_iff] at ht
    nlinarith
  obtain ⟨F, h1, h2, h3, h4⟩ := B.lift isOpen_ball (convex_ball (0 : ℂ) 1) (g := fun t : ℂ => z + r * t) (by fun_prop) hgY
    (Moving.zero_D) hv' (by simp [z])
  have hFd : DifferentiableOn ℂ F (ball 0 1) := Moving.hol_of_comp isOpen_ball h1 (q := ϖ) (g := fun t : ℂ => z + r * t) (by fun_prop)
    (fun t ht => ⟨_, B.deriv_ne (h2 t ht), B.hasDerivAt (h2 t ht)⟩) h3
  have hFm : ∀ t : ℂ, ‖t‖ < 1 → ‖F t‖ < 1 := fun t ht => by simpa using h2 t (by simpa using ht)
  set t₀ := (z' - z) / r
  have ht₀ : ‖t₀‖ = 1 / 8 := by
    simp only [t₀]; rw [norm_div, norm_real, Real.norm_of_nonneg hr.le]; simp only [r]
    have := norm_pos_iff.2 (sub_ne_zero.2 hz); field_simp
  have ht₀' : t₀ ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff, ht₀]; norm_num
  have ez : z + r * t₀ = z' := by simp only [t₀]; field_simp; ring
  refine ⟨F t₀, hFm _ (by simpa using ht₀'), by rw [h3 _ ht₀', ez], ?_, ?_⟩
  · have h5 := Moving.dD_pick hFd hFm (u := t₀) (v := 0) (by simpa using ht₀') (by simp)
    rw [h4] at h5
    refine h5.trans ?_
    rw [Moving.dD_zero, Pick.E, ht₀, Real.log_le_iff_le_exp (by norm_num)]
    have := Real.add_one_le_exp (1 : ℝ)
    norm_num at this ⊢; linarith
  · have hwr : r ≤ ‖w₀ - z‖ := h _ hw₀
    have hz0 : z - w₀ ≠ 0 := hne _ hvY
    have hslit : ∀ t ∈ ball (0 : ℂ) 1, (z + r * t - w₀) / (z - w₀) ∈ slitPlane := fun t ht => by
      have e : (z + r * t - w₀) / (z - w₀) = 1 + r * t / (z - w₀) := by field_simp; ring
      rw [e]
      refine mem_slitPlane_of_norm_lt_one ?_
      rw [norm_div, norm_mul, norm_real, Real.norm_of_nonneg hr.le, norm_sub_rev z, div_lt_one (hr.trans_le hwr)]
      rw [mem_ball_zero_iff] at ht; nlinarith
    have hc : ContinuousOn (fun t => l (F t) - l v - log ((z + r * t - w₀) / (z - w₀))) (ball 0 1) := by
      refine ((hl.comp h1 h2).sub continuousOn_const).sub (ContinuousOn.clog ?_ hslit)
      fun_prop
    have hexp : ∀ t ∈ ball (0 : ℂ) 1, exp (l (F t) - l v - log ((z + r * t - w₀) / (z - w₀))) = 1 := fun t ht => by
      have h00 := hne _ (B.maps 0 Moving.zero_D)
      have h01 := hne _ (hgY t ht)
      rw [exp_sub, exp_sub, exp_log (slitPlane_ne_zero (hslit t ht)), hle _ (h2 t ht), hle _ hv', h3 t ht]
      field_simp
      exact div_self hz0
    have h6 := MLC.Harnack.const_of_exp_eq_one (convex_ball (0 : ℂ) 1).isPreconnected hc hexp ht₀' Moving.zero_D
    simp only [h4, mul_zero, add_zero, div_self hz0, log_one, sub_self, ez] at h6
    exact sub_eq_zero.1 h6

/-- the lift of a chain of `N` steps -/
lemma chain_lift {Y : Set ℂ} {α : ℂ} {ϖ l : ℂ → ℂ} (B : Based Y α ϖ) {w₀ : ℂ} (hw₀ : w₀ ∉ Y) (hl : ContinuousOn l (ball 0 1))
    (hle : ∀ v ∈ ball (0 : ℂ) 1, exp (l v) = (ϖ v - w₀) / (ϖ 0 - w₀)) {z : ℕ → ℂ} {u : ℂ} (hu : ‖u‖ < 1) (h0 : ϖ u = z 0) (N : ℕ)
    (h : ∀ m < N, ∀ w ∉ Y, 8 * ‖z (m + 1) - z m‖ ≤ ‖w - z m‖) :
    ∃ v, ‖v‖ < 1 ∧ ϖ v = z N ∧ dD v u ≤ N ∧ l v - l u = ∑ m ∈ Finset.range N, log ((z (m + 1) - w₀) / (z m - w₀)) := by
  induction N with
  | zero => exact ⟨u, hu, h0, by simp, by simp⟩
  | succ N ih =>
    obtain ⟨v, h1, h2, h3, h4⟩ := ih fun m hm => h m (by omega)
    obtain ⟨v', h5, h6, h7, h8⟩ := step_lift B hw₀ hl hle h1 (z' := z (N + 1)) (by rw [h2]; exact h N (by omega))
    refine ⟨v', h5, h6, ?_, ?_⟩
    · have := Moving.dD_tri h5 h1 hu; push_cast; linarith
    · rw [Finset.sum_range_succ, ← h4, ← h2, ← h8]; ring

/-- Schottky's theorem on the disk, along the segment `[0, μ₁]` -/
lemma Cyc.along_disk (hS : Schottky) (K : ℝ) {μ₁ : ℝ} (hμ₁ : μ₁ < 1) : ∃ S : ℝ, ∀ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) →
    (∀ z ∈ ball (0 : ℂ) 1, g z ≠ 0 ∧ g z ≠ 1) → ∀ μ ∈ Icc 0 μ₁, ‖g μ‖ ≤ K → ∀ ν ∈ Icc 0 μ₁, ‖g ν‖ ≤ S := by
  obtain ⟨S, H⟩ := Cyc.along' hS K (1 - μ₁) 1 (by linarith)
  refine ⟨S, fun g hg h01 μ hμ hgμ ν hν => H g μ ν ?_ (fun x hx => ?_) hgμ⟩
  · rw [← ofReal_sub, norm_real, Real.norm_eq_abs, abs_le]; constructor <;> linarith [hμ.1, hμ.2, hν.1, hν.2]
  · have hx1 : ‖x‖ ≤ μ₁ := by
      have := (convex_closedBall (0 : ℂ) μ₁).segment_subset (x := μ) (y := ν)
        (by rw [mem_closedBall_zero_iff, norm_real, Real.norm_of_nonneg hμ.1]; exact hμ.2)
        (by rw [mem_closedBall_zero_iff, norm_real, Real.norm_of_nonneg hν.1]; exact hν.2) hx
      simpa using this
    have hsub : ball x (1 - μ₁) ⊆ ball 0 1 := fun z hz => by
      rw [mem_ball_iff_norm] at hz; rw [mem_ball_zero_iff]
      have := norm_add_le (z - x) x; rw [sub_add_cancel] at this; linarith
    exact ⟨hg.mono hsub, fun z hz => h01 z (hsub hz)⟩

/-- Schottky's theorem backwards: a function on the disk without the values `0` and `1` that is small at one point of `[0, μ₁]` is
small on `[0, μ₁]`. -/
lemma schottky_small (hS : Schottky) {μ₁ ε' : ℝ} (hμ₁ : μ₁ < 1) (hε' : 0 < ε') : ∃ ε > 0, ∀ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) →
    (∀ z ∈ ball (0 : ℂ) 1, g z ≠ 0 ∧ g z ≠ 1) → ∀ μ ∈ Icc 0 μ₁, ‖g μ‖ ≤ ε → ∀ ν ∈ Icc 0 μ₁, ‖g ν‖ ≤ ε' := by
  obtain ⟨S, H⟩ := Cyc.along_disk hS (1 / ε') hμ₁
  refine ⟨1 / (|S| + 2), by positivity, fun g hg h01 μ hμ hgμ ν hν => ?_⟩
  by_contra hcon
  push Not at hcon
  have hball : ∀ ν ∈ Icc (0 : ℝ) μ₁, ((ν : ℝ) : ℂ) ∈ ball (0 : ℂ) 1 := fun ν hν => by
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg hν.1]; linarith [hν.2]
  have h1 := H (fun z => (g z)⁻¹) (hg.inv fun z hz => (h01 z hz).1) (fun z hz => ⟨inv_ne_zero (h01 z hz).1, fun h =>
    (h01 z hz).2 (inv_eq_one.1 h)⟩) ν hν (by rw [norm_inv, one_div]; exact inv_anti₀ hε' hcon.le) μ hμ
  have h2 : 0 < ‖g μ‖ := norm_pos_iff.2 (h01 _ (hball μ hμ)).1
  rw [norm_inv, inv_le_comm₀ h2 (by
    have : 0 < ‖g μ‖⁻¹ := inv_pos.2 h2
    linarith)] at h1
  have h3 : 0 < S := by
    by_contra h; push Not at h
    have : S⁻¹ ≤ 0 := inv_nonpos.2 h
    have h4 : ‖g μ‖⁻¹ ≤ S := by
      have := H (fun z => (g z)⁻¹) (hg.inv fun z hz => (h01 z hz).1) (fun z hz => ⟨inv_ne_zero (h01 z hz).1, fun h =>
        (h01 z hz).2 (inv_eq_one.1 h)⟩) ν hν (by rw [norm_inv, one_div]; exact inv_anti₀ hε' hcon.le) μ hμ
      rwa [norm_inv] at this
    linarith [inv_pos.2 h2]
  have h4 : 1 / (|S| + 2) < S⁻¹ := by
    rw [one_div]; exact inv_strictAnti₀ h3 (by linarith [le_abs_self S])
  linarith

end MLC.Near
