/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.RealOrbit

@[expose] public section

/-! # Visits, Initial Bounds

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## The setting -/

/-- A satellite component near its root: the cycle `W` of `Cyc` (Section 15), with the multiplier chart through
`μ = 1` and the critical orbit. `Λ` is absolute (`e^Λ = 2 c_W ≤ c_*` in the paper), and so is `C`. The fields:
* `ψ`, `ψ_diff`, `c_eq`: the chart `ψ_H` is holomorphic on a disk of absolute radius about `1`, NEW
  [Jas26b, Theorem 2.1];
* `c_le`: [Jas26b, Lemma 4.1], last line;
* `cor_4_2a`: NEW [Jas26b, Corollary 4.2(a)] with `e^Λ ≤ c_*`; it includes the root `μ = 1`;
* `lemma_5_1a`: [Jas26b, Lemma 5.1(a)] for real multipliers `μ = 1 - e^t`, and the choice of the label `w_0` on the
  line `Im s = π` (Section 15.1: `w_0` lies in the immediate basin of `0`). `φ` is the inverse of `b_0`, and `κ`, `a`
  are the parameters of the Blaschke product. ACCEPTED content (Riemann map of the basin; textbook). -/
structure Sat (C Λ : ℝ) extends Cyc C Λ where
  ψ : ℂ → ℂ
  ψ_diff : DifferentiableOn ℂ ψ (ball 1 (Real.exp Λ))
  c_eq : ∀ s : ℂ, s.re < Λ → c s = ψ (1 + exp s)
  c_le : ∀ μ ∈ ball (1 : ℂ) (Real.exp Λ), ‖ψ μ‖ ≤ 3
  cor_4_2a : ∀ N : ℕ, 1 ≤ N → ∀ μ : ℂ, N * ‖μ - 1‖ < Real.exp Λ →
    InjOn (fun l : ℕ => (f (ψ μ))^[l] 0) (Iic (N * n)) ∧
      ∀ g, Crossing.IsGreen (ψ μ) g → g < (2 : ℝ) ^ (-(N * n : ℝ))
  lemma_5_1a : ∀ t : ℝ, t < Λ → t < 0 → ∃ (φ : ℂ → ℂ) (κ a : ℂ), DifferentiableOn ℂ φ (ball 0 1) ∧
    InjOn φ (ball 0 1) ∧ φ 0 = w 0 (t + π * I) ∧ 0 ∈ φ '' ball 0 1 ∧ ‖κ‖ = 1 ∧ κ * a = -(1 + exp (t + π * I)) ∧
    κ * ((1 - a) / (1 - starRingEnd ℂ a)) = 1 ∧
    ∀ b ∈ ball (0 : ℂ) 1, (f (c (t + π * I)))^[n] (φ b) = φ (κ * b * ((b - a) / (1 - starRingEnd ℂ a * b)))

/-- The visit `u_{j,i} = z_{jn+i}` in the directed coordinate at `w_i`; `s = log(μ - 1)`. -/
noncomputable def vis {C Λ : ℝ} (Z : Cyc C Λ) (j i : ℕ) (s : ℂ) : ℂ :=
  ((f (Z.c s))^[j * Z.n + i] 0 - Z.w i s) / Z.δ i s

section
variable {C Λ : ℝ}

lemma vis_phase {Z : Cyc C Λ} {s : ℂ} (hs : s.re < Λ) (j i : ℕ) : vis Z j i s = Z.ret 0 i s (vis Z j 0 s) := by
  have h0 := Cyc.δ_ne (Z := Z) hs 0
  rw [vis, Cyc.ret, vis]
  simp only [Nat.cast_zero, add_zero, zero_add]
  rw [mul_div_cancel₀ _ h0, add_sub_cancel, ← Function.iterate_add_apply, add_comm i]

