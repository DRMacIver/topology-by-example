/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Portrait

@[expose] public section

/-! # ArmLoop, Endpoints

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartP

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength
namespace Rays
variable {C p : ℝ} {G : Rays C p}

lemma R_lt (i : ℤ) {u : ℂ} (hu : ‖u‖ < 1) : ‖G.D.R i u‖ < 1 := G.D.maps i _ u hu
lemma R_zero (i : ℤ) : G.D.R i 0 = 0 := G.D.zero i _
lemma R_cont (i : ℤ) : ContinuousOn (G.D.R i) (ball 0 1) := (G.D.diff i _).continuousOn

/-- the end of a lifted path is unique -/
lemma IsEnd.unique {φ ϑ s : ℝ} (hs : 0 ≤ s) {u v : ℂ} (hu : G.IsEnd φ ϑ s u) (hv : G.IsEnd φ ϑ s v) : u = v := by
  obtain ⟨B, b1, b2, b3, b4, rfl⟩ := hu
  obtain ⟨B', c1, c2, c3, c4, rfl⟩ := hv
  exact lift_eq Hr_convex.isPreconnected (q := G.pr) b1 c1 (fun y hy => G.pr_univ.inj_near (b2 y hy)) (fun y hy => by rw [b3 y hy, c3 y hy])
    (ray0_Hr ϑ) (by rw [b4, c4]) _ (ray_Hr hs ϑ)

lemma exists_end {φ ϑ : ℝ} (h : G.ψ (ex ϑ) = G.β 1 (ex φ)) (s : ℝ) : ∃ u, G.IsEnd φ ϑ s u := by
  obtain ⟨B, h1, h2, h3, h4⟩ := G.exists_B h
  exact ⟨_, B, h1, h2, h3, h4, rfl⟩

/-- **[Jas26b, Lemma 11.2(b)].** `u^±(d + n) = I (u^±(d))` for the rays `R^±` at `α` and `φ̂ = 0`; heights `2^{-(d+n)} = 2^{-d} / 2^n`. -/
theorem lemma_11_2b (hU : Uniformization) (hP : G.Portrait) {ϑ : ℝ} (hϑ : G.ψ (ex ϑ) = G.β 1 1) {s : ℝ} {u : ℂ}
    (hu : G.IsEnd 0 ϑ s u) : G.IsEnd 0 ϑ (s / 2 ^ G.n) (G.D.R 1 u) := by
  obtain ⟨m, hm⟩ := hP.fix 1 ϑ hϑ
  obtain ⟨B, b1, b2, b3, b4, rfl⟩ := hu
  have hmc : ((2 : ℂ) ^ G.n - 1) * ϑ = m := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hm
  -- the multiplication by `2^n` about `2πiϑ`
  set g : ℂ → ℂ := fun y => 2 ^ G.n * y - m * (2 * π * I) with hg
  have hgH : MapsTo g Hr Hr := fun y hy => by
    have e1 : (g y).re = 2 ^ G.n * y.re := by
      rw [hg]; simp only
      rw [show (2 ^ G.n * y - m * (2 * π * I) : ℂ) = ((2 ^ G.n : ℝ) : ℂ) * y - ((m * (2 * π) : ℝ) : ℂ) * I by push_cast; ring,
        sub_re, re_ofReal_mul, mul_I_re, ofReal_im]; ring
    rw [Hr, mem_ofPred_eq, e1]; exact mul_nonneg (by positivity) hy
  have hgc : Continuous g := by fun_prop
  have hge : ∀ y, exp (g y) = exp y ^ 2 ^ G.n := fun y => by
    rw [hg]; simp only; rw [exp_sub, exp_int_mul_two_pi_mul_I, div_one, ← exp_natCast_mul]; push_cast; rfl
  have hg0 : ∀ t : ℂ, g (t / 2 ^ G.n + 2 * π * ϑ * I) = t + 2 * π * ϑ * I := fun t => by
    rw [hg]; simp only
    have : (2 : ℂ) ^ G.n * (t / 2 ^ G.n) = t := by field_simp
    linear_combination this + 2 * π * I * hmc
  have hA0 : G.A (-(2 * π * ((0 : ℝ) : ℂ) * I)) = 0 := by rw [ofReal_zero, mul_zero, zero_mul, neg_zero]; exact G.A_zero
  have hlt : ∀ y ∈ Hr, ‖B (g y)‖ < 1 := fun y hy => b2 _ (hgH hy)
  have hc : ContinuousOn (fun y => G.D.R 1 (B (g y))) Hr :=
    (R_cont 1).comp (b1.comp hgc.continuousOn hgH) fun y hy => mem_ball1.2 (hlt y hy)
  have hbase : G.D.R 1 (B (g (2 * π * ϑ * I))) = 0 := by
    have h3 : g (2 * π * ϑ * I) = 2 * π * ϑ * I := by have := hg0 0; simpa using this
    rw [h3, b4, hA0, R_zero]
  obtain ⟨P, hPY⟩ := G.exists_Y hU G.n
  have hFpr : ∀ y ∈ Hr, (f G.c)^[G.n] (G.pr (G.D.R 1 (B (g y)))) = G.ψ (exp y ^ 2 ^ G.n) := fun y hy => by
    rw [← hge, ← b3 _ (hgH hy)]; exact G.pr_R _ (hlt y hy)
  have key := lift_eq Hr_convex.isPreconnected (q := (f G.c)^[G.n]) (f := fun y => G.pr (G.D.R 1 (B (g y)))) (g := fun y => G.ψ (exp y))
    (G.pr_univ.diff.continuousOn.comp hc fun y hy => mem_ball1.2 (R_lt 1 (hlt y hy))) G.ψ_exp_cont
    (fun y hy => G.iter_inj_near _ hPY (fun hm => by
      rw [Dyn.Wm, mem_ofPred_eq, hFpr y hy] at hm
      exact G.ψ_W (by rw [norm_pow]; exact one_le_pow₀ (one_le_exp hy)) hm))
    (fun y hy => by rw [hFpr y hy, G.ψ_iter _ (one_le_exp hy)]) (ray0_Hr ϑ)
    (by rw [hbase, G.pr_zero, ← hϑ]; rfl)
  refine ⟨fun y => G.D.R 1 (B (g y)), hc, fun y hy => R_lt 1 (hlt y hy), key, by rw [hA0]; exact hbase, ?_⟩
  have := hg0 s
  simp only
  rw [show ((s / 2 ^ G.n : ℝ) : ℂ) = (s : ℂ) / 2 ^ G.n by push_cast; ring, this]

