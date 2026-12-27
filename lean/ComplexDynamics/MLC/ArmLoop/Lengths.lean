/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Nets

@[expose] public section

/-! # ArmLoop, Lengths

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartL

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

lemma sq_le_exp {x : ℝ} (hx : 0 ≤ x) : x ^ 2 ≤ 2 * Real.exp x := by
  have := Real.quadratic_le_exp_of_nonneg hx; linarith

lemma pow_two_bounds {C₁₈ x : ℝ} (hC : 0 ≤ C₁₈) (hx : 0 ≤ x) :
    Real.exp (C₁₈ * x / 2) ≤ 2 ^ ⌈C₁₈ * x⌉₊ ∧ (2 : ℝ) ^ ⌈C₁₈ * x⌉₊ ≤ 2 * Real.exp (C₁₈ * x) := by
  have h0 : 0 ≤ C₁₈ * x := by positivity
  have h1 := Nat.le_ceil (C₁₈ * x)
  have h2 := (Nat.ceil_lt_add_one h0).le
  have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9
  have e : (2 : ℝ) ^ ⌈C₁₈ * x⌉₊ = Real.exp (⌈C₁₈ * x⌉₊ * Real.log 2) := by rw [Real.exp_natCast_mul, Real.exp_log two_pos]
  rw [e]
  constructor
  · rw [Real.exp_le_exp]; nlinarith
  · calc Real.exp (⌈C₁₈ * x⌉₊ * Real.log 2) ≤ Real.exp (Real.log 2 + C₁₈ * x) := by rw [Real.exp_le_exp]; nlinarith
      _ = _ := by rw [Real.exp_add, Real.exp_log two_pos]

/-- the two conditions on `h` -/
lemma numeric₁ {C A₀ C₁₉ x lk M : ℝ} (hC : 1 ≤ C) (hA₀ : 1 ≤ A₀) (hC₁₉ : 1 ≤ C₁₉) (hx1 : 1 ≤ x) (hlk : lk ≤ 2 * Real.exp x)
    (hM : (128 * C * Real.exp 7 + 2 * A₀ + 8 * π * C * Real.exp 5) * Real.exp ((2 * C₁₉ + 1) * x) ≤ M) :
    32 / (1 / (4 * C)) * Real.exp (2 * (C₁₉ * x) + 7) + A₀ * lk < 2 * π * M ∧
      ¬ (M * Real.log 2 ≤ 4 * π * C * Real.exp (C₁₉ * x + 5)) := by
  have hC0 : 0 < C := by linarith
  have hπ := Real.pi_gt_three
  have he7 : Real.exp (2 * (C₁₉ * x) + 7) ≤ Real.exp 7 * Real.exp ((2 * C₁₉ + 1) * x) := by
    rw [← Real.exp_add, Real.exp_le_exp]; nlinarith
  have he5 : Real.exp (C₁₉ * x + 5) ≤ Real.exp 5 * Real.exp ((2 * C₁₉ + 1) * x) := by
    rw [← Real.exp_add, Real.exp_le_exp]; nlinarith
  have hex : Real.exp x ≤ Real.exp ((2 * C₁₉ + 1) * x) := by rw [Real.exp_le_exp]; nlinarith
  set e := Real.exp ((2 * C₁₉ + 1) * x) with he
  have he0 : 0 < e := Real.exp_pos _
  have h4 : 0 < π * C * Real.exp 5 * e := by positivity
  have h7 : 0 < (128 * C * Real.exp 7 + 2 * A₀) * e := by positivity
  have hM0 : 0 < M := lt_of_lt_of_le (by positivity) hM
  constructor
  · have h1 : 32 / (1 / (4 * C)) = 128 * C := by field_simp; norm_num
    rw [h1]
    have h2 : 128 * C * Real.exp (2 * (C₁₉ * x) + 7) ≤ 128 * C * (Real.exp 7 * e) := by gcongr
    have h3 : A₀ * lk ≤ A₀ * (2 * e) := by gcongr; exact hlk.trans (by gcongr)
    have h5 : M ≤ 2 * π * M := by nlinarith
    linarith
  · intro hc
    have h2 : 4 * π * C * Real.exp (C₁₉ * x + 5) ≤ 4 * π * C * (Real.exp 5 * e) := by gcongr
    have l1 := Real.log_two_gt_d9
    have h9 : 8 * (π * C * Real.exp 5 * e) < M := by linarith
    have h10 : M * 0.6 ≤ M * Real.log 2 := by gcongr; linarith
    linarith

