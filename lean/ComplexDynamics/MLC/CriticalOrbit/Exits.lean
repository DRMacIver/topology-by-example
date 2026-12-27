/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Area

@[expose] public section

/-! # CriticalOrbit, Exits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal

namespace MLC.Crit
variable {𝒰 : Ultrafilter ℕ}

/-! ## 5. Infinite area near an exit point -/

/-- `1/x` is not integrable at the end of an interval. -/
lemma lintegral_inv_top {a x₀ c : ℝ} (h : a < x₀) (hc : 0 < c) :
    ∫⁻ x in Ioo a x₀, ENNReal.ofReal (c / (x₀ - x)) = ⊤ := by
  by_contra hne
  have h1 : IntegrableOn (fun x => c / (x₀ - x)) (Ioo a x₀) := by
    refine ⟨(measurable_const.div (measurable_const.sub measurable_id)).aestronglyMeasurable, ?_⟩
    rw [hasFiniteIntegral_iff_ofReal ((ae_restrict_mem measurableSet_Ioo).mono fun x hx =>
      div_nonneg hc.le (by linarith [hx.2]))]
    exact lt_top_iff_ne_top.2 hne
  have h2 : IntervalIntegrable (fun x => (x - x₀)⁻¹) volume a x₀ := by
    rw [intervalIntegrable_iff_integrableOn_Ioo_of_le h.le]
    refine IntegrableOn.congr_fun (f := fun x => -(1 / c) * (c / (x₀ - x))) (h1.const_mul (-(1 / c)))
      (fun x hx => ?_) measurableSet_Ioo
    have h3 : x₀ - x ≠ 0 := by linarith [hx.2]
    have h4 : x - x₀ ≠ 0 := by linarith [hx.2]
    field_simp
    ring
  rcases intervalIntegrable_sub_inv_iff.1 h2 with h3 | h3
  · exact h.ne h3
  · exact h3 right_mem_uIcc

section
variable {ξ : ℂ} {η : ℝ} {Cu cl : ℝ → ℝ} {p : ℕ → ℕ} {E : ℕ → Set ℂ} {b : ℕ → ℕ → ℂ}
  {Q : ℕ → ℂ → ℂ} {ψ : ℕ → ℕ → ℂ → ℂ} {lam : ℕ → ℂ → ℝ} {f : ℂ → ℂ} {K : Set ℂ}

