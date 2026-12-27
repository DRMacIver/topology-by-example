/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.SmallParameters

@[expose] public section

/-! # Visits, Annuli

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

section
variable {C Λ : ℝ}

lemma exp_eq_one_small {a : ℂ} (ha : ‖a‖ < 2 * π) (h : exp a = 1) : a = 0 := by
  by_contra hne
  have h1 := Passage.hq_mul a
  rw [h, sub_self] at h1
  exact (mul_ne_zero hne (Passage.hq_ne ha)) h1

/-- (16.1) along a sequence -/
lemma vis_lim (hC : 0 < C) (hS : Schottky) {U : Filter ℕ} {Z : ℕ → Sat C Λ} {J j i : ℕ → ℕ} {σ : ℕ → ℂ} {σ₀ : ℂ}
    {K : Set ℂ} (hK : IsCompact K) (hKc : K ⊆ cover) (hk : Tendsto (fun ν => (Z ν).k) U atTop)
    (hJ : Tendsto J U atTop) (hσK : ∀ᶠ ν in U, σ ν ∈ K) (hσ : Tendsto σ U (𝓝 σ₀)) (hσ₀ : σ₀ ∈ cover) {d : ℝ}
    (hd : 0 < d) (hd1 : d ≤ 1) (hj : ∀ᶠ ν in U, j ν ≤ J ν) (hjd : Tendsto (fun ν => (j ν : ℝ) / J ν) U (𝓝 d))
    (hi : ∀ᶠ ν in U, i ν ≤ (Z ν).n) :
    Tendsto (fun ν => vis (Z ν).toCyc (j ν) (i ν) (br (σ ν - Real.log (J ν)))) U (𝓝 (X (σ₀ + Real.log d))) := by
  have hX : Tendsto (fun ν => X (σ ν + Real.log ((j ν : ℝ) / J ν))) U (𝓝 (X (σ₀ + Real.log d))) := by
    have h1 : Tendsto (fun ν => σ ν + ((Real.log ((j ν : ℝ) / J ν) : ℝ) : ℂ)) U (𝓝 (σ₀ + Real.log d)) :=
      hσ.add ((continuous_ofReal.tendsto _).comp (hjd.log hd.ne'))
    exact (X_deriv (cover_add_log hσ₀ hd hd1)).continuousAt.tendsto.comp h1
  have h0 : Tendsto (fun ν => vis (Z ν).toCyc (j ν) (i ν) (br (σ ν - Real.log (J ν)))
      - X (σ ν + Real.log ((j ν : ℝ) / J ν))) U (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨k₀, J₀, h⟩ := prop_16_3 (C := C) (Λ := Λ) hC hS hK hKc (half_pos hd) (by linarith) (half_pos hε)
    filter_upwards [hk.eventually_ge_atTop k₀, hJ.eventually_ge_atTop (max J₀ 1), hσK, hj, hi,
      hjd.eventually_const_lt (half_lt_self hd)] with ν h1 h2 h3 h4 h5 h6
    have hJ1 : 0 < J ν := lt_of_lt_of_le one_pos ((le_max_right _ _).trans h2)
    have hJ0 : (0 : ℝ) < J ν := by exact_mod_cast hJ1
    have hj0 : 0 < j ν := by
      rcases Nat.eq_zero_or_pos (j ν) with h | h
      · rw [h, Nat.cast_zero, zero_div] at h6; linarith
      · exact h
    rw [lt_div_iff₀ hJ0] at h6
    have h7 := h (Z ν) h1 (J ν) ((le_max_left _ _).trans h2) (σ ν - Real.log (J ν)) (by rwa [sub_add_cancel])
      (j ν) h6.le h4 (i ν) h5
    have h8 := add_log_div hj0 hJ1 (σ ν - Real.log (J ν))
    rw [sub_add_cancel] at h8
    rw [dist_zero_right, h8]
    exact h7.trans_lt (by linarith)
  simpa using h0.add hX

lemma br_atBot {U : Filter ℕ} {J : ℕ → ℕ} {σ : ℕ → ℂ} (hJ : Tendsto J U atTop) (hσK : ∀ᶠ ν in U, σ ν ∈ cover) :
    Tendsto (fun ν => (br (σ ν - Real.log (J ν))).re) U atBot := by
  rw [tendsto_atBot]
  intro r
  obtain ⟨J₀, -, h⟩ := small_param r
  filter_upwards [hJ.eventually_ge_atTop J₀, hσK] with ν h1 h2
  exact (h _ h1 _ (by rwa [sub_add_cancel])).2.le

lemma exp_br_eq {J : ℕ} (hJ : 0 < J) {σ : ℂ} (h : ‖exp (σ - Real.log J)‖ ≤ 1) :
    exp (br (σ - Real.log J)) = exp (exp σ / J) - 1 := by
  rw [exp_br (h.trans_lt one_lt_two_pi), exp_sub_log hJ]

/-- `J(μ - 1) → a` -/
lemma mul_param_lim {U : Filter ℕ} {J : ℕ → ℕ} {σ : ℕ → ℂ} {σ₀ : ℂ} (hJ : Tendsto J U atTop)
    (hσK : ∀ᶠ ν in U, σ ν ∈ cover) (hσ : Tendsto σ U (𝓝 σ₀)) :
    Tendsto (fun ν => (J ν : ℂ) * exp (br (σ ν - Real.log (J ν)))) U (𝓝 (exp σ₀)) := by
  have hJr : Tendsto (fun ν => (J ν : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hJ
  have h1 : Tendsto (fun ν => (J ν : ℂ) * exp (br (σ ν - Real.log (J ν))) - exp (σ ν)) U (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun ν => (2 * π) ^ 2 / (J ν : ℝ)) ?_ (hJr.const_div_atTop _)
    obtain ⟨J₀, hJ₀, h⟩ := small_param 0
    filter_upwards [hJ.eventually_ge_atTop J₀, hσK] with ν h2 h3
    have hJ1 : 0 < J ν := by omega
    have hJc : (J ν : ℂ) ≠ 0 := by exact_mod_cast hJ1.ne'
    have h4 := (h _ h2 _ (by rwa [sub_add_cancel])).1
    have h5 := Passage.mul_exp_sub hJ1 h4
    rw [exp_sub_log hJ1, mul_div_cancel₀ _ hJc] at h5
    rw [exp_br_eq hJ1 h4]
    refine h5.trans ?_
    have := Passage.norm_exp_lt h3
    gcongr
  simpa using h1.add ((continuous_exp.tendsto σ₀).comp hσ)

/-- the closed annulus `a₀ ≤ |a| ≤ A`, lifted to `𝒜` -/
noncomputable def ann (a₀ A : ℝ) : Set ℂ := Icc (Real.log a₀) (Real.log A) ×ℂ Icc (-π) π

lemma ann_compact (a₀ A : ℝ) : IsCompact (ann a₀ A) := isCompact_Icc.reProdIm isCompact_Icc

lemma ann_cover {a₀ A : ℝ} (hA0 : 0 < A) (hA : A < 2 * π) : ann a₀ A ⊆ cover := fun _ hσ =>
  lt_of_le_of_lt hσ.1.2 (Real.log_lt_log hA0 hA)

lemma log_mem_ann {a₀ A : ℝ} (ha₀ : 0 < a₀) {a : ℂ} (h1 : a₀ ≤ ‖a‖) (h2 : ‖a‖ ≤ A) : Complex.log a ∈ ann a₀ A := by
  refine ⟨?_, by rw [mem_preimage, Complex.log_im]; exact ⟨(neg_pi_lt_arg a).le, arg_le_pi a⟩⟩
  rw [mem_preimage, Complex.log_re]
  exact ⟨Real.log_le_log ha₀ h1, Real.log_le_log (ha₀.trans_le h1) h2⟩

set_option maxHeartbeats 800000 in
/-- The visit `u_J` is a new point, away from `a = 0`: the core of Lemma 16.4. -/
lemma visit_new (hC : 0 < C) (hS : Schottky) {K : Set ℂ} (hK : IsCompact K) (hKc : K ⊆ cover) :
    ∃ k₀ J₀ : ℕ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ σ ∈ K, ∀ β : ℕ, β < J * Z.n →
      (f (Z.c (br (σ - Real.log J))))^[J * Z.n] 0 ≠ (f (Z.c (br (σ - Real.log J))))^[β] 0 := by
  by_contra hcon
  push Not at hcon
  choose Z hk J hJ σ hσ β hβ heq using fun ν : ℕ => hcon ν ν
  set U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hk' : Tendsto (fun ν => (Z ν).k) U atTop := (tendsto_atTop_mono hk tendsto_id).mono_left hU
  have hJ' : Tendsto J U atTop := (tendsto_atTop_mono hJ tendsto_id).mono_left hU
  have hJr : Tendsto (fun ν => (J ν : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hJ'
  have hJ1 : ∀ᶠ ν in U, 0 < J ν := hJ'.eventually_gt_atTop 0
  obtain ⟨σ₀, hσ₀, hσl⟩ := exists_ulim_mem U hK (Eventually.of_forall hσ)
  have hσc : ∀ᶠ ν in U, σ ν ∈ cover := Eventually.of_forall fun ν => hKc (hσ ν)
  set s : ℕ → ℂ := fun ν => br (σ ν - Real.log (J ν)) with hs
  have hsb : Tendsto (fun ν => (s ν).re) U atBot := br_atBot hJ' hσc
  have hsΛ : ∀ᶠ ν in U, (s ν).re < Λ := hsb.eventually_lt_atBot Λ
  set a := exp σ₀ with ha
  have ha2 : ‖a‖ < 2 * π := Passage.norm_exp_lt (hKc hσ₀)
  have ha0 : a ≠ 0 := exp_ne_zero _
  have hJs : Tendsto (fun ν => (J ν : ℂ) * exp (s ν)) U (𝓝 a) := mul_param_lim hJ' hσc hσl
  have hlim : ∀ {j i : ℕ → ℕ} {d : ℝ}, 0 < d → d ≤ 1 → (∀ᶠ ν in U, j ν ≤ J ν) →
      Tendsto (fun ν => (j ν : ℝ) / J ν) U (𝓝 d) → (∀ᶠ ν in U, i ν ≤ (Z ν).n) →
      Tendsto (fun ν => vis (Z ν).toCyc (j ν) (i ν) (s ν)) U (𝓝 (X (σ₀ + Real.log d))) :=
    fun hd hd1 h1 h2 h3 => vis_lim hC hS hK hKc hk' hJ' (Eventually.of_forall hσ) hσl (hKc hσ₀) hd hd1 h1 h2 h3
  -- `u_J`
  have hJJ : Tendsto (fun ν => (J ν : ℝ) / J ν) U (𝓝 1) := by
    refine tendsto_const_nhds.congr' (hJ1.mono fun ν h => ?_)
    have : (J ν : ℝ) ≠ 0 := by exact_mod_cast h.ne'
    exact (div_self this).symm
  have huJ : Tendsto (fun ν => vis (Z ν).toCyc (J ν) 0 (s ν)) U (𝓝 (X σ₀)) := by
    have := hlim (j := J) (i := fun _ => 0) one_pos le_rfl (Eventually.of_forall fun _ => le_rfl) hJJ
      (Eventually.of_forall fun _ => Nat.zero_le _)
    simpa using this
  -- `z_β = u_{l,i}`
  let l : ℕ → ℕ := fun ν => β ν / (Z ν).n
  let i : ℕ → ℕ := fun ν => β ν % (Z ν).n
  have hli : ∀ ν, l ν * (Z ν).n + i ν = β ν := fun ν => by rw [mul_comm]; exact Nat.div_add_mod _ _
  have hiN : ∀ ν, i ν < (Z ν).n := fun ν => Nat.mod_lt _ (Z ν).n_pos
  have hlJ : ∀ ν, l ν < J ν := fun ν => Nat.div_lt_of_lt_mul (by rw [mul_comm]; exact hβ ν)
  obtain ⟨d, hd, hdl⟩ := exists_ulim_mem U (x := fun ν => (l ν : ℝ) / J ν) (K := Icc 0 1) isCompact_Icc
    (hJ1.mono fun ν h => ⟨by positivity, div_le_one_of_le₀ (by exact_mod_cast (hlJ ν).le) (by positivity)⟩)
  rcases eq_or_lt_of_le hd.1 with hd0 | hd0
  · -- `d = 0`: Proposition 15.5(c)
    rw [← hd0] at hdl
    obtain ⟨η, hη, h1⟩ := Cyc.prop_15_5_c (C := C) (Λ := Λ) hC hS (K := ‖X σ₀‖ + 1) (by positivity)
    have h2 := (tendsto_lim (𝓕 := (U : Filter ℕ)) (Z := fun ν => (Z ν).toCyc) (s := s) (fun _ => 0) hk' hsb).eventually h1
    have h3 : Tendsto (fun ν => ((l ν : ℝ) + 3) * ‖exp (s ν)‖) U (𝓝 0) := by
      have h4 : Tendsto (fun ν => ((l ν : ℝ) / J ν + 3 / J ν) * ‖(J ν : ℂ) * exp (s ν)‖) U (𝓝 ((0 + 0) * ‖a‖)) :=
        (hdl.add (hJr.const_div_atTop 3)).mul hJs.norm
      rw [add_zero, zero_mul] at h4
      refine h4.congr' (hJ1.mono fun ν h => ?_)
      have : (J ν : ℝ) ≠ 0 := by exact_mod_cast h.ne'
      rw [norm_mul, Complex.norm_natCast]; field_simp
    obtain ⟨ν, h4, h5, h6⟩ := (h2.and ((h3.eventually_lt_const hη).and (ev_le huJ))).exists
    have h7 := h4 (l ν) h5.le (β ν) (by simp only; rw [← hli ν]; nlinarith [hiN ν])
    simp only at h7
    rw [vis, add_zero, heq ν] at h6
    exact absurd h6 (not_le.2 h7)
  -- `d > 0`
  have hul : Tendsto (fun ν => vis (Z ν).toCyc (l ν) (i ν) (s ν)) U (𝓝 (X (σ₀ + Real.log d))) :=
    hlim hd0 hd.2 (Eventually.of_forall fun ν => (hlJ ν).le) hdl (Eventually.of_forall fun ν => (hiN ν).le)
  set y₀ := X σ₀
  set y₁ := X (σ₀ + Real.log d)
  set A := ‖y₀‖ + ‖y₁‖ + 2 with hA
  have hA0 : 0 < A := by positivity
  have h1 := (tendsto_lim (𝓕 := (U : Filter ℕ)) (Z := fun ν => (Z ν).toCyc) (s := s) (fun _ => 0) hk' hsb).eventually
    (Cyc.prop_15_6_c (C := C) (Λ := Λ) hC hS hA0)
  have h2 : ∀ᶠ ν in U, ∃ m : ℤ, m ∈ Icc (-⌈2 * A + 1⌉) ⌈2 * A + 1⌉ ∧ ((Z ν).n : ℤ) ∣ i ν - (0 + m * (Z ν).h) := by
    filter_upwards [h1, ev_le huJ, ev_le hul, hsΛ] with ν h3 h4 h5 h6
    have hδ0 := norm_pos_iff.2 (Cyc.δ_ne (Z := (Z ν).toCyc) h6 0)
    have hδi := norm_pos_iff.2 (Cyc.δ_ne (Z := (Z ν).toCyc) h6 (i ν))
    rw [vis, hli ν, ← heq ν, norm_div, div_le_iff₀ hδi] at h5
    rw [vis, add_zero, norm_div] at h4
    rw [div_le_iff₀ (by exact hδ0)] at h4
    simp only [Nat.cast_zero] at h3 h4
    obtain ⟨m, hm, hdvd⟩ := h3 (i ν) (by
      set z := (f ((Z ν).c (s ν)))^[J ν * (Z ν).n] 0
      have h7 := norm_sub_le (z - (Z ν).w 0 (s ν)) (z - (Z ν).w (i ν) (s ν))
      rw [sub_sub_sub_cancel_left] at h7
      have h8 : (‖y₀‖ + 1) * ‖(Z ν).δ 0 (s ν)‖ < A * ‖(Z ν).δ 0 (s ν)‖ := by
        apply mul_lt_mul_of_pos_right _ hδ0; linarith [norm_nonneg y₁]
      have h9 : (‖y₁‖ + 1) * ‖(Z ν).δ (i ν) (s ν)‖ < A * ‖(Z ν).δ (i ν) (s ν)‖ := by
        apply mul_lt_mul_of_pos_right _ hδi; linarith [norm_nonneg y₀]
      linarith)
    refine ⟨m, ?_, hdvd⟩
    rw [mem_Icc, ← abs_le]
    exact_mod_cast hm.trans (Int.le_ceil _)
  have h3 : ∀ ν, ∃ m : ℤ, (∃ m : ℤ, m ∈ Icc (-⌈2 * A + 1⌉) ⌈2 * A + 1⌉ ∧ ((Z ν).n : ℤ) ∣ i ν - (0 + m * (Z ν).h)) →
      m ∈ Icc (-⌈2 * A + 1⌉) ⌈2 * A + 1⌉ ∧ ((Z ν).n : ℤ) ∣ i ν - (0 + m * (Z ν).h) := fun ν => by
    by_cases h : ∃ m : ℤ, m ∈ Icc (-⌈2 * A + 1⌉) ⌈2 * A + 1⌉ ∧ ((Z ν).n : ℤ) ∣ i ν - (0 + m * (Z ν).h)
    · obtain ⟨m, hm⟩ := h; exact ⟨m, fun _ => hm⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose m hm using h3
  have hm' := h2.mono fun ν h => hm ν h
  obtain ⟨r, -, hr⟩ := exists_ulim_mem U (x := m) (finite_Icc _ _).isCompact (hm'.mono fun ν h => h.1)
  rw [nhds_discrete, tendsto_pure] at hr
  have hdvd : ∀ᶠ ν in U, ((Z ν).n : ℤ) ∣ i ν - (0 + r * (Z ν).h) := by
    filter_upwards [hm', hr] with ν h4 h5
    rw [← h5]; exact h4.2
  -- `X(a) = r + X(da)`
  have hrel : y₀ = r + y₁ := by
    have hp := fun m : ℤ => (Cyc.pos_tendsto (C := C) (Λ := Λ) hC hS m).comp
      (tendsto_lim (𝓕 := (U : Filter ℕ)) (Z := fun ν => (Z ν).toCyc) (s := s) (fun _ => 0) hk' hsb)
    have h4 := (hp r).add (((hp (r + 1)).sub (hp r)).mul hul)
    have h5 : ((r : ℤ) : ℂ) + (((r + 1 : ℤ) : ℂ) - (r : ℤ)) * y₁ = r + y₁ := by push_cast; ring
    rw [h5] at h4
    refine tendsto_nhds_unique huJ (h4.congr' ?_)
    filter_upwards [hdvd, hsΛ] with ν h6 h7
    simp only [Function.comp_apply]
    have hδ0 := Cyc.δ_ne (Z := (Z ν).toCyc) h7 0
    have hδi := Cyc.δ_ne (Z := (Z ν).toCyc) h7 (0 + r * (Z ν).h)
    rw [vis, hli ν, ← heq ν, vis, add_zero, Cyc.w_congr h6, Cyc.δ_congr h6]
    simp only [Cyc.pos, Nat.cast_zero]
    rw [← sub_div, show (0 : ℤ) + (r + 1) * (Z ν).h = 0 + r * (Z ν).h + (Z ν).h by ring, sub_sub_sub_cancel_right]
    rw [show (Z ν).w (0 + r * (Z ν).h + (Z ν).h) (s ν) - (Z ν).w (0 + r * (Z ν).h) (s ν)
      = (Z ν).δ (0 + r * (Z ν).h) (s ν) from rfl]
    field_simp; ring
  -- `d = 1`
  have hE := congrArg E hrel
  rw [E_period, Passage.E_X (hKc hσ₀), Passage.E_X (cover_add_log (hKc hσ₀) hd0 hd.2), ← ha, exp_add,
    ← ofReal_exp, Real.exp_log hd0, ← ha] at hE
  have hd1 : d = 1 := by
    have h4 : exp (a * (1 - d : ℝ)) = 1 := by
      push_cast; rw [mul_sub, mul_one, exp_sub, hE, div_self (exp_ne_zero _)]
    have h5 := exp_eq_one_small (by
      rw [norm_mul, norm_real, Real.norm_of_nonneg (by linarith [hd.2])]
      exact (mul_le_of_le_one_right (norm_nonneg _) (by linarith)).trans_lt ha2) h4
    have h6 : (1 - d : ℝ) = 0 := by exact_mod_cast (mul_eq_zero.1 h5).resolve_left ha0
    linarith
  have hy : y₁ = y₀ := by simp only [y₁, y₀, hd1, Real.log_one, ofReal_zero, add_zero]
  have hr0 : r = 0 := by
    have h4 : (r : ℂ) = 0 := by rw [hy] at hrel; linear_combination -hrel
    exact_mod_cast h4
  have hi0 : ∀ᶠ ν in U, i ν = 0 := hdvd.mono fun ν h => by
    rw [hr0, zero_mul, add_zero, sub_zero, Int.natCast_dvd_natCast] at h
    exact Nat.eq_zero_of_dvd_of_lt h (hiN ν)
  -- the steps from `u_l` to `u_J`
  set b := a * V y₀ with hb
  have hb0 : b ≠ 0 := by
    refine mul_ne_zero ha0 fun h => ?_
    have h4 : exp (2 * π * I * y₀) = 1 := by
      have := Passage.tpi_ne
      unfold V at h
      exact sub_eq_zero.1 ((div_eq_zero_iff.1 h).resolve_right this)
    have h5 : E y₀ = 0 := by rw [E, exp_neg, h4]; simp
    rw [Passage.E_X (hKc hσ₀)] at h5
    exact exp_ne_zero _ h5
  have hstep : ∀ᶠ ν in U, ∀ q : ℕ, l ν ≤ q → q ≤ J ν →
      ‖(J ν : ℂ) * (vis (Z ν).toCyc (q + 1) 0 (s ν) - vis (Z ν).toCyc q 0 (s ν)) - b‖ ≤ ‖b‖ / 2 := by
    by_contra hns
    rw [← Ultrafilter.eventually_not] at hns
    push Not at hns
    have h4 : ∀ ν, ∃ q : ℕ, (∃ q : ℕ, l ν ≤ q ∧ q ≤ J ν ∧ ‖b‖ / 2 <
        ‖(J ν : ℂ) * (vis (Z ν).toCyc (q + 1) 0 (s ν) - vis (Z ν).toCyc q 0 (s ν)) - b‖) → l ν ≤ q ∧ q ≤ J ν ∧ ‖b‖ / 2 <
        ‖(J ν : ℂ) * (vis (Z ν).toCyc (q + 1) 0 (s ν) - vis (Z ν).toCyc q 0 (s ν)) - b‖ := fun ν => by
      by_cases h : ∃ q : ℕ, l ν ≤ q ∧ q ≤ J ν ∧ ‖b‖ / 2 <
        ‖(J ν : ℂ) * (vis (Z ν).toCyc (q + 1) 0 (s ν) - vis (Z ν).toCyc q 0 (s ν)) - b‖
      · obtain ⟨q, hq⟩ := h; exact ⟨q, fun _ => hq⟩
      · exact ⟨0, fun h' => absurd h' h⟩
    choose q hq using h4
    have hq' := hns.mono fun ν h => hq ν h
    have hqd : Tendsto (fun ν => (q ν : ℝ) / J ν) U (𝓝 1) := by
      rw [hd1] at hdl
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hdl tendsto_const_nhds ?_ ?_
      · filter_upwards [hq'] with ν h
        have : (l ν : ℝ) ≤ q ν := by exact_mod_cast h.1
        gcongr
      · filter_upwards [hq'] with ν h
        exact div_le_one_of_le₀ (by exact_mod_cast h.2.1) (by positivity)
    have h5 := hlim (j := q) (i := fun _ => 0) one_pos le_rfl (hq'.mono fun ν h => h.2.1) hqd
      (Eventually.of_forall fun _ => Nat.zero_le _)
    rw [Real.log_one, ofReal_zero, add_zero] at h5
    have h6 := V_lim (𝓕 := U) hC hS (Z := fun ν => (Z ν).toCyc) (s := s) (fun _ => 0) hk' hsb h5
    have h7 := ((hJs.mul h6).sub_const b).norm
    rw [← hb, sub_self, norm_zero] at h7
    obtain ⟨ν, h8, h9, h10⟩ := ((h7.eventually_lt_const (half_pos (norm_pos_iff.2 hb0))).and (hq'.and hsΛ)).exists
    refine absurd h8 (not_lt.2 ?_)
    have h11 := h9.2.2.le
    rw [vis_succ h10] at h11
    rw [Cyc.V, mul_assoc, mul_div_cancel₀ _ (exp_ne_zero _)]; exact h11
  obtain ⟨ν, h4, h5, h6⟩ := (hstep.and (hi0.and hsΛ)).exists
  have h7 : vis (Z ν).toCyc (J ν) 0 (s ν) = vis (Z ν).toCyc (l ν) 0 (s ν) := by
    have := hli ν
    rw [h5, add_zero] at this
    rw [vis, vis, add_zero, add_zero, heq ν, this]
  have h8 := Finset.sum_range_sub (fun q => vis (Z ν).toCyc (l ν + q) 0 (s ν)) (J ν - l ν)
  rw [Nat.add_sub_cancel' (hlJ ν).le, add_zero, h7, sub_self] at h8
  set N := J ν - l ν with hN
  have hN0 : 0 < N := Nat.sub_pos_of_lt (hlJ ν)
  have h9 : ∑ q ∈ Finset.range N, ((J ν : ℂ) * (vis (Z ν).toCyc (l ν + (q + 1)) 0 (s ν)
      - vis (Z ν).toCyc (l ν + q) 0 (s ν)) - b) = -(N * b) := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, h8]; simp
  have h10 := (norm_sum_le (Finset.range N) (fun q => (J ν : ℂ) * (vis (Z ν).toCyc (l ν + (q + 1)) 0 (s ν)
      - vis (Z ν).toCyc (l ν + q) 0 (s ν)) - b)).trans (Finset.sum_le_card_nsmul _ _ (‖b‖ / 2) fun q hq => by
        have := Finset.mem_range.1 hq
        exact h4 (l ν + q) (by omega) (by omega))
  rw [h9, norm_neg, norm_mul, Complex.norm_natCast, Finset.card_range, nsmul_eq_mul] at h10
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN0
  have hbp := norm_pos_iff.2 hb0
  nlinarith [mul_pos hNr hbp]

/-- **Lemma 16.4** of [Jas26b], first assertion, away from the root -/
lemma distinct_annulus (hC : 0 < C) (hS : Schottky) {K : Set ℂ} (hK : IsCompact K) (hKc : K ⊆ cover) :
    ∃ k₀ J₀ : ℕ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ σ ∈ K,
      InjOn (fun l : ℕ => (f (Z.c (br (σ - Real.log J))))^[l] 0) (Iic (J * Z.n)) := by
  obtain ⟨k₀, J₀, h⟩ := visit_new (C := C) (Λ := Λ) hC hS hK hKc
  refine ⟨k₀, J₀, fun Z hk J hJ σ hσ => ?_⟩
  have key : ∀ α α' : ℕ, α < α' → α' ≤ J * Z.n → (f (Z.c (br (σ - Real.log J))))^[α] 0
      ≠ (f (Z.c (br (σ - Real.log J))))^[α'] 0 := by
    intro α α' h1 h2 h3
    have h4 := congrArg (f (Z.c (br (σ - Real.log J))))^[J * Z.n - α'] h3
    rw [← Function.iterate_add_apply, ← Function.iterate_add_apply, Nat.sub_add_cancel h2] at h4
    exact h Z hk J hJ σ hσ (J * Z.n - α' + α) (by omega) h4.symm
  intro α h1 α' h2 h3
  rcases lt_trichotomy α α' with h4 | h4 | h4
  · exact absurd h3 (key _ _ h4 h2)
  · exact h4
  · exact absurd h3.symm (key _ _ h4 h1)

end

end MLC.Visits