/-- the length -/
lemma numeric₂ {C₁₈ C₁₉ K₁ x lk N h : ℝ} (hC₁₉ : 1 ≤ C₁₉) (hK₁ : 1 ≤ K₁) (hx1 : 1 ≤ x) (hlk0 : 0 ≤ lk) (hlk : lk ≤ 2 * Real.exp x) (_hh0 : 0 ≤ h)
    (hh : h ≤ 2 * Real.exp (C₁₈ * x)) (hN : N ≤ h * (K₁ * lk)) (hc₂0 : 0 ≤ Real.log (32 * π * Real.exp 3 * K₁)) :
    4 * (N * (2 * π * Real.sinh (C₁₉ * x + 3))) ≤ Real.exp x ^ (C₁₈ + 1 + C₁₉ + Real.log (32 * π * Real.exp 3 * K₁)) := by
  have hπ := Real.pi_pos
  have hsinh : Real.sinh (C₁₉ * x + 3) ≤ Real.exp 3 * Real.exp (C₁₉ * x) / 2 := by
    rw [Real.sinh_eq, ← Real.exp_add, add_comm 3]; linarith [Real.exp_pos (-(C₁₉ * x + 3))]
  rw [← Real.exp_mul]
  have hsinh0 : 0 ≤ Real.sinh (C₁₉ * x + 3) := Real.sinh_nonneg_iff.2 (by positivity)
  have hN' : N ≤ 2 * Real.exp (C₁₈ * x) * (K₁ * (2 * Real.exp x)) := hN.trans (by gcongr)
  calc 4 * (N * (2 * π * Real.sinh (C₁₉ * x + 3)))
      ≤ 4 * (2 * Real.exp (C₁₈ * x) * (K₁ * (2 * Real.exp x)) * (2 * π * (Real.exp 3 * Real.exp (C₁₉ * x) / 2))) := by gcongr
    _ ≤ (32 * π * Real.exp 3 * K₁) * (Real.exp (C₁₈ * x) * Real.exp x * Real.exp (C₁₉ * x)) := by
        have : 0 ≤ π * Real.exp 3 * K₁ * (Real.exp (C₁₈ * x) * Real.exp x * Real.exp (C₁₉ * x)) := by positivity
        linarith
    _ = Real.exp (Real.log (32 * π * Real.exp 3 * K₁) + (C₁₈ * x + x + C₁₉ * x)) := by
        rw [Real.exp_add, Real.exp_add, Real.exp_add, Real.exp_log (by positivity)]
    _ ≤ _ := by rw [Real.exp_le_exp]; nlinarith