lemma Seq.deriv_ne (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {t : ℂ} (ht : t ∈ Dst) : deriv f t ≠ 0 := by
  intro h0
  obtain ⟨ht1, ht0⟩ := ht
  have hG : DifferentiableOn ℂ (deriv f) (ball 0 1) := L.diff.deriv isOpen_ball
  by_cases hc : ∀ᶠ z in 𝓝 t, deriv f z = deriv f t
  · have h1 := (hG.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_eventuallyEq
      (analyticOnNhd_const (v := deriv f t)) (convex_ball 0 1).isPreconnected ht1 hc
    exact L.der ((h1 (mem_ball_self one_pos)).trans h0)
  · have h6 : 0 < ‖t‖ := norm_pos_iff.2 ht0
    have ht1' := mem_ball_zero_iff.1 ht1
    have hs : ball t (min ‖t‖ (1 - ‖t‖)) ⊆ ball 0 1 := fun x hx => by
      rw [mem_ball_iff_norm] at hx
      have := norm_add_le (x - t) t
      rw [sub_add_cancel] at this
      rw [mem_ball_zero_iff]; linarith [min_le_right ‖t‖ (1 - ‖t‖)]
    obtain ⟨δ, hδ, h7⟩ := hit (lt_min h6 (by linarith)) (fun n => ((H.chart n 0).diff.deriv isOpen_ball).mono hs)
      (hG.mono hs) (fun z hz => L.cc' z (hs hz)) hc
    obtain ⟨n, hn⟩ := h7.exists
    obtain ⟨x, hx, hx'⟩ := hn (mem_ball_self hδ)
    have h8 := (H.chart n 0).metric x (hs hx) (by
      rintro rfl
      rw [mem_ball_iff_norm, zero_sub, norm_neg] at hx
      exact absurd (min_le_left ‖t‖ (1 - ‖t‖)) (not_le.2 hx))
    rw [hx', h0, norm_zero, mul_zero, mul_zero] at h8
    exact zero_ne_one h8

/-- The densities converge near every point of `Ω`. -/
lemma Seq.dens (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {t₀ : ℂ} (ht : t₀ ∈ Dst) :
    CC 𝒰 (fun n z => (lam n z : ℂ)) (f t₀) (((gg ‖t₀‖ * ‖deriv f t₀‖)⁻¹ : ℝ) : ℂ) := by
  have hne := H.deriv_ne L ht
  obtain ⟨ht1, ht0⟩ := ht
  have h0 : 0 < ‖t₀‖ := norm_pos_iff.2 ht0
  have h1 := mem_ball_zero_iff.1 ht1
  -- continuous convergence of the reciprocal in the chart
  have h2 : Tendsto (fun x : ℕ × ℂ => (gg ‖x.2‖ * ‖deriv (ψ x.1 0) x.2‖)⁻¹) ((𝒰 : Filter ℕ) ×ˢ 𝓝 t₀)
      (𝓝 (gg ‖t₀‖ * ‖deriv f t₀‖)⁻¹) := by
    refine Tendsto.inv₀ (Tendsto.mul ?_ (L.cc' t₀ ht1).norm) (mul_pos (gg_pos h0 h1) (norm_pos_iff.2 hne)).ne'
    have h3 : ContinuousAt gg ‖t₀‖ := (gg_cont (a₀ := ‖t₀‖ / 2) (a₁ := 1) (by linarith)).continuousAt
      (Icc_mem_nhds (by linarith) h1)
    exact (h3.tendsto.comp continuous_norm.continuousAt.tendsto).comp tendsto_snd
  refine cc_of fun ε hε => ?_
  have h3 := Metric.tendsto_nhds.1 h2 ε hε
  rw [((𝒰 : Filter ℕ).basis_sets.prod nhds_basis_ball).eventually_iff] at h3
  obtain ⟨⟨A, r⟩, ⟨hA, hr⟩, h4⟩ := h3
  obtain ⟨δ, hδ, h5⟩ := H.near L ht1 (r := min r ‖t₀‖) (lt_min hr h0)
  refine ⟨δ, hδ, ?_⟩
  filter_upwards [hA, h5] with n hnA hn x hx
  obtain ⟨t, ⟨h6, h7⟩, rfl⟩ := hn x hx
  have ht' : t ≠ 0 := by
    rintro rfl
    rw [mem_ball_iff_norm, zero_sub, norm_neg] at h6
    exact absurd (min_le_right r ‖t₀‖) (not_le.2 h6)
  have h8 := h4 (mk_mem_prod hnA (ball_subset_ball (min_le_left _ _) h6))
  have h9 := (H.chart n 0).metric t h7 ht'
  have h10 : lam n (ψ n 0 t) = (gg ‖t‖ * ‖deriv (ψ n 0) t‖)⁻¹ := eq_inv_of_mul_eq_one_left h9
  rw [mem_ball, dist_eq_norm_sub, ← ofReal_sub, norm_real, h10, ← dist_eq_norm_sub]
  exact h8

/-- **Lower bound for the density near an omitted point**: with `Λ` the density at `f t`, `Λ² ≥ c / |f t - e|`. This
replaces Hempel's bound, Lemma 2.1(c). -/
lemma Lim.lower (hS : Near.Schottky) (L : Lim 𝒰 ψ f) {e : ℂ} (he0 : e ≠ 0) (he : e ∉ f '' Dst)
    (hd : ∀ t ∈ Dst, deriv f t ≠ 0) : ∃ c > 0, ∀ t ∈ Dst,
    ‖f t - e‖ ≤ ‖e‖ → c / ‖f t - e‖ ≤ ((gg ‖t‖ * ‖deriv f t‖)⁻¹) ^ 2 := by
  obtain ⟨C, hC, hL⟩ := landau hS
  have hen : 0 < ‖e‖ := norm_pos_iff.2 he0
  refine ⟨4 / (C ^ 2 * ‖e‖), by positivity, fun t ht hle => ?_⟩
  obtain ⟨ht1, ht0⟩ := ht
  have h0 : 0 < ‖t‖ := norm_pos_iff.2 ht0
  have h1 := mem_ball_zero_iff.1 ht1
  have hy : (log t).re < 0 := by rw [log_re]; exact Real.log_neg h0 h1
  let U : ℂ → ℂ := fun w => exp ((log t).re * ((1 + w) / (1 - w)) + (log t).im * I)
  have hne : ∀ w ∈ ball (0 : ℂ) 1, (1 : ℂ) - w ≠ 0 := fun w hw h => by
    rw [sub_eq_zero] at h; rw [← h, mem_ball_zero_iff, norm_one] at hw; exact lt_irrefl _ hw
  have hUm : ∀ w ∈ ball (0 : ℂ) 1, U w ∈ Dst := fun w hw => by
    refine ⟨?_, exp_ne_zero _⟩
    rw [mem_ball_zero_iff, norm_exp, Real.exp_lt_one_iff]
    have h2 : 0 < ((1 + w) / (1 - w)).re := by
      have h3 : ((1 + w) / (1 - w)).re = (1 - ‖w‖ ^ 2) / normSq (1 - w) := by
        rw [div_re, ← add_div]
        have h4 : ‖w‖ ^ 2 = w.re * w.re + w.im * w.im := by rw [Complex.sq_norm, normSq_apply]
        rw [h4]; congr 1; simp; ring
      rw [h3]
      rw [mem_ball_zero_iff] at hw
      exact div_pos (by nlinarith [norm_nonneg w]) (normSq_pos.2 (hne w (mem_ball_zero_iff.2 hw)))
    simp only [add_re, ofReal_re, mul_re, I_re, I_im, ofReal_im]
    nlinarith
  have hU0 : U 0 = t := by
    simp only [U, add_zero, sub_zero, div_one, mul_one, re_add_im]; exact exp_log ht0
  have hUd : ∀ w ∈ ball (0 : ℂ) 1, HasDerivAt U (U w * ((log t).re * ((1 * (1 - w) - (1 + w) * (-1)) / (1 - w) ^ 2))) w :=
    fun w hw => by
      have h2 : HasDerivAt (fun w : ℂ => 1 + w) 1 w := by simpa using (hasDerivAt_id' w).const_add (1 : ℂ)
      have h3 : HasDerivAt (fun w : ℂ => 1 - w) (-1) w := by simpa using (hasDerivAt_id' w).const_sub (1 : ℂ)
      exact (((h2.fun_div h3 (hne w hw)).const_mul ((log t).re : ℂ)).add_const ((log t).im * I)).cexp
  have hUd0 := hUd 0 (mem_ball_self one_pos)
  rw [hU0] at hUd0
  let g : ℂ → ℂ := fun w => 1 - f (U w) / e
  have hfd : ∀ w ∈ ball (0 : ℂ) 1, DifferentiableAt ℂ f (U w) := fun w hw =>
    L.diff.differentiableAt (isOpen_ball.mem_nhds (hUm w hw).1)
  have hgd : DifferentiableOn ℂ g (ball 0 1) := fun w hw =>
    ((((hfd w hw).comp w (hUd w hw).differentiableAt).div_const e).const_sub 1).differentiableWithinAt
  have hg0 : g 0 = (e - f t) / e := by simp only [g, hU0]; field_simp
  have hgn : ‖g 0‖ = ‖f t - e‖ / ‖e‖ := by rw [hg0, norm_div, norm_sub_rev]
  have h4 := hL g hgd (fun w hw => ⟨fun h => ?_, fun h => ?_⟩) (by rw [hgn, div_le_one hen]; exact hle)
  rotate_left
  · refine he ⟨U w, hUm w hw, ?_⟩
    simp only [g] at h
    rw [sub_eq_zero, eq_div_iff he0, one_mul] at h; exact h.symm
  · simp only [g] at h
    rw [sub_eq_self, div_eq_zero_iff] at h
    exact L.ne _ (hUm w hw).1 (hUm w hw).2 (h.resolve_right he0)
  have h5 : HasDerivAt g (-(deriv f t * (t * ((log t).re * 2)) / e)) 0 := by
    have h6 : HasDerivAt f (deriv f t) (U 0) := by rw [hU0]; exact (L.diff.differentiableAt (isOpen_ball.mem_nhds ht1)).hasDerivAt
    have h7 := ((h6.comp 0 hUd0).div_const e).const_sub 1
    refine h7.congr_deriv ?_
    norm_num
  have h6 : ‖deriv g 0‖ = 2 * (gg ‖t‖ * ‖deriv f t‖) / ‖e‖ := by
    rw [h5.deriv, norm_neg, norm_div, norm_mul, norm_mul, norm_mul, norm_real, log_re, Real.norm_of_nonpos (by
      rw [← log_re]; exact hy.le)]
    simp only [gg, one_div, Real.log_inv, norm_ofNat]; ring
  rw [h6, hgn] at h4
  set M := gg ‖t‖ * ‖deriv f t‖
  set s := ‖f t - e‖
  have hs : 0 < s := norm_pos_iff.2 (sub_ne_zero.2 fun h => he ⟨t, ⟨ht1, ht0⟩, h⟩)
  have hM0 : 0 ≤ M := mul_nonneg (gg_pos h0 h1).le (norm_nonneg _)
  have h7 : (2 * M / ‖e‖) ^ 2 ≤ C ^ 2 * (s / ‖e‖) := by
    calc (2 * M / ‖e‖) ^ 2 ≤ (C * √(s / ‖e‖)) ^ 2 := by gcongr
      _ = _ := by rw [mul_pow, Real.sq_sqrt (by positivity)]
  have h8 : 4 * M ^ 2 ≤ C ^ 2 * ‖e‖ * s := by
    have h9 : (2 * M / ‖e‖) ^ 2 * ‖e‖ ^ 2 ≤ C ^ 2 * (s / ‖e‖) * ‖e‖ ^ 2 := by gcongr
    have h10 : (2 * M / ‖e‖) ^ 2 * ‖e‖ ^ 2 = 4 * M ^ 2 := by field_simp; ring
    have h11 : C ^ 2 * (s / ‖e‖) * ‖e‖ ^ 2 = C ^ 2 * ‖e‖ * s := by field_simp
    linarith
  have hM : 0 < M := mul_pos (gg_pos h0 h1) (norm_pos_iff.2 (hd t ⟨ht1, ht0⟩))
  rw [inv_pow, div_div, ← one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  linarith

/-- **The contradiction in the proof of Proposition 4.1.** -/
theorem Seq.false (hS : Near.Schottky) (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) : False := by
  obtain ⟨f, L⟩ := H.exists_lim
  set Ω := f '' Dst
  have hΩ : IsOpen Ω := L.isOpen
  have hη := H.eta_pos
  -- the limit density
  choose! τ hτ hτ' using (fun z (hz : z ∈ Ω) => hz : ∀ z ∈ Ω, ∃ t, t ∈ Dst ∧ f t = z)
  let Λ : ℂ → ℝ := fun z => (gg ‖τ z‖ * ‖deriv f (τ z)‖)⁻¹
  have hcc : ∀ z ∈ Ω, CC 𝒰 (fun n z => (lam n z : ℂ)) z ((Λ z : ℝ) : ℂ) := fun z hz => by
    have := H.dens L (hτ z hz); rwa [hτ' z hz] at this
  have hΛc : ContinuousOn Λ Ω := by
    have h1 := cc_continuousOn (G := fun z => ((Λ z : ℝ) : ℂ)) hcc
    exact (continuous_re.comp_continuousOn h1).congr fun z _ => (ofReal_re _).symm
  have hΛpos : ∀ z ∈ Ω, 0 < Λ z := fun z hz => inv_pos.2 (mul_pos
    (gg_pos (norm_pos_iff.2 (hτ z hz).2) (mem_ball_zero_iff.1 (hτ z hz).1)) (norm_pos_iff.2 (H.deriv_ne L (hτ z hz))))
  let φ : ℂ → ℝ≥0∞ := fun z => ENNReal.ofReal (Λ z ^ 2 / 16)
  -- compact parts have bounded area
  have hK : ∀ K, IsCompact K → K ⊆ Ω → ∫⁻ z in K, φ z ≤ ENNReal.ofReal (4 * π) := fun K hK hKs => by
    rcases K.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨w, hw, hmin⟩ := hK.exists_isMinOn hne (hΛc.mono hKs)
    have hm := hΛpos w (hKs hw)
    obtain ⟨n, hn, hn'⟩ := ((H.area_le L hK hKs).and
      (CC.uniform hK (fun z hz => hcc z (hKs hz)) (half_pos hm))).exists
    refine le_trans (setLIntegral_mono' hK.measurableSet fun z hz => ENNReal.ofReal_le_ofReal ?_) hn
    have h1 := hn' z hz
    rw [← ofReal_sub, norm_real, Real.norm_eq_abs, abs_le] at h1
    have h2 : Λ w ≤ Λ z := hmin hz
    have h3 := hΛpos z (hKs hz)
    have h4 : (Λ z / 2) ^ 2 ≤ lam n z ^ 2 := by gcongr; linarith
    nlinarith
  have htot : ∫⁻ z in Ω, φ z ≤ ENNReal.ofReal (4 * π) := by
    let A : ℕ → Set ℂ := fun j : ℕ => f '' (closedBall 0 (1 - 1 / ((j : ℝ) + 2)) \ ball 0 (1 / ((j : ℝ) + 2)))
    have hq : ∀ j : ℕ, 0 < 1 / ((j : ℝ) + 2) := fun j => by positivity
    have hAs : ∀ j : ℕ, closedBall (0 : ℂ) (1 - 1 / ((j : ℝ) + 2)) \ ball 0 (1 / ((j : ℝ) + 2)) ⊆ Dst := fun j t ht => by
      refine ⟨closedBall_subset_ball (by linarith [hq j]) ht.1, ?_⟩
      rintro rfl; exact ht.2 (mem_ball_self (hq j))
    have hAc : ∀ j, IsCompact (A j) := fun j => ((isCompact_closedBall _ _).diff isOpen_ball).image_of_continuousOn
      (L.diff.continuousOn.mono ((hAs j).trans sdiff_subset))
    have hU : Ω = ⋃ j, A j := by
      refine Subset.antisymm ?_ (iUnion_subset fun j => image_mono (hAs j))
      rintro _ ⟨t, ⟨ht, ht0⟩, rfl⟩
      have h1 := mem_ball_zero_iff.1 ht
      have h2 : 0 < min ‖t‖ (1 - ‖t‖) := lt_min (norm_pos_iff.2 ht0) (by linarith)
      obtain ⟨j, hj⟩ := exists_nat_one_div_lt h2
      have h3 : 1 / ((j : ℝ) + 2) ≤ 1 / ((j : ℝ) + 1) := by gcongr; linarith
      refine mem_iUnion.2 ⟨j, t, ⟨?_, ?_⟩, rfl⟩
      · rw [mem_closedBall_zero_iff]; linarith [min_le_right ‖t‖ (1 - ‖t‖)]
      · rw [mem_ball_zero_iff]; linarith [min_le_left ‖t‖ (1 - ‖t‖)]
    have hmono : Monotone A := fun i j hij => by
      have h1 : 1 / ((j : ℝ) + 2) ≤ 1 / ((i : ℝ) + 2) := by
        have : (i : ℝ) ≤ j := by exact_mod_cast hij
        gcongr
      exact image_mono (sdiff_subset_sdiff (closedBall_subset_closedBall (by linarith)) (ball_subset_ball h1))
    rw [hU, setLIntegral_iUnion_of_directed φ (directed_of_isDirected_le hmono)]
    exact iSup_le fun j => hK _ (hAc j) (image_mono (hAs j))
  -- every horizontal line near `0, 1` has infinite integral
  have hline : ∀ y ∈ Icc (-(η / 4)) (η / 4), ∫⁻ x : ℝ, Ω.indicator φ (x + y * I) = ⊤ := fun y hy => by
    have hy' : |y| ≤ η / 4 := abs_le.2 hy
    have h1η : η ≤ 1 := by
      obtain ⟨k, hk⟩ := H.b_one 0
      have := H.sep 0 0 1 (hk ▸ H.b_mem 0 k) (by rw [H.b_zero]; exact one_ne_zero)
      simpa [H.b_zero] using this
    have hstart : ((η / 2 : ℝ) + y * I : ℂ) ∈ Ω := by
      refine H.at_zero L ⟨mem_ball_zero_iff.2 ?_, fun h => ?_⟩
      · calc ‖((η / 2 : ℝ) + y * I : ℂ)‖ ≤ ‖((η / 2 : ℝ) : ℂ)‖ + ‖(y * I : ℂ)‖ := norm_add_le _ _
          _ = η / 2 + |y| := by simp [abs_of_pos hη]
          _ < η := by linarith
      · have := congrArg re h
        simp at this; linarith
    have hend : ((1 : ℝ) + y * I : ℂ) ∉ Ω := by
      refine Set.disjoint_left.1 (H.at_one L) ?_
      rw [mem_ball_iff_norm]
      simp only [ofReal_one, add_sub_cancel_left, norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs]
      linarith
    let T : Set ℝ := {x | x ∈ Icc (η / 2) 1 ∧ (x + y * I : ℂ) ∉ Ω}
    have hcont : Continuous fun x : ℝ => (x + y * I : ℂ) := by fun_prop
    have hT : IsCompact T := isCompact_Icc.inter_right (hΩ.isClosed_compl.preimage hcont)
    obtain ⟨x₀, hx₀, hleast⟩ := hT.exists_isLeast ⟨1, ⟨by linarith, le_rfl⟩, hend⟩
    have hlt : η / 2 < x₀ := lt_of_le_of_ne hx₀.1.1 (by rintro h; exact hx₀.2 (h ▸ hstart))
    set e : ℂ := x₀ + y * I
    have hin : ∀ x ∈ Ico (η / 2) x₀, (x + y * I : ℂ) ∈ Ω := fun x hx => by
      by_contra h
      exact absurd (hleast ⟨⟨hx.1, hx.2.le.trans hx₀.1.2⟩, h⟩) (not_le.2 hx.2)
    have hx₀p : 0 < x₀ := by linarith
    have hee : x₀ ≤ ‖e‖ := by
      have := (le_abs_self _).trans (abs_re_le_norm e)
      simpa [e] using this
    obtain ⟨c, hc, hlow⟩ := L.lower hS (e := e) (norm_pos_iff.1 (hx₀p.trans_le hee)) hx₀.2 fun t ht => H.deriv_ne L ht
    have hle : ∀ x ∈ Ioo (η / 2) x₀, ENNReal.ofReal ((c / 16) / (x₀ - x)) ≤ Ω.indicator φ (x + y * I) := fun x hx => by
      have h1 := hin x ⟨hx.1.le, hx.2⟩
      rw [indicator_of_mem h1]
      refine ENNReal.ofReal_le_ofReal ?_
      have h2 : ‖(x + y * I : ℂ) - e‖ = x₀ - x := by
        simp only [e, add_sub_add_right_eq_sub, ← ofReal_sub, norm_real]
        rw [Real.norm_of_nonpos (by linarith [hx.2])]; ring
      have h3 := hlow _ (hτ _ h1) (by rw [hτ' _ h1, h2]; linarith [hx.1])
      rw [hτ' _ h1, h2] at h3
      simp only [Λ]
      rw [div_right_comm]; gcongr
    refine top_unique ?_
    rw [← lintegral_inv_top hlt (by positivity : (0 : ℝ) < c / 16)]
    exact (setLIntegral_mono' measurableSet_Ioo hle).trans (setLIntegral_le_lintegral _ _)
  -- Tonelli
  have hmeas : AEMeasurable (Ω.indicator φ) := by
    rw [aemeasurable_indicator_iff hΩ.measurableSet]
    exact (((hΛc.pow 2).div_const 16).aemeasurable hΩ.measurableSet).ennreal_ofReal
  have hF : ∫⁻ z in Ω, φ z = ∫⁻ y : ℝ, ∫⁻ x : ℝ, Ω.indicator φ (x + y * I) := by
    rw [← lintegral_indicator hΩ.measurableSet]
    have h1 := Complex.volume_preserving_equiv_real_prod.symm
    rw [← h1.lintegral_comp_emb measurableEquivRealProd.symm.measurableEmbedding, Measure.volume_eq_prod,
      lintegral_prod_symm]
    · refine lintegral_congr fun y => lintegral_congr fun x => ?_
      rw [measurableEquivRealProd_symm_apply, mk_eq_add_mul_I]
    · rw [← Measure.volume_eq_prod]
      exact AEMeasurable.comp_quasiMeasurePreserving hmeas h1.quasiMeasurePreserving
  have hinf : ∫⁻ z in Ω, φ z = ⊤ := by
    rw [hF]
    refine top_unique ?_
    calc (⊤ : ℝ≥0∞) = ∫⁻ _ in Icc (-(η / 4)) (η / 4), ⊤ := by
          rw [setLIntegral_const, Real.volume_Icc, ENNReal.top_mul]
          exact (ENNReal.ofReal_pos.2 (by linarith)).ne'
      _ = ∫⁻ y in Icc (-(η / 4)) (η / 4), ∫⁻ x : ℝ, Ω.indicator φ (x + y * I) :=
          setLIntegral_congr_fun measurableSet_Icc fun y hy => (hline y hy).symm
      _ ≤ _ := setLIntegral_le_lintegral _ _
  rw [hinf] at htot
  exact ENNReal.ofReal_ne_top (top_unique htot)

end
end MLC.Crit

end
