/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Blaschke

@[expose] public section

/-! # AreaMap, Linearization

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 6. Koenigs' theorem with a parameter -/

/-- the approximations of the inverse of the linearizing coordinate -/
noncomputable def ku (G : ℂ → ℂ → ℂ) (D : ℂ → ℂ) (t : ℂ) : ℕ → ℂ → ℂ
  | 0, w => w
  | j + 1, w => G t (ku G D t j ((D t)⁻¹ * w))

/-- **Koenigs' theorem with a parameter.** `G t` has the repelling fixed point `0` with multiplier `D t`. Near `t₀` there are parametrizations
`χ t` with `G t (χ t w) = χ t (D t w)` on one disk, jointly continuous, and as close to the identity as a contraction factor `1/4` says. -/
theorem koenigs_param {G : ℂ → ℂ → ℂ} {D : ℂ → ℂ} {t₀ : ℂ} {r s₀ M : ℝ} (hr : 0 < r) (hs₀ : 0 < s₀)
    (hd : ∀ t ∈ ball t₀ s₀, DifferentiableOn ℂ (G t) (ball 0 r)) (hM : ∀ t ∈ ball t₀ s₀, ∀ z ∈ ball (0 : ℂ) r, ‖G t z‖ ≤ M)
    (hc : ContinuousOn (fun p : ℂ × ℂ => G p.1 p.2) (ball t₀ s₀ ×ˢ ball 0 r)) (h0 : ∀ t ∈ ball t₀ s₀, G t 0 = 0)
    (hD : ∀ t ∈ ball t₀ s₀, HasDerivAt (G t) (D t) 0) (hDc : ContinuousOn D (ball t₀ s₀)) (hD1 : 1 < ‖D t₀‖) :
    ∃ (s ρ : ℝ) (χ : ℂ → ℂ → ℂ), 0 < s ∧ s ≤ s₀ ∧ 0 < ρ ∧ ContinuousOn (fun p : ℂ × ℂ => χ p.1 p.2) (ball t₀ s ×ˢ ball 0 ρ) ∧
      ∀ t ∈ ball t₀ s, 1 < ‖D t‖ ∧ DifferentiableOn ℂ (χ t) (ball 0 ρ) ∧ χ t 0 = 0 ∧ HasDerivAt (χ t) 1 0 ∧
        (∀ x ∈ ball (0 : ℂ) ρ, ∀ y ∈ ball (0 : ℂ) ρ, ‖χ t x - χ t y - (x - y)‖ ≤ 1 / 4 * ‖x - y‖) ∧
        (∀ w ∈ ball (0 : ℂ) ρ, χ t w ∈ ball (0 : ℂ) r) ∧
        ∀ w ∈ ball (0 : ℂ) ρ, D t * w ∈ ball (0 : ℂ) ρ → G t (χ t w) = χ t (D t * w) := by
  have ht₀ : t₀ ∈ ball t₀ s₀ := mem_ball_self hs₀
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM t₀ ht₀ 0 (mem_ball_self hr))
  obtain ⟨C, hC, HC⟩ := taylor hr hM0
  obtain ⟨a, ha1, ha2⟩ := exists_between hD1
  have ha0 : 0 < a := by linarith
  have hai : a⁻¹ < 1 := inv_lt_one_of_one_lt₀ ha1
  have hai0 : 0 < a⁻¹ := inv_pos.2 ha0
  obtain ⟨s, hs, hss, hsa⟩ : ∃ s > 0, s ≤ s₀ ∧ ∀ t ∈ ball t₀ s, a < ‖D t‖ := by
    have h1 := ((hDc.continuousAt (isOpen_ball.mem_nhds ht₀)).norm).eventually (lt_mem_nhds ha2)
    obtain ⟨s, hs, h2⟩ := Metric.eventually_nhds_iff_ball.1 h1
    exact ⟨min s s₀, lt_min hs hs₀, min_le_right _ _, fun t ht => h2 t (ball_subset_ball (min_le_left _ _) ht)⟩
  set K := 4 * C / (1 - a⁻¹)
  have h1a : 0 < 1 - a⁻¹ := by linarith
  have hK : 0 < K := by positivity
  set σ := min (r / 3) ((1 - a⁻¹) / (18 * C))
  have hσ : 0 < σ := by positivity
  set ρ := min (σ / 2) (1 / (12 * K))
  have hρ : 0 < ρ := by positivity
  have hρσ : 2 * ρ ≤ σ := by have := min_le_left (σ / 2) (1 / (12 * K)); simp only [ρ]; linarith
  have hKρ' : K * ρ ≤ 1 / 12 := by
    calc _ ≤ K * (1 / (12 * K)) := by gcongr; exact min_le_right _ _
      _ = 1 / 12 := by field_simp
  have hKρ : K * ρ ≤ 1 / 8 := by linarith
  have hσr : 3 * σ ≤ r := by have := min_le_left (r / 3) ((1 - a⁻¹) / (18 * C)); simp only [σ]; linarith
  have hσC : 9 * C * σ ≤ (1 - a⁻¹) / 2 := by
    calc _ ≤ 9 * C * ((1 - a⁻¹) / (18 * C)) := by gcongr; exact min_le_right _ _
      _ = _ := by field_simp; norm_num
  set q := (1 + a⁻¹) / 2
  have hq0 : 0 < q := by positivity
  have hq1 : q < 1 := by simp only [q]; linarith
  -- a Lipschitz bound from a sup bound
  have lip : ∀ (e : ℂ → ℂ) (σ B : ℝ), 0 < σ → DifferentiableOn ℂ e (ball 0 (3 * σ)) → (∀ z ∈ ball (0 : ℂ) (3 * σ), ‖e z‖ ≤ B) →
      ∀ x ∈ ball (0 : ℂ) σ, ∀ y ∈ ball (0 : ℂ) σ, ‖e x - e y‖ ≤ B / σ * ‖x - y‖ := fun e σ B hσ he hB x hx y hy => by
    rw [mem_ball_zero_iff] at hx hy
    have hsub : ball y (2 * σ) ⊆ ball 0 (3 * σ) := fun z hz => by
      rw [mem_ball_iff_norm] at hz; rw [mem_ball_zero_iff]
      have := norm_add_le (z - y) y
      rw [sub_add_cancel] at this; linarith
    have := Near.osc (he.mono hsub) (fun z hz => hB z (hsub hz)) (z := x) (by
      rw [mem_ball_iff_norm]; exact (norm_sub_le _ _).trans_lt (by linarith))
    calc _ ≤ 2 * B / (2 * σ) * ‖x - y‖ := this
      _ = _ := by rw [mul_div_mul_left _ _ two_ne_zero]
  have hG2 : ∀ t ∈ ball t₀ s, ∀ z ∈ ball (0 : ℂ) r, ‖G t z - D t * z‖ ≤ C * ‖z‖ ^ 2 := fun t ht z hz => by
    have ht' := ball_subset_ball hss ht
    obtain ⟨b, -, -, h, -⟩ := HC (G t) (hd t ht') (hM t ht')
    have := h z hz
    rwa [h0 t ht', (hD t ht').deriv, zero_add] at this
  have hG3 : ∀ t ∈ ball t₀ s, ∀ x ∈ ball (0 : ℂ) σ, ∀ y ∈ ball (0 : ℂ) σ,
      ‖(G t x - D t * x) - (G t y - D t * y)‖ ≤ (1 - a⁻¹) / 2 * ‖x - y‖ := fun t ht x hx y hy => by
    have hsub : ball (0 : ℂ) (3 * σ) ⊆ ball 0 r := ball_subset_ball hσr
    refine (lip (fun z => G t z - D t * z) σ (C * (3 * σ) ^ 2) hσ
      (((hd t (ball_subset_ball hss ht)).mono hsub).sub (by fun_prop)) (fun z hz => ?_) x hx y hy).trans ?_
    · refine (hG2 t ht z (hsub hz)).trans ?_
      gcongr; exact (mem_ball_zero_iff.1 hz).le
    · refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
      calc C * (3 * σ) ^ 2 / σ = 9 * C * σ := by field_simp; ring
        _ ≤ _ := hσC
  have hdiv : ∀ t ∈ ball t₀ s, ∀ w ∈ ball (0 : ℂ) ρ, ‖(D t)⁻¹ * w‖ ≤ a⁻¹ * ‖w‖ ∧ (D t)⁻¹ * w ∈ ball (0 : ℂ) ρ := fun t ht w hw => by
    have h1 : ‖(D t)⁻¹ * w‖ ≤ a⁻¹ * ‖w‖ := by
      rw [norm_mul, norm_inv]; gcongr; exact (hsa t ht).le
    refine ⟨h1, ?_⟩
    rw [mem_ball_zero_iff] at hw ⊢
    exact (h1.trans (mul_le_of_le_one_left (norm_nonneg _) hai.le)).trans_lt hw
  set u := ku G D
  -- (a)
  have ua : ∀ t ∈ ball t₀ s, ∀ j, ∀ w ∈ ball (0 : ℂ) ρ, ‖u t j w - w‖ ≤ K * ‖w‖ ^ 2 := by
    intro t ht j
    induction j with
    | zero => intro w _; simp only [u, ku, sub_self, norm_zero]; positivity
    | succ j ih =>
      intro w hw
      obtain ⟨h1, h2⟩ := hdiv t ht w hw
      have hDt : D t ≠ 0 := norm_pos_iff.1 (ha0.trans (hsa t ht))
      set v := (D t)⁻¹ * w
      have hvw : D t * v = w := by simp only [v]; rw [mul_inv_cancel_left₀ hDt]
      have h3 := ih v h2
      have hv8 : K * ‖v‖ ^ 2 ≤ 1 / 8 * ‖v‖ := by
        have : ‖v‖ < ρ := by simpa using h2
        have : K * ‖v‖ ≤ K * ρ := by gcongr
        nlinarith [norm_nonneg v]
      have h4 : ‖u t j v‖ ≤ 2 * ‖v‖ := by
        have := norm_add_le (u t j v - v) v
        rw [sub_add_cancel] at this; linarith [norm_nonneg v]
      have h5 : u t j v ∈ ball (0 : ℂ) r := by
        rw [mem_ball_zero_iff] at h2 ⊢; linarith
      have e : u t (j + 1) w - w = (G t (u t j v) - D t * u t j v) + D t * (u t j v - v) := by
        have : u t (j + 1) w = G t (u t j v) := rfl
        rw [this]; linear_combination hvw
      have hDv : ‖D t‖ * ‖v‖ = ‖w‖ := by rw [← norm_mul, hvw]
      rw [e]
      calc _ ≤ C * ‖u t j v‖ ^ 2 + ‖D t‖ * (K * ‖v‖ ^ 2) := by
            refine (norm_add_le _ _).trans (add_le_add (hG2 t ht _ h5) ?_)
            rw [norm_mul]; gcongr
        _ ≤ C * (2 * ‖v‖) ^ 2 + ‖D t‖ * (K * ‖v‖ ^ 2) := by gcongr
        _ = 4 * C * ‖v‖ ^ 2 + K * ‖w‖ * ‖v‖ := by rw [← hDv]; ring
        _ ≤ 4 * C * (1 * ‖w‖) ^ 2 + K * ‖w‖ * (a⁻¹ * ‖w‖) := by gcongr; exact h1.trans (by gcongr)
        _ = (4 * C + K * a⁻¹) * ‖w‖ ^ 2 := by ring
        _ = K * ‖w‖ ^ 2 := by
            congr 1
            have : K * (1 - a⁻¹) = 4 * C := div_mul_cancel₀ _ h1a.ne'
            linarith
  have ub : ∀ t ∈ ball t₀ s, ∀ j, ∀ w ∈ ball (0 : ℂ) ρ, ‖u t j w‖ ≤ 2 * ‖w‖ ∧ u t j w ∈ ball (0 : ℂ) σ := fun t ht j w hw => by
    have h1 := ua t ht j w hw
    rw [mem_ball_zero_iff] at hw
    have h2 : K * ‖w‖ ≤ K * ρ := by gcongr
    have h3 := norm_add_le (u t j w - w) w
    rw [sub_add_cancel] at h3
    have h4 : ‖u t j w‖ ≤ 2 * ‖w‖ := by nlinarith [norm_nonneg w]
    exact ⟨h4, by rw [mem_ball_zero_iff]; linarith⟩
  -- (b)
  have uc : ∀ t ∈ ball t₀ s, ∀ j, ∀ w ∈ ball (0 : ℂ) ρ, ‖u t (j + 1) w - u t j w‖ ≤ K * q ^ j * ‖w‖ ^ 2 := by
    intro t ht j
    induction j with
    | zero => intro w hw; simpa [u, ku] using ua t ht 1 w hw
    | succ j ih =>
      intro w hw
      obtain ⟨h1, h2⟩ := hdiv t ht w hw
      have hDt : D t ≠ 0 := norm_pos_iff.1 (ha0.trans (hsa t ht))
      set v := (D t)⁻¹ * w
      have hvw : D t * v = w := by simp only [v]; rw [mul_inv_cancel_left₀ hDt]
      have hDv : ‖D t‖ * ‖v‖ = ‖w‖ := by rw [← norm_mul, hvw]
      have h3 := ih v h2
      set x := u t (j + 1) v
      set y := u t j v
      have h4 := hG3 t ht x (ub t ht _ v h2).2 y (ub t ht _ v h2).2
      have e : u t (j + 1 + 1) w - u t (j + 1) w = ((G t x - D t * x) - (G t y - D t * y)) + D t * (x - y) := by
        have e1 : u t (j + 1 + 1) w = G t x := rfl
        have e2 : u t (j + 1) w = G t y := rfl
        rw [e1, e2]; ring
      have h5 : ‖v‖ ≤ ‖w‖ := h1.trans (mul_le_of_le_one_left (norm_nonneg _) hai.le)
      rw [e]
      calc _ ≤ (1 - a⁻¹) / 2 * ‖x - y‖ + ‖D t‖ * ‖x - y‖ := (norm_add_le _ _).trans (add_le_add h4 (norm_mul _ _).le)
        _ ≤ (1 - a⁻¹) / 2 * (K * q ^ j * ‖v‖ ^ 2) + ‖D t‖ * (K * q ^ j * ‖v‖ ^ 2) := by gcongr
        _ = K * q ^ j * ((1 - a⁻¹) / 2 * ‖v‖ ^ 2 + ‖w‖ * ‖v‖) := by rw [← hDv]; ring
        _ ≤ K * q ^ j * ((1 - a⁻¹) / 2 * ‖w‖ ^ 2 + ‖w‖ * (a⁻¹ * ‖w‖)) := by gcongr
        _ = _ := by simp only [q]; ring
  have uct : ∀ j, ContinuousOn (fun p : ℂ × ℂ => u p.1 j p.2) (ball t₀ s ×ˢ ball 0 ρ) := by
    intro j
    induction j with
    | zero => exact continuousOn_snd
    | succ j ih =>
      have h1 : ContinuousOn (fun p : ℂ × ℂ => (p.1, (D p.1)⁻¹ * p.2)) (ball t₀ s ×ˢ ball 0 ρ) := by
        refine continuousOn_fst.prodMk (ContinuousOn.mul (ContinuousOn.inv₀ ?_ fun p hp => ?_) continuousOn_snd)
        · exact (hDc.mono (ball_subset_ball hss)).comp continuousOn_fst fun p hp => hp.1
        · exact norm_pos_iff.1 (ha0.trans (hsa _ hp.1))
      have h2 := ih.comp h1 fun p hp => ⟨hp.1, (hdiv p.1 hp.1 p.2 hp.2).2⟩
      exact hc.comp (continuousOn_fst.prodMk h2) fun p hp =>
        ⟨ball_subset_ball hss hp.1, ball_subset_ball (by linarith) (ub p.1 hp.1 j _ (hdiv p.1 hp.1 p.2 hp.2).2).2⟩
  have ud : ∀ t ∈ ball t₀ s, ∀ j, DifferentiableOn ℂ (u t j) (ball 0 ρ) := by
    intro t ht j
    induction j with
    | zero => exact differentiableOn_id
    | succ j ih =>
      have h2 : DifferentiableOn ℂ (fun w => u t j ((D t)⁻¹ * w)) (ball 0 ρ) :=
        ih.comp (by fun_prop) fun w hw => (hdiv t ht w hw).2
      exact (hd t (ball_subset_ball hss ht)).comp h2 fun w hw =>
        ball_subset_ball (by linarith) (ub t ht j _ (hdiv t ht w hw).2).2
  -- the limit
  have hlim : ∀ p : ℂ × ℂ, ∃ x, p ∈ ball t₀ s ×ˢ ball (0 : ℂ) ρ → Tendsto (fun j => u p.1 j p.2) atTop (𝓝 x) := fun p => by
    by_cases hp : p ∈ ball t₀ s ×ˢ ball (0 : ℂ) ρ
    · obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric (f := fun j => u p.1 j p.2) q (K * ‖p.2‖ ^ 2) hq1
        fun j => by rw [dist_comm, dist_eq_norm]; exact (uc p.1 hp.1 j p.2 hp.2).trans (by apply le_of_eq; ring))
      exact ⟨x, fun _ => hx⟩
    · exact ⟨0, fun h => absurd h hp⟩
  choose X hX using hlim
  have hunif : TendstoUniformlyOn (fun j (p : ℂ × ℂ) => u p.1 j p.2) X atTop (ball t₀ s ×ˢ ball (0 : ℂ) ρ) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    have h1 : Tendsto (fun j : ℕ => K * ρ ^ 2 * q ^ j / (1 - q)) atTop (𝓝 0) := by
      have := ((tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1).const_mul (K * ρ ^ 2)).div_const (1 - q)
      simpa using this
    filter_upwards [h1.eventually_lt_const hε] with j hj p hp
    rw [dist_comm]
    refine lt_of_le_of_lt (dist_le_of_le_geometric_of_tendsto (f := fun j => u p.1 j p.2) q (K * ρ ^ 2) hq1 (fun j => ?_)
      (hX p hp) j) hj
    rw [dist_comm, dist_eq_norm]
    refine (uc p.1 hp.1 j p.2 hp.2).trans ?_
    have : ‖p.2‖ ≤ ρ := by have := hp.2; rw [mem_ball_zero_iff] at this; exact this.le
    calc _ ≤ K * q ^ j * ρ ^ 2 := by gcongr
      _ = _ := by ring
  set χ : ℂ → ℂ → ℂ := fun t w => X (t, w)
  have hχ : ∀ t ∈ ball t₀ s, ∀ w ∈ ball (0 : ℂ) ρ, Tendsto (fun j => u t j w) atTop (𝓝 (χ t w)) := fun t ht w hw => hX (t, w) ⟨ht, hw⟩
  have χa : ∀ t ∈ ball t₀ s, ∀ w ∈ ball (0 : ℂ) ρ, ‖χ t w - w‖ ≤ K * ‖w‖ ^ 2 := fun t ht w hw =>
    le_of_tendsto ((hχ t ht w hw).sub_const w).norm (Eventually.of_forall fun j => ua t ht j w hw)
  have χd : ∀ t ∈ ball t₀ s, DifferentiableOn ℂ (χ t) (ball 0 ρ) := fun t ht => by
    have h1 : TendstoUniformlyOn (fun j w => u t j w) (χ t) atTop (ball (0 : ℂ) ρ) := by
      rw [Metric.tendstoUniformlyOn_iff] at hunif ⊢
      exact fun ε hε => (hunif ε hε).mono fun j hj w hw => hj (t, w) ⟨ht, hw⟩
    exact h1.tendstoLocallyUniformlyOn.differentiableOn (Eventually.of_forall (ud t ht)) isOpen_ball
  have χr : ∀ t ∈ ball t₀ s, ∀ w ∈ ball (0 : ℂ) ρ, χ t w ∈ ball (0 : ℂ) r := fun t ht w hw => by
    have h1 := χa t ht w hw
    rw [mem_ball_zero_iff] at hw ⊢
    have h2 : K * ‖w‖ ≤ K * ρ := by gcongr
    have h3 := norm_add_le (χ t w - w) w
    rw [sub_add_cancel] at h3
    have h4 : ‖χ t w‖ ≤ 2 * ‖w‖ := by nlinarith [norm_nonneg w]
    linarith
  have χe : ∀ t ∈ ball t₀ s, ∀ w ∈ ball (0 : ℂ) ρ, D t * w ∈ ball (0 : ℂ) ρ → G t (χ t w) = χ t (D t * w) := fun t ht w hw hw' => by
    have hDt : D t ≠ 0 := norm_pos_iff.1 (ha0.trans (hsa t ht))
    have h1 := (hχ t ht _ hw').comp (tendsto_add_atTop_nat 1)
    have h2 : Tendsto (fun j => G t (u t j w)) atTop (𝓝 (G t (χ t w))) :=
      ((hd t (ball_subset_ball hss ht)).differentiableAt (isOpen_ball.mem_nhds (χr t ht w hw))).continuousAt.tendsto.comp
        (hχ t ht w hw)
    refine tendsto_nhds_unique h2 (h1.congr fun j => ?_)
    change G t (ku G D t j ((D t)⁻¹ * (D t * w))) = _
    rw [inv_mul_cancel_left₀ hDt]
  -- smaller disk
  have hρ3 : ball (0 : ℂ) (ρ / 3) ⊆ ball 0 ρ := ball_subset_ball (by linarith)
  refine ⟨s, ρ / 3, χ, hs, hss, by positivity, (hunif.continuousOn (Frequently.of_forall uct)).mono (prod_mono subset_rfl hρ3),
    fun t ht => ⟨ha1.trans (hsa t ht), (χd t ht).mono hρ3, ?_, ?_, ?_, fun w hw => χr t ht w (hρ3 hw),
      fun w hw hw' => χe t ht w (hρ3 hw) (hρ3 hw')⟩⟩
  · have := χa t ht 0 (mem_ball_self hρ); simpa using this
  · have h1 : χ t 0 = 0 := by have := χa t ht 0 (mem_ball_self hρ); simpa using this
    rw [hasDerivAt_iff_isLittleO_nhds_zero]
    refine Asymptotics.IsBigO.trans_isLittleO (g := fun h : ℂ => ‖h‖ ^ 2) ?_ ?_
    · refine Asymptotics.IsBigO.of_bound K ?_
      filter_upwards [ball_mem_nhds (0 : ℂ) hρ] with w hw
      rw [zero_add, h1, sub_zero, smul_eq_mul, mul_one, Real.norm_of_nonneg (by positivity)]
      exact χa t ht w hw
    · exact Asymptotics.isLittleO_norm_pow_id one_lt_two
  · intro x hx y hy
    have := lip (fun w => χ t w - w) (ρ / 3) (K * ρ ^ 2) (by positivity)
      (((χd t ht).sub differentiableOn_id).mono (ball_subset_ball (by linarith))) (fun z hz => ?_) x hx y hy
    · have e : χ t x - χ t y - (x - y) = χ t x - x - (χ t y - y) := by ring
      rw [e]
      refine this.trans ?_
      have h1 : K * ρ ^ 2 / (ρ / 3) = 3 * (K * ρ) := by field_simp
      rw [h1]
      exact mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)
    · have hz' : z ∈ ball (0 : ℂ) ρ := ball_subset_ball (by linarith) hz
      refine (χa t ht z hz').trans ?_
      gcongr; exact (mem_ball_zero_iff.1 hz').le


/-- `koenigs_param` with hypotheses near one point. -/
theorem koenigs_param' {G : ℂ → ℂ → ℂ} {D : ℂ → ℂ} {t₀ : ℂ}
    (hc : ∀ᶠ p : ℂ × ℂ in 𝓝 (t₀, 0), ContinuousAt (fun p : ℂ × ℂ => G p.1 p.2) p ∧ DifferentiableAt ℂ (G p.1) p.2)
    (hD : ∀ᶠ t in 𝓝 t₀, G t 0 = 0 ∧ HasDerivAt (G t) (D t) 0 ∧ ContinuousAt D t) (hD1 : 1 < ‖D t₀‖) {V : Set ℂ} (hV : V ∈ 𝓝 t₀) :
    ∃ (s ρ : ℝ) (χ : ℂ → ℂ → ℂ), 0 < s ∧ ball t₀ s ⊆ V ∧ 0 < ρ ∧ ContinuousOn (fun p : ℂ × ℂ => χ p.1 p.2) (ball t₀ s ×ˢ ball 0 ρ) ∧
      ∀ t ∈ ball t₀ s, 1 < ‖D t‖ ∧ DifferentiableOn ℂ (χ t) (ball 0 ρ) ∧ χ t 0 = 0 ∧ HasDerivAt (χ t) 1 0 ∧
        (∀ x ∈ ball (0 : ℂ) ρ, ∀ y ∈ ball (0 : ℂ) ρ, ‖χ t x - χ t y - (x - y)‖ ≤ 1 / 4 * ‖x - y‖) ∧
        ∀ w ∈ ball (0 : ℂ) ρ, D t * w ∈ ball (0 : ℂ) ρ → G t (χ t w) = χ t (D t * w) := by
  have hb := hc.self_of_nhds.1.norm.eventually (gt_mem_nhds (lt_add_one _))
  obtain ⟨r, hr, H⟩ := Metric.eventually_nhds_iff_ball.1 ((hc.and hb).and
    ((continuous_fst.tendsto (t₀, (0 : ℂ))).eventually (hD.and hV)))
  have hmem : ∀ t ∈ ball t₀ r, ∀ z ∈ ball (0 : ℂ) r, (t, z) ∈ ball (t₀, (0 : ℂ)) r := fun t ht z hz => by
    rw [← ball_prod_same]; exact ⟨ht, hz⟩
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) r := mem_ball_self hr
  obtain ⟨s, ρ, χ, hs, hsr, hρ, h1, h2⟩ := koenigs_param (G := G) (D := D) (t₀ := t₀) (r := r) (s₀ := r)
    (M := ‖G t₀ 0‖ + 1) hr hr
    (fun t ht z hz => (H _ (hmem t ht z hz)).1.1.2.differentiableWithinAt) (fun t ht z hz => (H _ (hmem t ht z hz)).1.2.le)
    (fun p hp => (H _ (hmem p.1 hp.1 p.2 hp.2)).1.1.1.continuousWithinAt)
    (fun t ht => (H _ (hmem t ht 0 h0)).2.1.1) (fun t ht => (H _ (hmem t ht 0 h0)).2.1.2.1)
    (fun t ht => (H _ (hmem t ht 0 h0)).2.1.2.2.continuousWithinAt) hD1
  refine ⟨s, ρ, χ, hs, fun t ht => (H _ (hmem t (ball_subset_ball hsr ht) 0 h0)).2.2, hρ, h1, fun t ht => ?_⟩
  obtain ⟨a1, a2, a3, a4, a5, -, a7⟩ := h2 t ht
  exact ⟨a1, a2, a3, a4, a5, a7⟩

lemma inj_of_close {χ : ℂ → ℂ} {ρ : ℝ} (h : ∀ x ∈ ball (0 : ℂ) ρ, ∀ y ∈ ball (0 : ℂ) ρ, ‖χ x - χ y - (x - y)‖ ≤ 1 / 4 * ‖x - y‖)
    {x y : ℂ} (hx : x ∈ ball (0 : ℂ) ρ) (hy : y ∈ ball (0 : ℂ) ρ) : ‖x - y‖ ≤ 2 * ‖χ x - χ y‖ := by
  have h1 := h x hx y hy
  have h2 := norm_sub_norm_le (x - y) (χ x - χ y)
  rw [norm_sub_rev (x - y)] at h2
  linarith [norm_nonneg (x - y)]

end MLC.AMap