lemma end_iter (hU : Uniformization) (hP : G.Portrait) {ϑ : ℝ} (hϑ : G.ψ (ex ϑ) = G.β 1 1) {s : ℝ} {u : ℂ}
    (hu : G.IsEnd 0 ϑ s u) (j : ℕ) : G.IsEnd 0 ϑ (s / 2 ^ (j * G.n)) ((G.D.R 1)^[j] u) := by
  induction j with
  | zero => simpa using hu
  | succ j ih =>
    have := lemma_11_2b hU hP hϑ ih
    rw [Function.iterate_succ_apply', Nat.succ_mul, pow_add, ← div_div]; exact this

lemma one_sub_exp {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1 / 2) : Real.exp (-(2 * x)) ≤ 1 - x := by
  rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by linarith), inv_eq_one_div, div_le_iff₀ (by linarith)]
  have := Real.quadratic_le_exp_of_nonneg (show 0 ≤ 2 * x by linarith)
  nlinarith

/-- the turns: `N₁ = O(X)` turns to `D₁`, then the modulus contracts by `1 - c₇/k` -/
lemma turns (hC : 1 ≤ C) : ∃ K₄ : ℝ, 1 ≤ K₄ ∧ ∀ (p : ℝ) (G : Rays C p) (u : ℂ) (X : ℝ), ‖u‖ < 1 → 0 ≤ X → dd 0 u ≤ Real.log G.D.k + X →
    ∀ y : ℝ, 0 ≤ y → ∀ j : ℕ, K₄ * (X + 1) + K₄ * y ≤ j → ‖(G.D.R 1)^[j] u‖ < (1 - 1 / G.D.k) * Real.exp (-(y / G.D.k)) := by
  obtain ⟨q, hq0, hq1, h67a⟩ := Data.lemma_6_7a hC le_rfl
  obtain ⟨c₇, hc0, hc1, h67b⟩ := Data.lemma_6_7b hC
  have hl : 0 < -Real.log q := neg_pos.2 (Real.log_neg hq0 hq1)
  set K := max (1 / -Real.log q) (1 / c₇) + 2 with hK
  have hK1 : 1 / -Real.log q ≤ K - 2 := by rw [hK]; linarith [le_max_left (1 / -Real.log q) (1 / c₇)]
  have hK2 : 1 / c₇ ≤ K - 2 := by rw [hK]; linarith [le_max_right (1 / -Real.log q) (1 / c₇)]
  have hK3 : 0 < 1 / c₇ := by positivity
  refine ⟨K, by linarith, fun p G u X hu hX hd y hy j hj => ?_⟩
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hk0 : (0 : ℝ) < G.D.k := by linarith
  have h1k : 1 / (G.D.k : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le two_pos hk2
  have h1k0 : 0 < 1 / (G.D.k : ℝ) := by positivity
  set us : ℕ → ℂ := fun j => (G.D.R 1)^[j] u with hus
  have hsucc : ∀ j, us (j + 1) = G.D.R 1 (us j) := fun j => Function.iterate_succ_apply' _ _ _
  have hlt : ∀ j, ‖us j‖ < 1 := fun j => by
    induction j with
    | zero => exact hu
    | succ j ih => rw [hsucc]; exact R_lt 1 ih
  -- the first time in `D₁`
  obtain ⟨i, hi, hiD⟩ : ∃ i : ℕ, (i : ℝ) ≤ X / -Real.log q + 1 ∧ ‖us i‖ < 1 - 1 / G.D.k := by
    set N := ⌈X / -Real.log q⌉₊ with hN
    refine ⟨N, (Nat.ceil_lt_add_one (by positivity)).le, ?_⟩
    by_contra! hcon
    have hmono : ∀ i j, us i ∈ {v : ℂ | ‖v‖ < 1 - 1 / G.D.k} → us (i + j) ∈ {v : ℂ | ‖v‖ < 1 - 1 / G.D.k} := fun i j h => by
      induction j with
      | zero => exact h
      | succ j ih =>
        rw [← add_assoc, hsucc]
        have h1 := h67b G.D 1 _ (le_of_lt ih)
        have h2 : (1 - c₇ / G.D.k) * ‖us (i + j)‖ ≤ ‖us (i + j)‖ :=
          mul_le_of_le_one_left (norm_nonneg _) (by linarith [show 0 < c₇ / G.D.k by positivity])
        exact (h1.trans h2).trans_lt ih
    have hall : ∀ i ≤ N, 1 - 1 / G.D.k ≤ ‖us i‖ := fun i hi => by
      by_contra! h
      have := hmono i (N - i) h
      rw [Nat.add_sub_cancel' hi] at this
      exact absurd this (not_lt.2 hcon)
    have hE : ∀ i ≤ N, Pick.E (us i) ≤ q ^ i * Pick.E u := fun i hi => by
      induction i with
      | zero => simp [hus]
      | succ i ih =>
        rw [hsucc]
        refine (h67a G.D 1 (by linarith) _ (hlt i) (hall i (by omega))).trans ?_
        rw [pow_succ', mul_assoc]; exact mul_le_mul_of_nonneg_left (ih (by omega)) hq0.le
    have h3 := hE N le_rfl
    have h4 : Pick.E u ≤ G.D.k * Real.exp X := by
      rw [← exp_dd_zero hu]; refine (Real.exp_le_exp.2 hd).trans ?_; rw [Real.exp_add, Real.exp_log hk0]
    have h5 : q ^ N * Real.exp X ≤ 1 := by
      have h7 : q ^ N = Real.exp (N * Real.log q) := by rw [Real.exp_natCast_mul, Real.exp_log hq0]
      rw [h7, ← Real.exp_add]
      refine Real.exp_le_one_iff.2 ?_
      have h6 := Nat.le_ceil (X / -Real.log q)
      rw [div_le_iff₀ hl, ← hN] at h6; linarith
    have h6 : Pick.E (us N) ≤ G.D.k := by
      calc _ ≤ q ^ N * Pick.E u := h3
        _ ≤ q ^ N * (G.D.k * Real.exp X) := by gcongr
        _ = G.D.k * (q ^ N * Real.exp X) := by ring
        _ ≤ G.D.k * 1 := by gcongr
        _ = _ := mul_one _
    have h7 : (G.D.k : ℝ) < Pick.E (us N) := by
      rw [Pick.E, lt_div_iff₀ (by linarith [hlt N])]
      have h8 : G.D.k * (1 - ‖us N‖) ≤ G.D.k * (1 / G.D.k) := by gcongr; linarith
      rw [mul_one_div_cancel hk0.ne'] at h8
      linarith
    linarith
  -- the later turns
  have hc7k : c₇ / G.D.k ≤ 1 / 2 := by rw [div_le_iff₀ hk0]; linarith
  have hlater : ∀ m, ‖us (i + m)‖ ≤ (1 - c₇ / G.D.k) ^ m * ‖us i‖ ∧ ‖us (i + m)‖ ≤ 1 - 1 / G.D.k := fun m => by
    induction m with
    | zero => simpa using hiD.le
    | succ m ih =>
      rw [← add_assoc, hsucc]
      have h1 := h67b G.D 1 _ ih.2
      have h0 : 0 < c₇ / G.D.k := by positivity
      refine ⟨h1.trans ?_, h1.trans ((mul_le_of_le_one_left (norm_nonneg _) (by linarith)).trans ih.2)⟩
      rw [pow_succ', mul_assoc]; exact mul_le_mul_of_nonneg_left ih.1 (by linarith)
  have hij : (i : ℝ) + y / c₇ ≤ j := by
    have h1 : X / -Real.log q ≤ (K - 2) * X := by rw [div_eq_mul_one_div, mul_comm]; gcongr
    have h2 : y / c₇ ≤ (K - 2) * y := by rw [div_eq_mul_one_div, mul_comm]; gcongr
    have : 0 ≤ (K - 2) := by linarith
    nlinarith
  have hyc : 0 ≤ y / c₇ := by positivity
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (show i ≤ j by exact_mod_cast (by linarith : (i : ℝ) ≤ j))
  have hm : y / c₇ ≤ m := by push_cast at hij; linarith
  refine (hlater m).1.trans_lt ?_
  have h1 : (1 - c₇ / G.D.k) ^ m ≤ Real.exp (-(y / G.D.k)) := by
    calc _ ≤ Real.exp (-(c₇ / G.D.k)) ^ m := by
          gcongr
          · linarith
          · linarith [Real.add_one_le_exp (-(c₇ / G.D.k))]
      _ = Real.exp (-(c₇ / G.D.k * m)) := by rw [← Real.exp_natCast_mul]; congr 1; ring
      _ ≤ _ := by
        rw [Real.exp_le_exp, neg_le_neg_iff]
        rw [div_le_iff₀ hc0] at hm
        rw [div_mul_eq_mul_div]; gcongr; linarith
  calc _ ≤ Real.exp (-(y / G.D.k)) * ‖us i‖ := by gcongr
    _ < Real.exp (-(y / G.D.k)) * (1 - 1 / G.D.k) := by gcongr
    _ = _ := mul_comm _ _

/-- **[Jas26b, Proposition 11.3].** `u^±(d)` are the ends of the lifts of `R^±`, the rays at `α` that bound `S₁`, whose angles are `σ = a, b`.
`D_a = {|u| < 1 - a / k}`. -/
theorem prop_11_3 (hU : Uniformization) (hC : 1 ≤ C) : ∃ C₁₇ ps : ℝ, 1 ≤ C₁₇ ∧ 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p → ∀ G : Rays C p, G.Input → G.Portrait →
    ∀ a b : ℝ, G.Cons 1 a b → G.w 1 ∈ G.Sec a b → ∀ σ : ℝ, (σ = a ∨ σ = b) → ∀ d : ℝ, ∀ u, G.IsEnd 0 σ (2 ^ (-d)) u →
      (G.n * (2 * Lp p ^ 2 + C₁₇ * √(Lp p)) ≤ d → ‖u‖ < 1 - 1 / G.D.k) ∧
      (∀ x : ℝ, 1 ≤ x → x < G.D.k / 2 → G.n * (2 * Lp p ^ 2 + C₁₇ * √(Lp p) + C₁₇ * x) ≤ d → ‖u‖ < 1 - x / G.D.k) ∧
      ∀ x : ℝ, 0 < x → x ≤ 1 / 4 → G.n * (2 * Lp p ^ 2 + C₁₇ * √(Lp p) + C₁₇ * G.D.k * Real.log (2 / x)) ≤ d → ‖u‖ ≤ x := by
  obtain ⟨K₃, ps, hK₃, hps, h112⟩ := lemma_11_2a hU hC
  obtain ⟨K₄, hK₄, hturn⟩ := turns hC
  obtain ⟨ps', hps', hpL⟩ := exists_pstar 1
  set C₁₇ := K₄ * (K₃ + 2) + 1 with hC₁₇
  have hC1 : 2 * K₄ + 1 ≤ C₁₇ := by nlinarith
  refine ⟨C₁₇, max ps ps', by nlinarith, hps.trans (le_max_left _ _), fun p hp G hI hP a b hc h1 σ hσ d u hu => ?_⟩
  have hx1 := hpL p ((le_max_right _ _).trans hp)
  have hn : (0 : ℝ) < G.n := by exact_mod_cast G.n_pos
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hk0 : (0 : ℝ) < G.D.k := by linarith
  have h1k : 1 / (G.D.k : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le two_pos hk2
  have h1k0 : 0 < 1 / (G.D.k : ℝ) := by positivity
  have hσl : G.ψ (ex σ) = G.β 1 1 := by rcases hσ with rfl | rfl; exacts [hc.land_a, hc.land_b]
  have e0 : ex 0 = 1 := ex_zero
  -- reduction to the depth `d₀ ∈ [2nL², 2nL² + n)`
  have main : ∀ y : ℝ, 0 ≤ y → G.n * (2 * Lp p ^ 2 + C₁₇ * √(Lp p) + K₄ * y) ≤ d → ‖u‖ < (1 - 1 / G.D.k) * Real.exp (-(y / G.D.k)) := by
    intro y hy hd
    have hz : 0 ≤ (d - 2 * G.n * Lp p ^ 2) / G.n := by
      refine div_nonneg ?_ hn.le
      have : 0 ≤ G.n * (C₁₇ * √(Lp p) + K₄ * y) := by positivity
      nlinarith
    set j := ⌊(d - 2 * G.n * Lp p ^ 2) / G.n⌋₊ with hj
    have hj1 : (j : ℝ) * G.n ≤ d - 2 * G.n * Lp p ^ 2 := (le_div_iff₀ hn).1 (Nat.floor_le hz)
    have hj2 : (d - 2 * G.n * Lp p ^ 2) / G.n < j + 1 := Nat.lt_floor_add_one _
    have hj3 : C₁₇ * √(Lp p) + K₄ * y ≤ (d - 2 * G.n * Lp p ^ 2) / G.n := by rw [le_div_iff₀ hn]; nlinarith
    obtain ⟨u₀, hu₀⟩ := G.exists_end (φ := 0) (ϑ := σ) (by rw [e0]; exact hσl) (2 ^ (-(d - j * G.n)))
    have hs0 : (0 : ℝ) ≤ 2 ^ (-(d - j * G.n)) := by positivity
    obtain ⟨φ', -, -, h3, h4⟩ := h112 p ((le_max_left _ _).trans hp) G hI hP a b hc h1 σ hσ 0 0 0 (by simp) σ (by rw [e0]; exact hσl) (by simp)
    rw [h3 e0] at h4
    have h5 := (h4 _ hs0 (Real.rpow_le_rpow_of_exponent_le one_le_two (by linarith)) u₀ hu₀).1
    have h6 := end_iter hU hP hσl hu₀ j
    have h7 : (2 : ℝ) ^ (-(d - j * G.n)) / 2 ^ (j * G.n) = 2 ^ (-d) := by
      rw [← Real.rpow_natCast, ← Real.rpow_sub two_pos]; congr 1; push_cast; ring
    rw [h7] at h6
    rw [hu.unique (by positivity) h6]
    refine hturn p G u₀ (K₃ * √(Lp p)) (hu₀.lt hs0) (by positivity) h5 y hy j ?_
    have h8 : K₄ * (K₃ * √(Lp p) + 1) + 1 ≤ C₁₇ * √(Lp p) := by rw [hC₁₇]; nlinarith
    linarith
  refine ⟨fun hd => ?_, fun x hx hxk hd => ?_, fun x hx hx4 hd => ?_⟩
  · have := main 0 le_rfl (by rw [mul_zero, add_zero]; exact hd)
    simpa using this
  · have h2 := main (2 * x) (by linarith) (le_trans (mul_le_mul_of_nonneg_left (by nlinarith) hn.le) hd)
    have h3 : x / G.D.k ≤ 1 / 2 := by rw [div_le_iff₀ hk0]; linarith
    have h4 := one_sub_exp (show 0 ≤ x / G.D.k by positivity) h3
    rw [← mul_div_assoc] at h4
    have h5 := Real.exp_pos (-(2 * x / G.D.k))
    nlinarith
  · have hl : 0 ≤ Real.log (2 / x) := Real.log_nonneg (by rw [le_div_iff₀ hx]; linarith)
    have h2 := main (G.D.k * Real.log (2 / x)) (by positivity) (le_trans (mul_le_mul_of_nonneg_left (by
      have h9 : 0 ≤ G.D.k * Real.log (2 / x) := by positivity
      nlinarith) hn.le) hd)
    rw [mul_div_cancel_left₀ _ hk0.ne', Real.exp_neg, Real.exp_log (by positivity), inv_div] at h2
    have : (1 - 1 / (G.D.k : ℝ)) * (x / 2) ≤ x := by nlinarith
    linarith

end Rays
end MLC.ArmLoop

end PartP