/-- **[Jas26b, Proposition 11.6], the second part of the proof**: from the closeness (11.2) of `Γ_l = ∂P_l` to `Σ_h`, `h = ⌈C₁₈ √L⌉`, to the
curve. `C₁₈` depends only on `C` and `C₁₉`. -/
theorem loop_quant (hU : Uniformization) (hJI : JordanIndex) (hO : OuterBoundary) {C : ℝ} (hC : 1 ≤ C) {C₁₉ : ℝ} (hC₁₉ : 1 ≤ C₁₉) :
    ∃ C₁₈ C' : ℝ, 1 ≤ C₁₈ ∧ 1 ≤ C' ∧ ∀ (p : ℝ) (G : Dyn C), 1 ≤ p → (G.D.k : ℝ) ≤ p → ∀ (P : ℂ → ℂ),
      Univ (G.Wm (⌈C₁₈ * √(Lp p)⌉₊ * G.n))ᶜ P → ∀ Pl : Set ℂ, IsOpen Pl → Bornology.IsBounded Pl → IsConnected Pl →
        (∀ z ∈ frontier Pl, ∃ b ∈ Sh (2 ^ ⌈C₁₈ * √(Lp p)⌉₊), Near P (C₁₉ * √(Lp p)) z (G.β 1 b)) →
      ∃ J : ℝ → ℂ, PwSmooth J ∧ J 0 = J 1 ∧ InjOn J (Ico 0 1) ∧
        (∀ t ∈ Icc (0 : ℝ) 1, J t ∈ (closure Pl ∪ ⋃ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, G.Δ i)ᶜ) ∧
        (∀ z ∈ closure Pl, wind J z = 1 ∨ wind J z = -1) ∧ (∀ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, ∀ z ∈ G.Δ i, wind J z = 0) ∧
        len (closure Pl ∪ ⋃ i : {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}, G.Δ i)ᶜ J ≤ ENNReal.ofReal (Bp p ^ C') := by
  obtain ⟨A₀, hA₀, hvar⟩ := Dyn.var_S₀ hC
  obtain ⟨K₁, hK₁, hnet⟩ := Dyn.net hC
  have hC0 : 0 < C := by linarith
  have hπ := Real.pi_pos
  set Λ : ℝ := 128 * C * Real.exp 7 + 2 * A₀ + 8 * π * C * Real.exp 5 with hΛ
  have hΛ1 : 1 ≤ Λ := by
    have : 0 ≤ 128 * C * Real.exp 7 + 8 * π * C * Real.exp 5 := by positivity
    linarith
  set c₀ := Real.log Λ with hc₀
  have hc₀0 : 0 ≤ c₀ := Real.log_nonneg hΛ1
  set C₁₈ := 2 * (2 * C₁₉ + 1 + c₀) with hC₁₈
  set c₂ := Real.log (32 * π * Real.exp 3 * K₁) with hc₂
  have hc₂0 : 0 ≤ c₂ := by
    refine Real.log_nonneg ?_
    have h1 : 1 ≤ Real.exp 3 := Real.one_le_exp (by norm_num)
    have h2 : 1 ≤ 32 * π := by linarith [Real.pi_gt_three]
    exact one_le_mul_of_one_le_of_one_le (one_le_mul_of_one_le_of_one_le h2 h1) hK₁
  refine ⟨C₁₈, C₁₈ + 1 + C₁₉ + c₂, by linarith, by linarith, fun p G hp hkp P hP Pl hPo hPb hPc hΓ => ?_⟩
  set x := √(Lp p) with hx
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hL1 : 1 ≤ Lp p := by
    change 1 ≤ Real.log (10 * p)
    rw [Real.le_log_iff_exp_le (by positivity)]; linarith [Real.exp_one_lt_d9]
  have hx1 : 1 ≤ x := by rw [hx]; exact Real.one_le_sqrt.2 hL1
  have hx0 : 0 ≤ x := by linarith
  have hxL : x ^ 2 = Lp p := Real.sq_sqrt (by linarith)
  have hlogk : Real.log (10 * G.D.k) ≤ 2 * Real.exp x := by
    refine le_trans ?_ (sq_le_exp hx0)
    rw [hxL]; exact Real.log_le_log (by positivity) (by gcongr)
  have hlogk0 : 0 ≤ Real.log (10 * G.D.k) := Real.log_nonneg (by linarith)
  set h := ⌈C₁₈ * x⌉₊ with hh
  obtain ⟨hM1, hM2⟩ := pow_two_bounds (show 0 ≤ C₁₈ by linarith) hx0
  rw [← hh] at hM1 hM2
  -- the main lower bound for `2^h`
  have hΛM : Λ * Real.exp ((2 * C₁₉ + 1) * x) ≤ 2 ^ h := by
    refine le_trans ?_ hM1
    rw [← Real.exp_log (lt_of_lt_of_le one_pos hΛ1), ← Real.exp_add, Real.exp_le_exp, hC₁₈, ← hc₀]
    nlinarith
  obtain ⟨hcond, hsepc⟩ := numeric₁ hC hA₀ hC₁₉ hx1 hlogk hΛM
  obtain ⟨N, hN, hNc, hNn⟩ := hnet G h
  obtain ⟨J, j1, j2, j3, j4, j5, j6, j7⟩ := loop_of_net hO (G.Wm_finite _) (G.Wm_nontrivial _) hP (g := G.β 1) (M := 2 ^ h) (by positivity)
    (G.β_cont 1) (fun b hb => G.Sh_mem hb) (ρ := C₁₉ * x) (by positivity) hN (hNn P hP) hPo hPb hPc hΓ
    (ι := {i : ℤ // ¬ (G.n : ℤ) ∣ i - 1}) (w := fun i => G.w i) (Δ := fun i => G.Δ i) (fun i => G.W_sub _ ⟨i, rfl⟩)
    (fun i => (G.windData h i.2).gw) (fun i => (convex_ball _ _).isPreconnected)
    (fun i => mem_ball_self (div_pos (spacing_pos G.W_finite G.W_nontrivial _) hC0))
    (fun i z hz b hb hnear => hsepc (G.sep hU hC hP hz hb hnear))
    (fun i Φ ℓ hΦ hΦe hℓ hℓe u v b b' hu hv hb hb' e1 e2 hd =>
      no_winding hJI (G.windData h i.2) (r := 1 / (4 * C)) (by positivity) (by rw [div_le_one (by positivity)]; linarith)
        (fun b hb P hP h0 => G.inj_at_arm hC hb hP h0) hP hΦ hΦe hℓ hℓe (hvar G i i.2 ℓ hℓ hℓe) (by push_cast; exact hcond) hu hv hb hb' e1 e2 hd)
  refine ⟨J, j1, j2, j3, j4, j5, j6, j7.trans ?_⟩
  rw [show (4 : ℝ≥0∞) = ENNReal.ofReal 4 by norm_num, ← ENNReal.ofReal_mul (by norm_num)]
  refine ENNReal.ofReal_le_ofReal ?_
  exact numeric₂ hC₁₉ hK₁ hx1 hlogk0 hlogk (by positivity) hM2 hNc hc₂0

end MLC.ArmLoop

end PartL