lemma vis_succ {Z : Cyc C Λ} {s : ℂ} (hs : s.re < Λ) (j : ℕ) : vis Z (j + 1) 0 s = Z.ret 0 Z.n s (vis Z j 0 s) := by
  have h0 := Cyc.δ_ne (Z := Z) hs 0
  rw [Cyc.ret_n, vis, vis]
  simp only [Nat.cast_zero, add_zero]
  rw [mul_div_cancel₀ _ h0, add_sub_cancel, ← Function.iterate_add_apply]; congr 4; ring

lemma vis_iter {Z : Cyc C Λ} {s : ℂ} (hs : s.re < Λ) (j m : ℕ) :
    vis Z (j + m) 0 s = (Z.ret 0 Z.n s)^[m] (vis Z j 0 s) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', ← ih, ← vis_succ hs]; rfl

/-! ## Lemma 16.2 -/

lemma Bl_mem {ρ : ℝ} (hρ : ρ < 1) (hρ0 : 0 < ρ) {y : ℂ} (hy : y ∈ ball (0 : ℂ) 1) :
    Bl ρ y ∈ ball (0 : ℂ) 1 ∧ 1 - (ρ : ℂ) * y ≠ 0 := by
  rw [mem_ball_zero_iff] at hy
  have h1 : ‖y‖ ^ 2 < 1 := by nlinarith [norm_nonneg y]
  have hne : 1 - (ρ : ℂ) * y ≠ 0 := fun h => by
    have h2 : (ρ : ℂ) * y = 1 := by linear_combination -h
    have h3 := congrArg norm h2
    rw [norm_mul, norm_real, Real.norm_of_nonneg hρ0.le, norm_one] at h3
    nlinarith [norm_nonneg y]
  refine ⟨?_, hne⟩
  have h2 : ‖(ρ : ℂ) - y‖ ^ 2 < ‖1 - (ρ : ℂ) * y‖ ^ 2 := by
    rw [← normSq_eq_norm_sq] at h1 ⊢
    rw [← normSq_eq_norm_sq]
    simp only [normSq_apply, sub_re, sub_im, ofReal_re, ofReal_im, mul_re, mul_im, one_re, one_im] at h1 ⊢
    nlinarith [mul_pos (by nlinarith : 0 < 1 - ρ ^ 2) (by linarith : 0 < 1 - (y.re * y.re + y.im * y.im))]
  have h3 := lt_of_pow_lt_pow_left₀ 2 (norm_nonneg _) h2
  rw [mem_ball_zero_iff, Bl, norm_div, norm_mul, div_lt_one (norm_pos_iff.2 hne)]
  calc _ ≤ 1 * ‖(ρ : ℂ) - y‖ := by gcongr
    _ < _ := by rwa [one_mul]

