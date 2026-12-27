/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Boundary

@[expose] public section

/-! # ArmLoop, Sides

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartU

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength
namespace Rays
variable {C p : ℝ} {G : Rays C p}

lemma ψ_Wm (G : Rays C p) (m : ℕ) {z : ℂ} (hz : 1 ≤ ‖z‖) : G.ψ z ∈ (G.Wm m)ᶜ := fun hm => by
  rw [Dyn.Wm, mem_ofPred_eq, G.ψ_iter m hz] at hm
  exact G.ψ_W (by rw [norm_pow]; exact one_le_pow₀ hz) hm

/-- **the caps**: two points of the equipotential of height `s` with angles at distance at most `s` are at bounded distance; the exterior is
covered by the right half-plane -/
lemma cap_near (G : Rays C p) {m : ℕ} {P : ℂ → ℂ} (hP : Univ (G.Wm m)ᶜ P) {s θ θ' : ℝ} (hs : 0 < s) (h : |θ' - θ| ≤ s) :
    Near P 4 (G.ψ (exp (s + 2 * π * θ' * I))) (G.ψ (exp (s + 2 * π * θ * I))) := by
  have hre : ∀ t : ℝ, (s + 2 * π * t * I : ℂ).re = s := fun t => by
    rw [show (s + 2 * π * t * I : ℂ) = s + ((2 * π * t : ℝ) : ℂ) * I by push_cast; ring, add_re, ofReal_re, mul_I_re, ofReal_im]; ring
  set y : ℂ := s + 2 * π * θ * I with hy
  set y' : ℂ := s + 2 * π * θ' * I with hy'
  have hyr : 0 < y.re := by rw [hre]; exact hs
  have hyr' : 0 < y'.re := by rw [hre]; exact hs
  have hlt : ∀ v ∈ ball (0 : ℂ) 1, 0 < (hp y v).re := fun v hv => hp_re hyr (mem_ball_zero_iff.1 hv)
  have h1e : ∀ v ∈ ball (0 : ℂ) 1, exp (hp y v) ∈ {z : ℂ | 1 < ‖z‖} := fun v hv => by
    rw [mem_ofPred_eq, norm_exp]; exact Real.one_lt_exp_iff.2 (hlt v hv)
  have hd : DifferentiableOn ℂ (fun v => G.ψ (exp (hp y v))) (ball 0 1) := by
    have h2 : DifferentiableOn ℂ (fun v => exp (hp y v)) (ball 0 1) := fun v hv =>
      (hasDerivAt_hp y (mem_ball_zero_iff.1 hv)).differentiableAt.cexp.differentiableWithinAt
    exact G.ψ_diff.comp h2 h1e
  obtain ⟨u, hu, hPu⟩ := G.Y_surj m hP _ (G.ψ_Wm m (one_le_exp hyr.le))
  obtain ⟨T, k1, k2, k3, k4⟩ := hP.lift _ hd (fun v hv => G.ψ_Wm m (le_of_lt (h1e v hv))) 0 (by simp) u (mem_ball_zero_iff.2 hu)
    (by rw [hPu, hp_zero])
  have hv := hpi_lt hyr hyr'
  refine ⟨T (hpi y y'), u, mem_ball_zero_iff.1 (k2 (mem_ball_zero_iff.2 hv)), hu, by rw [k3 _ (mem_ball_zero_iff.2 hv), hp_hpi hyr hyr'], hPu, ?_⟩
  rw [← k4, dd_comm]
  refine (dd_map k1 k2 (by simp) hv).trans ?_
  -- the distance in the half-plane
  have hsq : ‖hpi y y'‖ ^ 2 ≤ (24 / 25) ^ 2 := by
    have e1 : y' - y = ((2 * π * (θ' - θ) : ℝ) : ℂ) * I := by rw [hy, hy']; push_cast; ring
    have e2 : y' + conj y = ((2 * s : ℝ) : ℂ) + ((2 * π * (θ' - θ) : ℝ) : ℂ) * I := by
      apply Complex.ext <;> simp [hy, hy'] <;> ring
    rw [hpi, norm_div, div_pow, e1, e2, Complex.sq_norm, Complex.sq_norm, Complex.normSq_add_mul_I, Complex.normSq_mul, Complex.normSq_ofReal,
      Complex.normSq_I, mul_one]
    have h3 : (θ' - θ) ^ 2 ≤ s ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h 2
    have h4 : π ^ 2 ≤ 10 := by nlinarith [Real.pi_lt_d2, Real.pi_pos]
    rw [div_le_iff₀ (by positivity)]
    have h5 : π ^ 2 * (θ' - θ) ^ 2 ≤ 10 * s ^ 2 := mul_le_mul h4 h3 (sq_nonneg _) (by norm_num)
    nlinarith
  have hr : ‖hpi y y'‖ ≤ 24 / 25 := le_of_sq_le_sq hsq (by norm_num)
  rw [dd, pd_zero, Real.log_le_iff_le_exp (div_pos (by linarith [norm_nonneg (hpi y y')]) (by linarith))]
  rw [div_le_iff₀ (by linarith)]
  have h6 : (49 : ℝ) ≤ Real.exp 4 := by
    have h7 : (2.7 : ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
    calc (49 : ℝ) ≤ 2.7 ^ 4 := by norm_num
      _ ≤ Real.exp 1 ^ 4 := by gcongr
      _ = Real.exp 4 := by rw [← Real.exp_natCast_mul]; norm_num
  nlinarith [norm_nonneg (hpi y y')]

/-- **(11.2) for the sides**: the end of the lift of the segment lies on a spoke -/
lemma side_near (_hU : Uniformization) {h : ℕ} {P : ℂ → ℂ} (hP : Univ (G.Wm (h * G.n))ᶜ P) {φ' ψ₀ ϑ s K : ℝ} (hs : 0 ≤ s)
    (hl : G.ψ (ex ϑ) = G.β 1 (ex ψ₀)) (hφ : ex φ' = ex (2 ^ h * ψ₀))
    (hgood : ∀ u, G.IsEnd φ' (2 ^ (h * G.n) * ϑ) s u → G.Good K u) :
    ∃ b ∈ Sh (2 ^ h), Near P (K * √(Lp p)) (G.ψ (exp ((s / 2 ^ (h * G.n) : ℝ) + 2 * π * ϑ * I))) (G.β 1 b) := by
  have hM : (2 : ℂ) ^ h ≠ 0 := pow_ne_zero _ two_ne_zero
  have hMr : (0 : ℝ) < 2 ^ h := by positivity
  have hN : (2 : ℂ) ^ (h * G.n) ≠ 0 := pow_ne_zero _ two_ne_zero
  set ϑ' := 2 ^ (h * G.n) * ϑ with hϑ'
  have hl' : G.ψ (ex ϑ') = G.β 1 (ex φ') := by
    have h1 := G.ψ_iter (h * G.n) (z := ex ϑ) (norm_ex _).ge
    rw [hl, G.F_iter h 1 (norm_ex _).le, ex_pow, ex_pow] at h1
    push_cast at h1; rw [hφ, h1]
  set ζ := ex (ψ₀ - φ' / 2 ^ h) with hζ
  have hζ1 : ζ ^ 2 ^ h = 1 := by
    rw [hζ, ex_pow]
    obtain ⟨m, hm⟩ := ex_eq.1 hφ
    refine ex_eq_one.2 ⟨-m, ?_⟩
    push_cast; rw [mul_sub, mul_div_cancel₀ _ hMr.ne', hm]; ring
  obtain ⟨T, k1, k2, k3, k4, k5⟩ := G.spoke h hP hζ1
  obtain ⟨B, b1, b2, b3, b4⟩ := G.exists_B hl'
  have hdivH : ∀ y ∈ Hr, y / 2 ^ (h * G.n) ∈ Hr := fun y hy => by
    rw [Hr, mem_ofPred_eq, show (y / 2 ^ (h * G.n) : ℂ) = ((1 / 2 ^ (h * G.n) : ℝ) : ℂ) * y by push_cast; ring, re_ofReal_mul]
    exact mul_nonneg (by positivity) hy
  have e0 : (2 * π * ϑ' * I : ℂ) / 2 ^ (h * G.n) = 2 * π * ϑ * I := by rw [hϑ']; push_cast; field_simp
  have hq : ∀ y ∈ Hr, (f G.c)^[h * G.n] (P (T (B y))) = G.ψ (exp y) := fun y hy => by rw [k3 _ (b2 y hy), b3 y hy]
  -- the lift of the ray
  have key := lift_eq Hr_convex.isPreconnected (q := (f G.c)^[h * G.n]) (f := fun y => P (T (B y))) (g := fun y => G.ψ (exp (y / 2 ^ (h * G.n))))
    (hP.diff.continuousOn.comp (k2.comp b1 fun y hy => mem_ball1.2 (b2 y hy)) fun y hy => mem_ball1.2 (k1 _ (b2 y hy)))
    (G.ψ_exp_cont.comp (by fun_prop) hdivH) (fun y hy => G.iter_inj_near _ hP (hP.maps (mem_ball1.2 (k1 _ (b2 y hy)))))
    (fun y hy => by
      rw [hq y hy, G.ψ_iter _ (one_le_exp (hdivH y hy)), ← pow_exp, mul_div_cancel₀ _ hN]) (ray0_Hr ϑ') (by
      rw [b4, k5 _ (A_ray φ').1, e0]
      change _ = G.ψ (ex ϑ)
      rw [hl]; congr 1
      have e1 : exp (-(-(2 * π * φ' * I)) / 2 ^ h : ℂ) = ex (φ' / 2 ^ h) := by rw [ex]; congr 1; push_cast; ring
      rw [e1, hζ, ← ex_add, sub_add_cancel])
  have hsH := ray_Hr hs ϑ'
  obtain ⟨-, t, ht, hdt⟩ := hgood _ ⟨B, b1, b2, b3, b4, rfl⟩
  refine ⟨ζ * exp (-(t : ℂ) / 2 ^ h), ?_, T (B (s + 2 * π * ϑ' * I)), T (G.A t), k1 _ (b2 _ hsH), k1 _ (G.A_lt (real_Hr ht.1)), ?_, k5 _ (real_Hr ht.1), ?_⟩
  · rw [Sh, mem_ofPred_eq, mul_pow, hζ1, one_mul, ← exp_natCast_mul]
    have e2 : ((2 ^ h : ℕ) : ℂ) * (-(t : ℂ) / 2 ^ h) = -(t : ℂ) := by push_cast; field_simp
    rw [e2]; exact Dyn.exp_S₀ ht.1 ht.2
  · rw [key _ hsH]; congr 2
    rw [add_div, e0]; push_cast; rfl
  · rw [k4 _ _ (b2 _ hsH) (G.A_lt (real_Hr ht.1))]; exact hdt

/-- **(11.2)**: `d_Y (z, Σ_h) ≤ C₁₉ √L` for `z ∈ Γ_l`, with `C₁₉` absolute, if `l - h ≥ 2 L²`. -/
theorem gamma_near (hU : Uniformization) (hC : 1 ≤ C) : ∃ C₁₉ ps : ℝ, 1 ≤ C₁₉ ∧ 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p → ∀ G : Rays C p, G.Input → G.Portrait →
    ∀ a b : ℝ, G.Cons 1 a b → G.w 1 ∈ G.Sec a b → ∀ g, G.IsCap a b g → ∀ h l : ℕ, (h : ℝ) + 2 * Lp p ^ 2 ≤ l → ∀ gl H, G.IsPl a b g l gl H →
      ∀ P, Univ (G.Wm (h * G.n))ᶜ P → ∀ z ∈ frontier (G.Pl a b l), ∃ b' ∈ Sh (2 ^ h), Near P (C₁₉ * √(Lp p)) z (G.β 1 b') := by
  obtain ⟨K₃, ps, hK₃, hps, h112⟩ := lemma_11_2a hU hC
  obtain ⟨ps', hps', hpL⟩ := exists_pstar 1
  refine ⟨K₃ + 4, max ps ps', by linarith, hps.trans (le_max_left _ _), fun p hp G hI hP a b hc hw g hg h l hhl gl H hPl P hPu z hz => ?_⟩
  have hx1 := hpL p ((le_max_right _ _).trans hp)
  have hle : h ≤ l := by
    have : (h : ℝ) ≤ l := by nlinarith [sq_nonneg (Lp p)]
    exact_mod_cast this
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hle
  have hr : 2 * Lp p ^ 2 ≤ r := by push_cast at hhl; linarith
  have hn0 : (0 : ℝ) < G.n := by exact_mod_cast G.n_pos
  have epow : (2 : ℝ) ^ ((h + r) * G.n) = 2 ^ (r * G.n) * 2 ^ (h * G.n) := by rw [← pow_add]; congr 1; ring
  have epow' : (2 : ℝ) ^ (h + r) = 2 ^ r * 2 ^ h := by rw [← pow_add]; congr 1; ring
  -- the sides
  have sides : ∀ (σ : ℝ), (σ = a ∨ σ = b) → ∀ (j : ℕ) (ϑ : ℝ), G.ψ (ex ϑ) = G.β 1 (ex (j / 2 ^ (h + r))) → ex (2 ^ ((h + r) * G.n) * ϑ) = ex σ →
      ∀ s ∈ Icc (0 : ℝ) 1, ∃ b' ∈ Sh (2 ^ h), Near P (K₃ * √(Lp p)) (G.ψ (exp ((s / 2 ^ ((h + r) * G.n) : ℝ) + 2 * π * ϑ * I))) (G.β 1 b') := by
    intro σ hσ j ϑ hl hϑ s hs
    have e1 : (2 : ℝ) ^ h * (j / 2 ^ (h + r)) = j / 2 ^ r := by rw [epow']; field_simp
    have hl' : G.ψ (ex (2 ^ (h * G.n) * ϑ)) = G.β 1 (ex (j / 2 ^ r)) := by
      have h1 := G.ψ_iter (h * G.n) (z := ex ϑ) (norm_ex _).ge
      rw [hl, G.F_iter h 1 (norm_ex _).le, ex_pow, ex_pow] at h1
      push_cast at h1; rw [← h1, e1]
    obtain ⟨φ', -, hφ', -, hgood⟩ := h112 p ((le_max_left _ _).trans hp) G hI hP a b hc hw σ hσ r (j / 2 ^ r) j (by push_cast; field_simp)
      (2 ^ (h * G.n) * ϑ) hl' (by rw [← mul_assoc, ← epow, hϑ])
    have h2 : s / 2 ^ (r * G.n) ≤ 2 ^ (-(2 * G.n * Lp p ^ 2)) := by
      rw [Real.rpow_neg two_pos.le, div_eq_mul_inv]
      have h3 : (2 : ℝ) ^ (2 * G.n * Lp p ^ 2) ≤ 2 ^ (r * G.n) := by
        rw [← Real.rpow_natCast 2 (r * G.n)]; refine Real.rpow_le_rpow_of_exponent_le one_le_two ?_
        have h9 := mul_le_mul_of_nonneg_right hr hn0.le
        rw [Nat.cast_mul r G.n]; linarith
      calc s * (2 ^ (r * G.n))⁻¹ ≤ 1 * (2 ^ (2 * G.n * Lp p ^ 2))⁻¹ := by gcongr; exact hs.2
        _ = _ := one_mul _
    have h4 := side_near hU hPu (s := s / 2 ^ (r * G.n)) (K := K₃) (by have := hs.1; positivity) hl (by rw [hφ', e1])
      (fun u hu => hgood _ (by have := hs.1; positivity) h2 u hu)
    rwa [show s / 2 ^ (r * G.n) / 2 ^ (h * G.n) = s / 2 ^ ((h + r) * G.n) by rw [epow, div_div]] at h4
  obtain ⟨j, -, ϑ, hl, s, hs, h1⟩ := (hPl.boundary hU hc hg z).1 hz
  rcases h1 with ⟨h1 | h1, rfl⟩ | ⟨h1, rfl⟩
  · obtain ⟨b', hb', h2⟩ := sides a (Or.inl rfl) j ϑ hl h1 s hs
    exact ⟨b', hb', h2.mono (by gcongr; linarith)⟩
  · obtain ⟨b', hb', h2⟩ := sides b (Or.inr rfl) j ϑ hl h1 s hs
    exact ⟨b', hb', h2.mono (by gcongr; linarith)⟩
  · obtain ⟨b', hb', h2⟩ := sides a (Or.inl rfl) j ϑ hl h1 1 ⟨zero_le_one, le_rfl⟩
    have hw1 : b - a < 1 := by linarith [hc.lt']
    have hw0 : 0 < b - a := by linarith [hc.lt]
    have h3 := G.cap_near hPu (s := 1 / 2 ^ ((h + r) * G.n)) (θ := ϑ) (θ' := ϑ + s * ((b - a) / 2 ^ ((h + r) * G.n))) (by positivity) (by
      have h5 : 0 ≤ s * ((b - a) / 2 ^ ((h + r) * G.n)) := by have := hs.1; positivity
      rw [add_sub_cancel_left, abs_of_nonneg h5, mul_div_assoc']
      gcongr; nlinarith [hs.1, hs.2])
    refine ⟨b', hb', (h3.trans hPu h2).mono ?_⟩
    nlinarith

/-- **[Jas26b, Proposition 11.6].** There is an absolute constant `C'` such that for `p ≥ p⋆`, at the center of a component `H` in a chain with
denominators at most `p`, and `l = ⌈4 L²⌉`, there is a piecewise smooth Jordan curve `J` in `Ω_l = ℂ \ (P̄_l ∪ ⋃_{i ≠ 1} Δ_i)` with `P_l` inside
(winding number `± 1`) and all `Δ_i`, `i ≠ 1`, outside (winding number `0`), whose length in the hyperbolic metric of `Ω_l` is at most `B^{C'}`,
`B = exp √L`. The constants `C'`, `p⋆` are chosen before the component, so `k`, `n`, `l` do not enter. -/
theorem prop_11_6 (hU : Uniformization) (hJI : JordanIndex) (hO : OuterBoundary) (hC : 1 ≤ C) : ∃ C' ps : ℝ, 1 ≤ C' ∧ 1 ≤ ps ∧ ∀ p : ℝ, ps ≤ p →
    ∀ G : Rays C p, G.Input → G.Portrait → ∀ a b : ℝ, G.Cons 1 a b → G.w 1 ∈ G.Sec a b → ∀ g, G.IsCap a b g →
      ∃ J : ℝ → ℂ, PwSmooth J ∧ J 0 = J 1 ∧ InjOn J (Ico 0 1) ∧
        (∀ t ∈ Icc (0 : ℝ) 1, J t ∈ (closure (G.Pl a b ⌈4 * Lp p ^ 2⌉₊) ∪ ⋃ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, G.Δ i)ᶜ) ∧
        (∀ z ∈ closure (G.Pl a b ⌈4 * Lp p ^ 2⌉₊), wind J z = 1 ∨ wind J z = -1) ∧
        (∀ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, ∀ z ∈ G.Δ i, wind J z = 0) ∧
        len (closure (G.Pl a b ⌈4 * Lp p ^ 2⌉₊) ∪ ⋃ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, G.Δ i)ᶜ J ≤ ENNReal.ofReal (Bp p ^ C') := by
  obtain ⟨C₁₉, ps, hC₁₉, hps, hnear⟩ := gamma_near hU hC
  obtain ⟨C₁₈, C', hC₁₈, hC', hloop⟩ := loop_quant hU hJI hO hC hC₁₉
  obtain ⟨ps', hps', hpL⟩ := exists_pstar (C₁₈ + 1)
  refine ⟨C', max ps ps', hC', hps.trans (le_max_left _ _), fun p hp G hI hP a b hc hw g hg => ?_⟩
  have hp1 : 1 ≤ p := (hps.trans (le_max_left _ _)).trans hp
  have hx := hpL p ((le_max_right _ _).trans hp)
  obtain ⟨gl, H, hPl⟩ := exists_Pl hU hP hc hw hg ⌈4 * Lp p ^ 2⌉₊
  obtain ⟨P, hPu⟩ := G.exists_Y hU (⌈C₁₈ * √(Lp p)⌉₊ * G.n)
  have hL0 : 0 ≤ Lp p := Real.log_nonneg (by linarith)
  have hxL : √(Lp p) ^ 2 = Lp p := Real.sq_sqrt hL0
  have hhl : (⌈C₁₈ * √(Lp p)⌉₊ : ℝ) + 2 * Lp p ^ 2 ≤ ⌈4 * Lp p ^ 2⌉₊ := by
    have h1 := (Nat.ceil_lt_add_one (show 0 ≤ C₁₈ * √(Lp p) by positivity)).le
    have h2 := Nat.le_ceil (4 * Lp p ^ 2)
    set x := √(Lp p)
    have h0 : 2 ≤ x := by linarith
    have h4 : (C₁₈ + 1) * x ≤ x * x := by gcongr
    have h5 : 1 ≤ x ^ 2 := by nlinarith
    have h3 : x ^ 2 ≤ Lp p ^ 2 := by rw [← hxL]; nlinarith
    linarith
  exact hloop p G.toDyn hp1 G.k_le P hPu _ hPl.opn hPl.bdd hPl.conn
    (hnear p ((le_max_left _ _).trans hp) G hI hP a b hc hw g hg _ _ hhl gl H hPl P hPu)

end Rays
end MLC.ArmLoop

end PartU
