/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Real

@[expose] public section

/-! # Collars, Flow

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near

open Cyc (E)

/-! ## The flow of `a V` and the return near it -/

lemma E_eq (x : ℂ) : (1 - E x) * exp (2 * π * I * x) = 1 := by
  rw [E, sub_sub_cancel, ← exp_add]; simp

/-- If `E(x₀) e^{at} ≠ 1` for `t ≥ 0`, the solution of `y' = a V(y)`, `y(0) = x₀`, exists for all `t ≥ 0` and tends to an integer. -/
lemma flow_exists {a x₀ : ℂ} (ha : a.re < 0) (h : ∀ t : ℝ, 0 ≤ t → E x₀ * exp (a * t) ≠ 1) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ (y : ℝ → ℂ) (T : ℝ), 0 < T ∧ y 0 = x₀ ∧ (∀ t, 0 ≤ t → HasDerivAt y (a * Vinf (y t)) t) ∧ ∃ m : ℤ, ‖y T - m‖ < ρ := by
  have hpi := two_pi_I_ne'
  set e : ℝ → ℂ := fun t => E x₀ * exp (a * t)
  have hec : Continuous e := by fun_prop
  have hed : ∀ t, HasDerivAt e (a * e t) t := fun t => by
    have h1 : HasDerivAt (fun t : ℝ => a * (t : ℂ)) a t := by simpa using (hasDerivAt_id' t).ofReal_comp.const_mul a
    exact (h1.cexp.const_mul (E x₀)).congr_deriv (by simp only [e]; ring)
  have hne : ∀ t : ℝ, 1 - e |t| ≠ 0 := fun t h0 => h _ (abs_nonneg t) (sub_eq_zero.1 h0).symm
  set g : ℝ → ℂ := fun t => a / (2 * π * I) * (e |t| / (1 - e |t|))
  have hgc : Continuous g :=
    continuous_const.mul ((hec.comp continuous_abs).div (continuous_const.sub (hec.comp continuous_abs)) hne)
  set y : ℝ → ℂ := fun t => x₀ + ∫ u in (0 : ℝ)..t, g u
  have hy0 : y 0 = x₀ := by simp [y]
  have hyd : ∀ t, HasDerivAt y (g t) t := fun t =>
    (intervalIntegral.integral_hasDerivAt_right (hgc.intervalIntegrable _ _) (hgc.stronglyMeasurableAtFilter _ _)
      hgc.continuousAt).const_add x₀
  have hne' : ∀ t : ℝ, 0 ≤ t → 1 - e t ≠ 0 := fun t ht => by have := hne t; rwa [abs_of_nonneg ht] at this
  have key : ∀ t : ℝ, 0 ≤ t → exp (-(2 * π * I * y t)) = 1 - e t := by
    intro T hT
    have hd : ∀ t : ℝ, 0 ≤ t → HasDerivAt (fun t => exp (-(2 * π * I * y t)) / (1 - e t)) 0 t := fun t ht => by
      have h1 := (((hyd t).const_mul (2 * π * I)).neg.cexp).div ((hed t).const_sub 1) (hne' t ht)
      refine h1.congr_deriv ?_
      have h2 := hne' t ht
      simp only [g]; rw [abs_of_nonneg ht]
      field_simp; ring
    have h1 := constant_of_has_deriv_right_zero (a := 0) (b := T) (f := fun t => exp (-(2 * π * I * y t)) / (1 - e t))
      (fun t ht => (hd t ht.1).continuousAt.continuousWithinAt) (fun t ht => (hd t ht.1).hasDerivWithinAt) T ⟨hT, le_rfl⟩
    have h2 : exp (-(2 * π * I * y 0)) / (1 - e 0) = 1 := by
      have : 1 - e 0 = exp (-(2 * π * I * y 0)) := by simp [e, hy0, E]
      rw [this, div_self (exp_ne_zero _)]
    rwa [h2, div_eq_one_iff_eq (hne' T hT)] at h1
  have hlim : Tendsto e atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    have h1 : (fun t => ‖e t‖) = fun t : ℝ => ‖E x₀‖ * Real.exp (a.re * t) := by
      funext t; simp only [e]; rw [norm_mul, norm_exp]; simp
    rw [h1]
    have h2 : Tendsto (fun t : ℝ => a.re * t) atTop atBot := tendsto_id.const_mul_atTop_of_neg ha
    simpa using (Real.tendsto_exp_atBot.comp h2).const_mul ‖E x₀‖
  have hlog : Tendsto (fun t => log (1 - e t) / (2 * π * I)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun t => 1 - e t) atTop (𝓝 1) := by simpa using hlim.const_sub 1
    have h2 := ((continuousAt_clog one_mem_slitPlane).tendsto.comp h1).div_const (2 * π * I)
    simpa using h2
  obtain ⟨T, hT1, hT2⟩ := ((Metric.tendsto_nhds.1 hlog ρ hρ).and (eventually_gt_atTop (0 : ℝ))).exists
  refine ⟨y, T, hT2, hy0, fun t ht => (hyd t).congr_deriv ?_, ?_⟩
  · have h1 := key t ht
    have h2 := hne' t ht
    have h3 : exp (2 * π * I * y t) = 1 / (1 - e t) := by
      rw [← h1, exp_neg, one_div, inv_inv]
    simp only [g]; rw [abs_of_nonneg ht, Vinf, h3]; field_simp; ring
  · have h1 := key T hT2.le
    rw [← exp_log (hne' T hT2.le), exp_eq_exp_iff_exists_int] at h1
    obtain ⟨m, hm⟩ := h1
    refine ⟨-m, ?_⟩
    have h2 : y T - ((-m : ℤ) : ℂ) = -(log (1 - e T) / (2 * π * I)) := by
      push_cast; field_simp; linear_combination -hm
    rw [h2, norm_neg]; simpa using hT1

namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ}

/-- `s = log (μ - 1)` at `μ = e^{a/J}` -/
noncomputable def sA (J : ℝ) (a : ℂ) : ℂ := log (1 - exp (a / J)) + π * I

lemma one_sub_slit {J : ℝ} (hJ : 0 < J) {a : ℂ} (ha : a.re < 0) : 1 - exp (a / J) ∈ slitPlane := by
  refine Or.inl ?_
  have h1 := re_le_norm (exp (a / J))
  have h2 : ‖exp (a / J)‖ < 1 := by
    rw [norm_exp, Real.exp_lt_one_iff, div_ofReal_re]; exact div_neg_of_neg_of_pos ha hJ
  rw [sub_re, one_re]; linarith

lemma exp_sA {J : ℝ} (hJ : 0 < J) {a : ℂ} (ha : a.re < 0) : exp (sA J a) = exp (a / J) - 1 := by
  rw [sA, exp_add, exp_pi_mul_I, exp_log (slitPlane_ne_zero (one_sub_slit hJ ha))]; ring

lemma sA_neg_one {J : ℝ} (hJ : 0 < J) : sA J (-1) = sJ J := by
  rw [sA, sJ]
  have : (1 - exp ((-1 : ℂ) / J)) = ((1 - Real.exp (-1 / J) : ℝ) : ℂ) := by push_cast; rfl
  rw [this, ofReal_log (kap_pos hJ).le]

lemma sA_scale {J : ℝ} (hJ : 0 < J) {r : ℝ} (hr : 0 < r) : sA J (-r) = sJ (J / r) := by
  rw [← sA_neg_one (by positivity), sA, sA]
  have : (J : ℂ) ≠ 0 := by exact_mod_cast hJ.ne'
  have : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have e : (-(r : ℂ)) / J = -1 / ((J / r : ℝ) : ℂ) := by push_cast; field_simp
  rw [e]

lemma kapA_bound {J : ℝ} (hJ : 0 < J) {a : ℂ} (h : ‖a‖ ≤ J) : ‖exp (a / J) - 1 - a / J‖ ≤ ‖a‖ ^ 2 / J ^ 2 ∧
    ‖exp (a / J) - 1‖ ≤ 2 * ‖a‖ / J := by
  have e : ‖a / J‖ = ‖a‖ / J := by rw [norm_div, norm_real, Real.norm_of_nonneg hJ.le]
  have h1 : ‖a / J‖ ≤ 1 := by rw [e, div_le_one hJ]; exact h
  refine ⟨?_, ?_⟩
  · have := norm_exp_sub_one_sub_id_le h1; rwa [e, div_pow] at this
  · have := norm_exp_sub_one_le h1; rw [e] at this; rwa [mul_div_assoc]

lemma sA_re_lt {J R r : ℝ} (hJ : 0 < J) (hJR : R ≤ J) (hJr : 2 * R * Real.exp (-r) < J) {a : ℂ} (ha : a.re < 0) (h : ‖a‖ ≤ R) :
    (sA J a).re < r := by
  have h1 : Real.exp (sA J a).re = ‖exp (a / J) - 1‖ := by rw [← norm_exp, exp_sA hJ ha]
  rw [← Real.exp_lt_exp, h1]
  refine ((kapA_bound hJ (h.trans hJR)).2).trans_lt ?_
  rw [div_lt_iff₀ hJ]
  have h2 : 2 * R * Real.exp (-r) * Real.exp r = 2 * R := by rw [mul_assoc, ← Real.exp_add]; simp
  have := mul_lt_mul_of_pos_right hJr (Real.exp_pos r)
  nlinarith

/-- cutoffs for `μ = e^{a/J}`, `|a| ≤ R` -/
lemma sA_cutoff {p : Cyc C Λ × ℂ × ℤ → Prop} (h : ∀ᶠ x in lim C Λ, p x) (R : ℝ) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ R ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ a : ℂ, a.re < 0 → ‖a‖ ≤ R →
      ∀ i, p (Z, sA J a, i) := by
  obtain ⟨N, r, H⟩ := eventually_lim.1 h
  refine ⟨N, max (max 1 R) (2 * R * Real.exp (-r) + 1), (le_max_left _ _).trans (le_max_left _ _),
    (le_max_right _ _).trans (le_max_left _ _), fun Z hk J hJ a ha haR i => H Z _ i hk ?_⟩
  have h1 := (le_max_left _ _).trans hJ
  have h2 := (le_max_right _ _).trans hJ
  have h3 := (le_max_left _ _).trans h1
  exact sA_re_lt (by linarith) ((le_max_right _ _).trans h1) (by linarith) ha haR

/-- the return -/
noncomputable def F (Z : Cyc C Λ) (s z : ℂ) : ℂ := (f (Z.c s))^[Z.n] z

lemma chart_F (hs : s.re < Λ) (i : ℤ) (z : ℂ) :
    Z.chart i s (Z.F s z) = Z.chart i s z + exp s * Z.V i s (Z.chart i s z) := by
  rw [V, mul_div_cancel₀ _ (exp_ne_zero s), ret_n, of_chart hs, F, chart]; ring

/-- comparison of the return with the flow; the explicit scale of [Jas26b, Lemma 16.1(a)] -/
lemma follow (hC : 0 < C) (hS : Schottky) {a : ℂ} (ha : a.re < 0) {y : ℝ → ℂ} {T : ℝ} (hT : 0 < T)
    (hy : ∀ t, 0 ≤ t → HasDerivAt y (a * Vinf (y t)) t) {η : ℝ} (hη : 0 < η) :
    ∃ (N : ℕ) (J₀ ε : ℝ), 1 ≤ J₀ ∧ 0 < ε ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ i z,
      ‖Z.chart i (sA J a) z - y 0‖ ≤ ε → ‖Z.chart i (sA J a) ((Z.F (sA J a))^[⌊T * J⌋₊] z) - y T‖ ≤ η := by
  have hyc : ContinuousOn y (Icc 0 T) := fun t ht => (hy t ht.1).continuousAt.continuousWithinAt
  obtain ⟨A₀, hA₀⟩ := (isCompact_Icc.image_of_continuousOn hyc).isBounded.exists_norm_le
  obtain ⟨A, hA1, hA⟩ : ∃ A : ℝ, 1 ≤ A ∧ ∀ t ∈ Icc 0 T, ‖y t‖ ≤ A :=
    ⟨max 1 A₀, le_max_left _ _, fun t ht => (hA₀ _ (mem_image_of_mem _ ht)).trans (le_max_right _ _)⟩
  -- bounds of `V`
  have hVc : Continuous Vinf := continuous_iff_continuousAt.2 fun y => (hasDerivAt_Vinf y).continuousAt
  obtain ⟨B₀, hB₀⟩ := ((isCompact_closedBall (0 : ℂ) (A + 1)).image hVc).isBounded.exists_norm_le
  obtain ⟨L₀, hL₀⟩ := ((isCompact_closedBall (0 : ℂ) (A + 1)).image (f := fun x : ℂ => exp (2 * π * I * x))
    (by fun_prop)).isBounded.exists_norm_le
  obtain ⟨B, hB1, hB⟩ : ∃ B : ℝ, 1 ≤ B ∧ ∀ x ∈ closedBall (0 : ℂ) (A + 1), ‖Vinf x‖ ≤ B :=
    ⟨max 1 B₀, le_max_left _ _, fun x hx => (hB₀ _ (mem_image_of_mem _ hx)).trans (le_max_right _ _)⟩
  obtain ⟨L, hL1, hL⟩ : ∃ L : ℝ, 1 ≤ L ∧ ∀ x ∈ closedBall (0 : ℂ) (A + 1), ∀ x' ∈ closedBall (0 : ℂ) (A + 1),
      ‖Vinf x - Vinf x'‖ ≤ L * ‖x - x'‖ :=
    ⟨max 1 L₀, le_max_left _ _, fun x hx x' hx' => (convex_closedBall (0 : ℂ) (A + 1)).norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun x _ => (hasDerivAt_Vinf x).hasDerivWithinAt)
      (fun x hx => (hL₀ _ (mem_image_of_mem _ hx)).trans (le_max_right _ _)) hx' hx⟩
  set q := ‖a‖
  have hq : 0 ≤ q := norm_nonneg a
  have hyA : ∀ t ∈ Icc 0 T, y t ∈ closedBall (0 : ℂ) (A + 1) := fun t ht =>
    mem_closedBall_zero_iff.2 ((hA t ht).trans (by linarith))
  have hylip : ∀ t ∈ Icc 0 T, ∀ t' ∈ Icc 0 T, ‖y t - y t'‖ ≤ q * B * |t - t'| := fun t ht t' ht' => by
    have := (convex_Icc (0 : ℝ) T).norm_image_sub_le_of_norm_hasDerivWithin_le (f := y) (f' := fun t => a * Vinf (y t)) (C := q * B)
      (fun u (hu : u ∈ Icc 0 T) => (hy u hu.1).hasDerivWithinAt) (fun u (hu : u ∈ Icc 0 T) => by rw [norm_mul]; gcongr; exact hB _ (hyA u hu)) ht' ht
    simpa using this
  -- one step of the flow
  have hstep : ∀ t t', 0 ≤ t → t ≤ t' → t' ≤ T → ‖y t' - y t - (t' - t : ℝ) * (a * Vinf (y t))‖ ≤ q ^ 2 * L * B * (t' - t) ^ 2 := by
    intro t t' h0 h1 h2
    have := (convex_Icc t t').norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun u : ℝ => y u - (u : ℂ) * (a * Vinf (y t)))
      (f' := fun u => a * Vinf (y u) - 1 * (a * Vinf (y t))) (C := q * (L * (q * B * (t' - t))))
      (fun u (hu : u ∈ Icc t t') => ((hy u (h0.trans hu.1)).sub ((hasDerivAt_id' u).ofReal_comp.mul_const _)).hasDerivWithinAt) (fun u (hu : u ∈ Icc t t') => by
        rw [one_mul, ← mul_sub, norm_mul]
        have hu' : u ∈ Icc 0 T := ⟨h0.trans hu.1, hu.2.trans h2⟩
        have ht' : t ∈ Icc 0 T := ⟨h0, h1.trans h2⟩
        have h3 := (hL _ (hyA u hu') _ (hyA t ht')).trans (mul_le_mul_of_nonneg_left (hylip u hu' t ht') (by linarith))
        rw [abs_of_nonneg (by linarith [hu.1])] at h3
        refine mul_le_mul_of_nonneg_left (h3.trans ?_) hq
        have : u - t ≤ t' - t := by linarith [hu.2]
        have h5 : 0 ≤ q * B := by positivity
        gcongr) ⟨le_rfl, h1⟩ ⟨h1, le_rfl⟩
    rw [Real.norm_of_nonneg (by linarith)] at this
    calc _ = _ := by congr 1; push_cast; ring
      _ ≤ _ := this
      _ = _ := by ring
  -- constants
  set M := q * L
  set K := Real.exp (M * T)
  have hK : 0 < K := Real.exp_pos _
  set m := min (η / 2) 1
  have hm : 0 < m := by positivity
  set ε := m / (4 * K)
  have hε : 0 < ε := by positivity
  set θ := m / (4 * K * T)
  have hθ : 0 < θ := by positivity
  set ε' := min 1 (θ / (2 * (q + 1)))
  have hε' : 0 < ε' := by positivity
  set W := q ^ 2 * (B + 1) + q ^ 2 * L * B
  have hW : 0 ≤ W := by positivity
  obtain ⟨N, J₁, h1, h2, H⟩ := sA_cutoff ((prop_15_6_a (C := C) (Λ := Λ) hC hS (A := A + 1) (ε := ε') (by linarith) hε').and (lim_s Λ)) q
  refine ⟨N, max J₁ (max (2 * W / θ) (2 * q * B / η)), ε, h1.trans (le_max_left _ _), hε, fun Z hk J hJ i z hz => ?_⟩
  have g1 := (le_max_left _ _).trans hJ
  have g2 := (le_max_left _ _).trans ((le_max_right _ _).trans hJ)
  have g3 := (le_max_right _ _).trans ((le_max_right _ _).trans hJ)
  have hJ0 : 0 < J := by linarith
  rw [div_le_iff₀ hθ] at g2
  rw [div_le_iff₀ hη] at g3
  have hZ := H Z hk J g1 a ha le_rfl i
  simp only at hZ
  obtain ⟨hV, hs⟩ := hZ
  set s := sA J a
  have hκ := kapA_bound hJ0 (a := a) (by linarith : q ≤ J)
  have hexp : exp s = exp (a / J) - 1 := exp_sA hJ0 ha
  set τ := 1 / J
  have hτ : 0 < τ := by positivity
  have hWτ : W * τ ≤ θ / 2 := by simp only [τ]; rw [mul_one_div, div_le_iff₀ hJ0]; linarith
  have hqε : q * ε' ≤ θ / 2 := by
    have h3 : ε' ≤ θ / (2 * (q + 1)) := min_le_right _ _
    rw [le_div_iff₀ (by positivity)] at h3
    nlinarith
  set x : ℕ → ℂ := fun j => Z.chart i s ((Z.F s)^[j] z)
  have hxs : ∀ j, x (j + 1) = x j + exp s * Z.V i s (x j) := fun j => by
    simp only [x]; rw [Function.iterate_succ_apply', chart_F hs]
  have main : ∀ j : ℕ, j * τ ≤ T → ‖x j - y (j * τ)‖ ≤ (ε + j * τ * θ) * Real.exp (M * (j * τ)) := by
    intro j
    induction j with
    | zero => intro _; simpa [x] using hz
    | succ j ih =>
      intro hj
      have ej : ((j + 1 : ℕ) : ℝ) * τ = j * τ + τ := by push_cast; ring
      rw [ej] at hj ⊢
      have hj0 : 0 ≤ (j : ℝ) * τ := by positivity
      have hjT : (j : ℝ) * τ ≤ T := by linarith
      have h3 := ih hjT
      -- the point stays in the disk
      have h4 : (ε + j * τ * θ) * Real.exp (M * (j * τ)) ≤ 1 := by
        have h5 : Real.exp (M * (j * τ)) ≤ K := Real.exp_le_exp.2 (by gcongr)
        calc _ ≤ (ε + T * θ) * K := by gcongr
          _ = m / 2 := by simp only [ε, θ]; field_simp; ring
          _ ≤ 1 := by linarith [min_le_right (η / 2) 1]
      have hyj := hyA _ ⟨hj0, hjT⟩
      have hyj' := hA _ ⟨hj0, hjT⟩
      have hxA : x j ∈ closedBall (0 : ℂ) (A + 1) := by
        rw [mem_closedBall_zero_iff]
        have := norm_add_le (x j - y (j * τ)) (y (j * τ))
        rw [sub_add_cancel] at this; linarith
      have hVx := (hV _ (mem_closedBall_zero_iff.1 hxA)).1
      have hε1 : ε' ≤ 1 := min_le_left _ _
      have hVB : ‖Z.V i s (x j)‖ ≤ B + 1 := by
        have := norm_add_le (Z.V i s (x j) - Vinf (x j)) (Vinf (x j))
        rw [sub_add_cancel] at this; linarith [hB _ hxA]
      have hfl := hstep (j * τ) (j * τ + τ) hj0 (by linarith) hj
      rw [add_sub_cancel_left] at hfl
      have eτ : (τ : ℂ) * a = a / J := by simp only [τ]; push_cast; ring
      have dec : x (j + 1) - y (j * τ + τ) = (x j - y (j * τ)) + (exp s - a / J) * Z.V i s (x j)
          + τ * (a * (Z.V i s (x j) - Vinf (x j))) + τ * (a * (Vinf (x j) - Vinf (y (j * τ))))
          - (y (j * τ + τ) - y (j * τ) - (τ : ℂ) * (a * Vinf (y (j * τ)))) := by
        rw [hxs, ← eτ]; ring
      have n1 : ‖(exp s - a / J) * Z.V i s (x j)‖ ≤ q ^ 2 * (B + 1) * τ * τ := by
        rw [norm_mul, hexp]
        calc _ ≤ q ^ 2 / J ^ 2 * (B + 1) := by gcongr; exact hκ.1
          _ = _ := by simp only [τ]; field_simp
      have n2 : ‖(τ : ℂ) * (a * (Z.V i s (x j) - Vinf (x j)))‖ ≤ τ * (q * ε') := by
        rw [norm_mul, norm_mul, norm_real, Real.norm_of_nonneg hτ.le]; gcongr
      have n3 : ‖(τ : ℂ) * (a * (Vinf (x j) - Vinf (y (j * τ))))‖ ≤ τ * (q * (L * ‖x j - y (j * τ)‖)) := by
        rw [norm_mul, norm_mul, norm_real, Real.norm_of_nonneg hτ.le]; gcongr; exact hL _ hxA _ hyj
      set v := ‖x j - y (j * τ)‖
      have h5 : ‖x (j + 1) - y (j * τ + τ)‖ ≤ (1 + M * τ) * v + τ * θ := by
        rw [dec]
        have t1 := norm_sub_le ((x j - y (j * τ)) + (exp s - a / J) * Z.V i s (x j)
          + τ * (a * (Z.V i s (x j) - Vinf (x j))) + τ * (a * (Vinf (x j) - Vinf (y (j * τ)))))
          (y (j * τ + τ) - y (j * τ) - (τ : ℂ) * (a * Vinf (y (j * τ))))
        have t2 := norm_add_le ((x j - y (j * τ)) + (exp s - a / J) * Z.V i s (x j)
          + τ * (a * (Z.V i s (x j) - Vinf (x j)))) (τ * (a * (Vinf (x j) - Vinf (y (j * τ)))))
        have t3 := norm_add_le ((x j - y (j * τ)) + (exp s - a / J) * Z.V i s (x j)) (τ * (a * (Z.V i s (x j) - Vinf (x j))))
        have t4 := norm_add_le (x j - y (j * τ)) ((exp s - a / J) * Z.V i s (x j))
        have t5 : q ^ 2 * (B + 1) * τ * τ + q ^ 2 * L * B * τ ^ 2 = W * τ * τ := by simp only [W]; ring
        have t6 : W * τ * τ ≤ θ / 2 * τ := by gcongr
        have t7 : τ * (q * ε') ≤ τ * (θ / 2) := by gcongr
        have t8 : (1 + M * τ) * v = v + τ * (q * (L * v)) := by simp only [M]; ring
        rw [t8]; linarith
      have h6 : 1 + M * τ ≤ Real.exp (M * τ) := by linarith [Real.add_one_le_exp (M * τ)]
      have h7 : 1 ≤ Real.exp (M * (j * τ + τ)) := Real.one_le_exp (by positivity)
      have h8 : Real.exp (M * (j * τ + τ)) = Real.exp (M * τ) * Real.exp (M * (j * τ)) := by rw [← Real.exp_add]; congr 1; ring
      calc _ ≤ _ := h5
        _ ≤ Real.exp (M * τ) * ((ε + j * τ * θ) * Real.exp (M * (j * τ))) + τ * θ * Real.exp (M * (j * τ + τ)) := by
          refine add_le_add ?_ (le_mul_of_one_le_right (by positivity) h7)
          gcongr
        _ = _ := by rw [h8]; ring
  have hfl : (⌊T * J⌋₊ : ℝ) ≤ T * J := Nat.floor_le (by positivity)
  have hfl2 : T * J < ⌊T * J⌋₊ + 1 := Nat.lt_floor_add_one _
  set j := ⌊T * J⌋₊
  have hjT : (j : ℝ) * τ ≤ T := by simp only [τ]; rw [mul_one_div, div_le_iff₀ hJ0]; exact hfl
  have hj0 : 0 ≤ (j : ℝ) * τ := by positivity
  have h3 := main j hjT
  have h4 : (ε + j * τ * θ) * Real.exp (M * (j * τ)) ≤ η / 2 := by
    have h5 : Real.exp (M * (j * τ)) ≤ K := Real.exp_le_exp.2 (by gcongr)
    calc _ ≤ (ε + T * θ) * K := by gcongr
      _ = m / 2 := by simp only [ε, θ]; field_simp; ring
      _ ≤ η / 2 := by linarith [min_le_left (η / 2) 1]
  have h5 := hylip _ ⟨hj0, hjT⟩ T ⟨hT.le, le_rfl⟩
  have h6 : |(j : ℝ) * τ - T| ≤ τ := by
    rw [abs_le]; constructor
    · have : T ≤ (j + 1) * τ := by simp only [τ]; rw [mul_one_div, le_div_iff₀ hJ0]; exact hfl2.le
      linarith
    · linarith
  have h7 : q * B * |(j : ℝ) * τ - T| ≤ η / 2 := by
    calc _ ≤ q * B * τ := by gcongr
      _ ≤ _ := by simp only [τ]; rw [mul_one_div, div_le_iff₀ hJ0]; linarith
  have h8 := norm_add_le (x j - y (j * τ)) (y (j * τ) - y T)
  rw [sub_add_sub_cancel] at h8
  linarith

/-- near a point of the cycle the return contracts, on a disk whose size in the chart does not depend on `k`, `J` -/
lemma trap (hC : 0 < C) (hS : Schottky) {a : ℂ} (ha : a.re < 0) : ∃ r > 0, ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧
    ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ i z, ‖Z.chart i (sA J a) z‖ ≤ r →
      ∀ m : ℕ, ‖Z.chart i (sA J a) ((Z.F (sA J a))^[m] z)‖ ≤ r := by
  have hq : 0 < ‖a‖ := norm_pos_iff.2 fun h => by rw [h] at ha; simp at ha
  set q := ‖a‖
  set p := -a.re
  have hp : 0 < p := by simp only [p]; linarith
  have hpq : p ≤ q := by have := abs_re_le_norm a; rw [abs_of_neg ha] at this; exact this
  set η := p / (4 * q)
  have hη : 0 < η := by positivity
  obtain ⟨r₀, hr₀, hr₁⟩ : ∃ r > 0, ∀ x : ℂ, ‖x‖ < r → ‖exp (2 * π * I * x) - 1‖ < η / 2 := by
    have h1 : ContinuousAt (fun x : ℂ => exp (2 * π * I * x)) 0 := by fun_prop
    obtain ⟨r, hr, h⟩ := Metric.continuousAt_iff.1 h1 (η / 2) (by positivity)
    exact ⟨r, hr, fun x hx => by simpa [dist_eq_norm_sub] using h (by simpa using hx)⟩
  set r := min (r₀ / 2) 1
  have hr : 0 < r := by positivity
  obtain ⟨N, J₁, h1, h2, H⟩ := sA_cutoff ((prop_15_6_a (C := C) (Λ := Λ) hC hS (A := 1) (ε := η / 2) le_rfl (by positivity)).and
    (lim_s Λ)) q
  refine ⟨r, hr, N, max J₁ (2 * q), h1.trans (le_max_left _ _), fun Z hk J hJ i z hz m => ?_⟩
  have g1 := (le_max_left _ _).trans hJ
  have g2 := (le_max_right _ _).trans hJ
  have hJ0 : 0 < J := by linarith
  have hZ := H Z hk J g1 a ha le_rfl i
  simp only at hZ
  obtain ⟨hV, hs⟩ := hZ
  set s := sA J a
  have hexp : exp s = exp (a / J) - 1 := exp_sA hJ0 ha
  have hκ := (kapA_bound hJ0 (a := a) (by linarith : q ≤ J)).2
  rw [← hexp] at hκ
  have hμ : ‖1 + exp s‖ ≤ 1 - p / (2 * J) := by
    rw [hexp, add_sub_cancel, norm_exp, div_ofReal_re]
    have h3 : |a.re / J| ≤ 1 := by
      rw [abs_div, abs_of_pos hJ0, div_le_one hJ0]; exact (abs_re_le_norm a).trans (by linarith)
    have h4 := (abs_le.1 (Real.abs_exp_sub_one_sub_id_le h3)).2
    have h5 : a.re / J = -(p / J) := by simp only [p]; ring
    rw [h5] at h4 ⊢
    have h6 : p / J ≤ 1 / 2 := by rw [div_le_div_iff₀ hJ0 (by norm_num)]; linarith
    have h7 : 0 < p / J := by positivity
    have h8 : p / (2 * J) = p / J / 2 := by field_simp
    rw [h8]; nlinarith
  have hV0 : Z.V i s 0 = 0 := by
    have h3 := chart_F (Z := Z) hs i (Z.w i s)
    have h4 : Z.F s (Z.w i s) = Z.w i s := by rw [F, iter_w hs, Z.per]
    have h5 : Z.chart i s (Z.w i s) = 0 := by simp [chart]
    rw [h4, h5, zero_add] at h3
    exact (mul_eq_zero.1 h3.symm).resolve_left (exp_ne_zero s)
  have hVx : ∀ x : ℂ, ‖x‖ ≤ r → ‖Z.V i s x - x‖ ≤ η * ‖x‖ := fun x hx => by
    have := (convex_closedBall (0 : ℂ) r).norm_image_sub_le_of_norm_hasDerivWithin_le (f := fun x => Z.V i s x - x)
      (f' := fun x => deriv (Z.V i s) x - 1) (C := η) (x := 0) (y := x)
      (fun u _ => (((V_diff i s) u).hasDerivAt.sub (hasDerivAt_id' u)).hasDerivWithinAt) (fun u hu => by
        rw [mem_closedBall_zero_iff] at hu
        have h3 := (hV u (hu.trans (min_le_right _ _))).2
        have h4 := hr₁ u (hu.trans_lt ((min_le_left _ _).trans_lt (by linarith)))
        have h5 := norm_add_le (deriv (Z.V i s) u - exp (2 * π * I * u)) (exp (2 * π * I * u) - 1)
        rw [sub_add_sub_cancel] at h5; linarith) (by simpa using hr.le) (by simpa using hx)
    simpa [hV0] using this
  induction m with
  | zero => simpa using hz
  | succ m ih =>
    rw [Function.iterate_succ_apply', chart_F hs]
    set x := Z.chart i s ((Z.F s)^[m] z)
    have e : x + exp s * Z.V i s x = (1 + exp s) * x + exp s * (Z.V i s x - x) := by ring
    rw [e]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h3 : 2 * q / J * η = p / (2 * J) := by simp only [η]; field_simp; norm_num
    calc _ ≤ (1 - p / (2 * J)) * ‖x‖ + 2 * q / J * (η * ‖x‖) := by gcongr; exact hVx x ih
      _ = ‖x‖ := by rw [← mul_assoc, h3]; ring
      _ ≤ r := ih

lemma orbit_bounded {c z : ℂ} {n : ℕ} (hn : 0 < n) {R : ℝ} (m₀ : ℕ) (h : ∀ m : ℕ, ‖((f c)^[n])^[m + m₀] z‖ ≤ R) :
    Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z) := by
  have hc : ∀ r : ℕ, Continuous ((f c)^[r]) := fun r => Continuous.iterate (by unfold f; fun_prop) r
  have h1 : Bornology.IsBounded ((⋃ r ∈ Finset.range n, (f c)^[r] '' closedBall 0 R) ∪
      (fun m : ℕ => (f c)^[m] z) '' (Finset.range (n * m₀) : Set ℕ)) := by
    refine Bornology.IsBounded.union ?_ (Set.Finite.isBounded ((Finset.finite_toSet _).image _))
    exact (Bornology.isBounded_biUnion_finset _).2 fun r _ => ((isCompact_closedBall 0 R).image (hc r)).isBounded
  refine h1.subset ?_
  rintro _ ⟨m, rfl⟩
  by_cases hm : m < n * m₀
  · exact Or.inr ⟨m, by simpa using hm, rfl⟩
  · left
    push Not at hm
    have h2 := Nat.div_add_mod m n
    have h3 : m₀ ≤ m / n := (Nat.le_div_iff_mul_le hn).2 (by rwa [mul_comm])
    simp only [mem_iUnion, exists_prop]
    refine ⟨m % n, Finset.mem_range.2 (Nat.mod_lt _ hn), ((f c)^[n])^[m / n] z, ?_, ?_⟩
    · have := h (m / n - m₀); rw [Nat.sub_add_cancel h3] at this; simpa using this
    · rw [← Function.iterate_mul, ← Function.iterate_add_apply, add_comm, h2]

/-- If the orbit of `x₀` under the flow of `a V` tends to an integer, the points near `x₀` in the charts are attracted to the cycle. -/
theorem attract (hC : 0 < C) (hS : Schottky) {a x₀ : ℂ} (ha : a.re < 0) (h : ∀ t : ℝ, 0 ≤ t → E x₀ * exp (a * t) ≠ 1) :
    ∃ (N : ℕ) (J₀ ε : ℝ), 1 ≤ J₀ ∧ 0 < ε ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ i z,
      ‖Z.chart i (sA J a) z - x₀‖ ≤ ε → Bornology.IsBounded (range fun m : ℕ => (f (Z.c (sA J a)))^[m] z) := by
  obtain ⟨r, hr, N₁, J₁, h1, H1⟩ := trap (C := C) (Λ := Λ) hC hS ha
  obtain ⟨y, T, hT, hy0, hy, m, hm⟩ := flow_exists ha h (ρ := r / 4) (by positivity)
  obtain ⟨N₂, J₂, ε, h2, hε, H2⟩ := follow (C := C) (Λ := Λ) hC hS ha hT hy (η := r / 4) (by positivity)
  have hη : 0 < min (r / 8) (1 / 4) := by positivity
  obtain ⟨N₃, J₃, h3, -, H3⟩ := sA_cutoff (((Metric.tendsto_nhds.1 (pos_tendsto (C := C) (Λ := Λ) hC hS m) _ hη).and
    (Metric.tendsto_nhds.1 (ratio_int (C := C) (Λ := Λ) hC hS m) _ hη)).and (lim_s Λ)) ‖a‖
  refine ⟨max N₁ (max N₂ N₃), max J₁ (max J₂ J₃), ε, h1.trans (le_max_left _ _), hε, fun Z hk J hJ i z hz => ?_⟩
  simp only [max_le_iff] at hk hJ
  have g3 := H3 Z hk.2.2 J hJ.2.2 a ha le_rfl i
  simp only at g3
  obtain ⟨⟨g4, g5⟩, hs⟩ := g3
  rw [← hy0] at hz
  have g6 := H2 Z hk.2.1 J hJ.2.1 i z hz
  set s := sA J a
  set z' := (Z.F s)^[⌊T * J⌋₊] z
  rw [dist_eq_norm_sub] at g4 g5
  have hd := δ_ne (Z := Z) hs i
  have hd' := δ_ne (Z := Z) hs (i + m * Z.h)
  have e1 : Z.chart (i + m * Z.h) s z' * (Z.δ (i + m * Z.h) s / Z.δ i s) = Z.chart i s z' - Z.pos i m s := by
    rw [chart, chart, pos]; field_simp; ring
  have g7 : ‖Z.chart i s z' - Z.pos i m s‖ ≤ 5 * r / 8 := by
    have t1 := norm_add₃_le (a := Z.chart i s z' - y T) (b := y T - m) (c := m - Z.pos i m s)
    rw [sub_add_sub_cancel, sub_add_sub_cancel, norm_sub_rev (m : ℂ)] at t1
    linarith [g4.le.trans (min_le_left _ _)]
  have g8 : 3 / 4 ≤ ‖Z.δ (i + m * Z.h) s / Z.δ i s‖ := by
    have t1 := norm_sub_norm_le (1 : ℂ) (1 - Z.δ (i + m * Z.h) s / Z.δ i s)
    rw [sub_sub_cancel, norm_one, norm_sub_rev] at t1
    linarith [g5.le.trans (min_le_right _ _)]
  have g9 : ‖Z.chart (i + m * Z.h) s z'‖ ≤ r := by
    rw [← e1, norm_mul] at g7
    nlinarith [norm_nonneg (Z.chart (i + m * Z.h) s z')]
  have g10 := H1 Z hk.1 J hJ.1 (i + m * Z.h) z' g9
  refine orbit_bounded Z.n_pos (R := ‖Z.w (i + m * Z.h) s‖ + ‖Z.δ (i + m * Z.h) s‖ * r) ⌊T * J⌋₊ fun q => ?_
  have g11 := g10 q
  have e2 : (Z.F s)^[q] z' = ((f (Z.c s))^[Z.n])^[q + ⌊T * J⌋₊] z := by
    simp only [z']; rw [← Function.iterate_add_apply]; rfl
  rw [e2] at g11
  rw [← of_chart hs (i + m * Z.h) (((f (Z.c s))^[Z.n])^[q + ⌊T * J⌋₊] z)]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul]; gcongr

end Cyc
end MLC.Near