/-- The inverse of the coordinate `y = -b_0` in directed units, in the proof of Lemma 16.2. -/
structure PhiData (Z : Sat C Λ) (t : ℝ) (Φ : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ Φ (ball 0 1)
  inj : InjOn Φ (ball 0 1)
  zero : Φ 0 = 0
  ne_one : ∀ y ∈ ball (0 : ℂ) 1, Φ y ≠ 1
  conj : ∀ y ∈ ball (0 : ℂ) 1, Z.ret 0 Z.n (t + π * I) (Φ y) = Φ (Bl (1 - Real.exp t : ℝ) y)
  crit : Φ (ystar (1 - Real.exp t)) = vis Z.toCyc 0 0 (t + π * I)

lemma re_line (t : ℝ) : ((t : ℂ) + π * I).re = t := by simp

lemma exp_line (t : ℝ) : exp ((t : ℂ) + π * I) = -(Real.exp t : ℝ) := by
  rw [exp_add, exp_pi_mul_I]; push_cast; ring

lemma exists_Phi (Z : Sat C Λ) {t : ℝ} (ht : t < Λ) (ht0 : t < 0) : ∃ Φ, PhiData Z t Φ := by
  obtain ⟨φ, κ, a, hd, hi, h0, ⟨b₀, hb₀, hφb⟩, hκ, hκa, hB1, hconj⟩ := Z.lemma_5_1a t ht ht0
  set s : ℂ := t + π * I with hs
  have hsΛ : s.re < Λ := by rw [hs, re_line]; exact ht
  set ρ : ℝ := 1 - Real.exp t with hρd
  have he := Real.exp_pos t
  have he1 : Real.exp t < 1 := Real.exp_lt_one_iff.2 ht0
  have hρ : ρ < 1 := by linarith
  have hρ0 : 0 < ρ := by linarith
  have hκa' : κ * a = -ρ := by rw [hκa, hs, exp_line, hρd]; push_cast; ring
  -- `κ = 1` and `a = -ρ`
  have hcc : κ * starRingEnd ℂ κ = 1 := by rw [mul_conj, normSq_eq_norm_sq, hκ]; simp
  have ha' : starRingEnd ℂ a = -ρ * κ := by
    have h1 := congrArg (starRingEnd ℂ) hκa'
    rw [map_mul, map_neg, conj_ofReal] at h1
    calc starRingEnd ℂ a = (κ * starRingEnd ℂ κ) * starRingEnd ℂ a := by rw [hcc, one_mul]
      _ = κ * (starRingEnd ℂ κ * starRingEnd ℂ a) := by ring
      _ = _ := by rw [h1]; ring
  have hκ1 : κ = 1 := by
    have hne : 1 - starRingEnd ℂ a ≠ 0 := fun h => by rw [h, div_zero, mul_zero] at hB1; exact zero_ne_one hB1
    rw [← mul_div_assoc, div_eq_one_iff_eq hne, ha'] at hB1
    have h1 : (1 - (ρ : ℂ)) * (κ - 1) = 0 := by linear_combination hB1 + hκa'
    have h2 : (1 - (ρ : ℂ)) ≠ 0 := by
      have : 1 - ρ ≠ 0 := by linarith
      exact_mod_cast this
    exact sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_left h2)
  have haρ : a = -ρ := by rw [hκ1, one_mul] at hκa'; exact hκa'
  have hca : starRingEnd ℂ a = -ρ := by rw [ha', hκ1, mul_one]
  have hconj' : ∀ y ∈ ball (0 : ℂ) 1, (f (Z.c s))^[Z.n] (φ (-y)) = φ (-Bl ρ y) := fun y hy => by
    rw [hconj (-y) (by simpa using hy), hκ1, haρ, map_neg, conj_ofReal]; congr 1; rw [Bl]
    rw [show (1 : ℂ) - -↑ρ * -y = 1 - ρ * y by ring]; ring
  have hδ := Cyc.δ_ne (Z := Z.toCyc) hsΛ 0
  have hneg : ∀ y ∈ ball (0 : ℂ) 1, -y ∈ ball (0 : ℂ) 1 := fun y hy => by simpa using hy
  let Φ : ℂ → ℂ := fun y => (φ (-y) - Z.w 0 s) / Z.δ 0 s
  have hΦd : DifferentiableOn ℂ Φ (ball 0 1) := ((hd.comp (by fun_prop) hneg).sub_const _).div_const _
  have hΦi : InjOn Φ (ball 0 1) := fun x hx y hy hxy => by
    have h1 := (div_left_inj₀ hδ).1 hxy
    exact neg_injective (hi (hneg x hx) (hneg y hy) (sub_left_injective h1))
  have hΦ0 : Φ 0 = 0 := by simp only [Φ, neg_zero, h0, sub_self, zero_div]
  have hΦc : ∀ y ∈ ball (0 : ℂ) 1, Z.ret 0 Z.n s (Φ y) = Φ (Bl ρ y) := fun y hy => by
    rw [Cyc.ret_n]; simp only [Φ]
    rw [mul_div_cancel₀ _ hδ, add_sub_cancel, hconj' y hy]
  refine ⟨Φ, hΦd, hΦi, hΦ0, fun y hy h1 => ?_, hΦc, ?_⟩
  · have h2 := hΦc y hy
    obtain ⟨h3, h4⟩ := Bl_mem hρ hρ0 hy
    rw [h1, Cyc.ret_one hsΛ, ← h1] at h2
    have h5 := hΦi hy h3 h2
    rw [Bl, eq_div_iff h4] at h5
    have h6 : y * ((1 - ρ : ℝ) * (1 + y)) = 0 := by push_cast; linear_combination h5
    rcases mul_eq_zero.1 h6 with h7 | h7
    · rw [h7, hΦ0] at h1; exact zero_ne_one h1
    · rcases mul_eq_zero.1 h7 with h8 | h8
      · have : (1 - ρ : ℝ) ≠ 0 := by linarith
        exact this (by exact_mod_cast h8)
      · have h9 : y = -1 := by linear_combination h8
        rw [h9] at hy; simp at hy
  · -- the critical point
    have hy₀ := hneg b₀ hb₀
    set y₀ := -b₀ with hy₀d
    have hφy : φ (-y₀) = 0 := by rw [hy₀d, neg_neg]; exact hφb
    obtain ⟨h3, h4⟩ := Bl_mem hρ hρ0 hy₀
    have hBd : HasDerivAt (Bl ρ) (((ρ - 2 * y₀) * (1 - ρ * y₀) + y₀ * (ρ - y₀) * ρ) / (1 - ρ * y₀) ^ 2) y₀ := by
      have h5 : HasDerivAt (fun y : ℂ => y * (ρ - y)) (ρ - 2 * y₀) y₀ :=
        ((hasDerivAt_id' y₀).mul ((hasDerivAt_id' y₀).const_sub (ρ : ℂ))).congr_deriv (by ring)
      have h6 : HasDerivAt (fun y : ℂ => 1 - ρ * y) (-ρ) y₀ := by
        simpa using ((hasDerivAt_id' y₀).const_mul (ρ : ℂ)).const_sub 1
      exact (h5.div h6 h4).congr_deriv (by ring)
    have h7 : HasDerivAt (fun y => φ (-Bl ρ y)) (deriv φ (-Bl ρ y₀) *
        -(((ρ - 2 * y₀) * (1 - ρ * y₀) + y₀ * (ρ - y₀) * ρ) / (1 - ρ * y₀) ^ 2)) y₀ := by
      have h8 := (hd.differentiableAt (isOpen_ball.mem_nhds (hneg _ h3))).hasDerivAt
      exact h8.comp y₀ hBd.fun_neg
    have h9 : HasDerivAt (fun y => (f (Z.c s))^[Z.n] (φ (-y))) 0 y₀ := by
      have h10 := (hd.differentiableAt (isOpen_ball.mem_nhds (hneg _ hy₀))).hasDerivAt
      have h11 := hasDerivAt_iterate Z.n (Z.c s) (φ (-y₀))
      have h12 := h11.comp y₀ (h10.comp y₀ (hasDerivAt_neg y₀))
      refine h12.congr_deriv ?_
      rw [hφy]
      have : MLC.mult Z.n (Z.c s) 0 = 0 := Finset.prod_eq_zero (Finset.mem_range.2 Z.n_pos) (by simp)
      rw [this, zero_mul]
    have h13 : (fun y => (f (Z.c s))^[Z.n] (φ (-y))) =ᶠ[𝓝 y₀] fun y => φ (-Bl ρ y) := by
      filter_upwards [isOpen_ball.mem_nhds hy₀] with y hy using hconj' y hy
    have h14 := (h9.congr_of_eventuallyEq h13.symm).unique h7
    have h15 := Koebe.deriv_ne_zero_of_injOn isOpen_ball hd hi (hneg _ h3)
    have h16 : (ρ - 2 * y₀) * (1 - ρ * y₀) + y₀ * (ρ - y₀) * ρ = 0 := by
      have := (mul_eq_zero.1 h14.symm).resolve_left h15
      rw [neg_eq_zero, div_eq_zero_iff] at this
      exact this.resolve_right (pow_ne_zero _ h4)
    set w := √(1 - ρ ^ 2) with hw
    have hw0 : 0 ≤ w := Real.sqrt_nonneg _
    have hw2 : w ^ 2 = 1 - ρ ^ 2 := Real.sq_sqrt (by nlinarith)
    have hw2' : (w : ℂ) ^ 2 = 1 - (ρ : ℂ) ^ 2 := by exact_mod_cast hw2
    have h17 : (1 - (ρ : ℂ) * y₀ - w) * (1 - ρ * y₀ + w) = 0 := by linear_combination ρ * h16 - hw2'
    have hw1 : (1 + w : ℝ) ≠ 0 := by positivity
    have hw1' : (1 + w : ℂ) ≠ 0 := by exact_mod_cast hw1
    have hρc : (ρ : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
    have hy : y₀ = (ystar ρ : ℝ) := by
      rcases mul_eq_zero.1 h17 with h18 | h18
      · rw [ystar, ← hw]; push_cast
        rw [eq_div_iff hw1']
        apply mul_left_cancel₀ hρc
        linear_combination (-(1 + (w : ℂ))) * h18 - hw2'
      · exfalso
        have h19 : (ρ : ℂ) * y₀ = (1 + w : ℝ) := by push_cast; linear_combination -h18
        have h20 := congrArg norm h19
        rw [norm_mul, norm_real, norm_real, Real.norm_of_nonneg hρ0.le, Real.norm_of_nonneg (by positivity)] at h20
        rw [mem_ball_zero_iff] at hy₀
        nlinarith [norm_nonneg y₀]
    rw [← hy, vis]; simp only [Φ, hφy]; simp; rfl

lemma PhiData.orbit {Z : Sat C Λ} {t : ℝ} {Φ : ℂ → ℂ} (h : PhiData Z t Φ) (ht : t < Λ) (ht0 : t < 0) (m : ℕ) :
    Φ (orb (1 - Real.exp t) m) = vis Z.toCyc m 0 (t + π * I) := by
  have he := Real.exp_pos t
  have he1 : Real.exp t < 1 := Real.exp_lt_one_iff.2 ht0
  induction m with
  | zero => exact h.crit
  | succ m ih =>
    rw [vis_succ (by rw [re_line]; exact ht), ← ih, h.conj, Bl_ofReal, orb, Function.iterate_succ_apply', ← orb]
    rw [mem_ball_zero_iff, norm_real, Real.norm_of_nonneg (orb_mem (by linarith) (by linarith) m).1]
    exact orb_lt (by linarith) (by linarith) m

lemma PhiData.bound {Z : Sat C Λ} {t : ℝ} {Φ : ℂ → ℂ} (h : PhiData Z t Φ) {y : ℂ} {b : ℝ} (hb : b < 1) (hy : ‖y‖ ≤ b) :
    ‖Φ y‖ ≤ 4 * b / (1 - b) ^ 2 := by
  have h1 : ‖deriv Φ 0‖ ≤ 4 := by
    have h2 := koebe.quarter_unit h.diff h.inj
    by_contra! h3
    have h4 : (1 : ℂ) ∈ ball (Φ 0) (‖deriv Φ 0‖ / 4) := by rw [h.zero, mem_ball_zero_iff, norm_one]; linarith
    obtain ⟨y, hy, h5⟩ := h2 h4
    exact h.ne_one y hy h5
  have h2 := Koebe.growth h.diff h.inj (z := y) (by linarith)
  rw [h.zero, sub_zero] at h2
  refine h2.trans ?_
  have : 0 < 1 - b := by linarith
  have : 0 ≤ b := (norm_nonneg y).trans hy
  gcongr

end

end MLC.Visits
