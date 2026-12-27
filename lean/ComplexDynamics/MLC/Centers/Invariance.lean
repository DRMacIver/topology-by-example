/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Rays

@[expose] public section

/-! # Centers, Invariance

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Invariant curves that land at a repelling point (Section 10.2)

"Near each parameter a contracting local inverse branch of the iterate that fixes the ray contains two consecutive deep fundamental arcs
of the ray, by continuity at positive heights, and uniqueness of lifts and contraction give all the following arcs uniformly." We use that the
iterate expands near the point, which gives the same estimates without lifts. -/

lemma continuous_iter (N : ℕ) : Continuous fun q : ℂ × ℂ => (f q.1)^[N] q.2 := by
  induction N with
  | zero => exact continuous_snd
  | succ N ih =>
    simp only [Function.iterate_succ_apply']
    change Continuous fun q : ℂ × ℂ => ((f q.1)^[N] q.2) ^ 2 + q.1
    fun_prop

lemma continuous_iter_deriv (N : ℕ) : Continuous fun q : ℂ × ℂ => deriv (f q.1)^[N] q.2 := by
  have : (fun q : ℂ × ℂ => deriv (f q.1)^[N] q.2) = fun q => ∏ j ∈ Finset.range N, 2 * (f q.1)^[j] q.2 := by
    funext q; exact (iter_deriv _ _ N).deriv
  rw [this]
  exact continuous_finsetProd _ fun j _ => continuous_const.mul (continuous_iter j)

/-- near a repelling periodic point the iterate is close to its linear part, for all nearby parameters -/
lemma near_linear {c₀ p : ℂ} {N : ℕ} {η : ℝ} (hη : 0 < η) : ∃ ρ > 0, ∀ c : ℂ, ‖c - c₀‖ < ρ → ∀ u ∈ ball p ρ, ∀ w ∈ ball p ρ,
    ‖(f c)^[N] u - (f c)^[N] w - deriv (f c₀)^[N] p * (u - w)‖ ≤ η * ‖u - w‖ := by
  have h1 := (Metric.continuous_iff.1 (continuous_iter_deriv N)) (c₀, p) η hη
  obtain ⟨ρ, hρ, h2⟩ := h1
  refine ⟨ρ, hρ, fun c hc u hu w hw => ?_⟩
  set M := deriv (f c₀)^[N] p
  have h3 : ∀ z ∈ ball p ρ, HasDerivWithinAt (fun z => (f c)^[N] z - M * z) (deriv (f c)^[N] z - M) (ball p ρ) z := fun z _ => by
    have h4 : HasDerivAt (f c)^[N] (deriv (f c)^[N] z) z := by have := iter_deriv c z N; rwa [← this.deriv] at this
    have h5 : HasDerivAt (fun z => M * z) M z := by simpa using (hasDerivAt_id z).const_mul M
    exact (h4.sub h5).hasDerivWithinAt
  have h5 := (convex_ball p ρ).norm_image_sub_le_of_norm_hasDerivWithin_le h3 (fun z hz => by
    have := h2 (c, z) (by rw [Prod.dist_eq, max_lt_iff]; exact ⟨by rwa [dist_eq_norm], hz⟩)
    rw [dist_eq_norm] at this; exact this.le) hw hu
  convert h5 using 2; ring

/-- the repelling point persists, and the iterate expands near it -/
lemma repel {c₀ p : ℂ} {N : ℕ} (hp : (f c₀)^[N] p = p) (hM : 1 < ‖deriv (f c₀)^[N] p‖) : ∃ ρ > 0, ∃ lam > 1,
    (∀ c : ℂ, ‖c - c₀‖ < ρ → ∀ u ∈ ball p ρ, ∀ w ∈ ball p ρ, lam * ‖u - w‖ ≤ ‖(f c)^[N] u - (f c)^[N] w‖) ∧
    ∀ ε > 0, ∃ δ > 0, ∀ c : ℂ, ‖c - c₀‖ < δ → ∃ z ∈ ball p ε, (f c)^[N] z = z := by
  set M := deriv (f c₀)^[N] p with hMd
  have hη : 0 < (‖M‖ - 1) / 2 := by linarith
  obtain ⟨ρ, hρ, h1⟩ := near_linear (c₀ := c₀) (p := p) (N := N) hη
  refine ⟨ρ, hρ, (‖M‖ + 1) / 2, by linarith, fun c hc u hu w hw => ?_, fun ε hε => ?_⟩
  · have h2 := h1 c hc u hu w hw
    have h3 := norm_sub_norm_le (M * (u - w)) (M * (u - w) - ((f c)^[N] u - (f c)^[N] w))
    rw [sub_sub_cancel, norm_mul, norm_sub_rev (M * (u - w))] at h3
    linarith
  · -- the fixed point, by contraction
    have hM1 : 0 < ‖M - 1‖ := by have := norm_sub_norm_le M 1; rw [norm_one] at this; linarith
    have hM10 : M - 1 ≠ 0 := norm_pos_iff.1 hM1
    have hMM : ‖M‖ - 1 ≤ ‖M - 1‖ := by have := norm_sub_norm_le M 1; rwa [norm_one] at this
    set r := min (ρ / 2) (ε / 2) with hr
    have hr0 : 0 < r := by positivity
    have hrρ : r < ρ := (min_le_left _ _).trans_lt (by linarith)
    have hrε : r < ε := (min_le_right _ _).trans_lt (by linarith)
    obtain ⟨δ, hδ, h2⟩ := (Metric.continuous_iff.1 (continuous_iter N)) (c₀, p) (r / 2 * ‖M - 1‖) (by positivity)
    refine ⟨min δ ρ, lt_min hδ hρ, fun c hc => ?_⟩
    have hcρ := hc.trans_le (min_le_right _ _)
    let Φ : ℂ → ℂ := fun u => u - ((f c)^[N] u - u) / (M - 1)
    have hball : closedBall p r ⊆ ball p ρ := closedBall_subset_ball hrρ
    have hΦ : ∀ u ∈ closedBall p r, ∀ w ∈ closedBall p r, ‖Φ u - Φ w‖ ≤ 1 / 2 * ‖u - w‖ := fun u hu w hw => by
      have h3 := h1 c hcρ u (hball hu) w (hball hw)
      have h4 : Φ u - Φ w = -(((f c)^[N] u - (f c)^[N] w - M * (u - w)) / (M - 1)) := by simp only [Φ]; field_simp; ring
      rw [h4, norm_neg, norm_div, div_le_iff₀ hM1]
      refine h3.trans ?_
      have := norm_nonneg (u - w)
      nlinarith
    have hpm : p ∈ closedBall p r := mem_closedBall_self hr0.le
    have hΦp : ‖Φ p - p‖ ≤ r / 2 := by
      have h3 := h2 (c, p) (by rw [Prod.dist_eq, dist_self, max_lt_iff]; exact ⟨by rw [dist_eq_norm]; exact hc.trans_le (min_le_left _ _), hδ⟩)
      simp only [hp, dist_eq_norm] at h3
      rw [show Φ p - p = -(((f c)^[N] p - p) / (M - 1)) by simp only [Φ]; ring, norm_neg, norm_div, div_le_iff₀ hM1]; exact h3.le
    have hmaps : MapsTo Φ (closedBall p r) (closedBall p r) := fun u hu => by
      rw [mem_closedBall_iff_norm] at hu ⊢
      have h3 := norm_add_le (Φ u - Φ p) (Φ p - p)
      rw [sub_add_sub_cancel] at h3
      have h4 := hΦ u (mem_closedBall_iff_norm.2 hu) p hpm
      linarith
    have hcon : ContractingWith (1 / 2) (hmaps.restrict Φ _ _) :=
      ⟨by rw [← NNReal.coe_lt_coe]; norm_num, LipschitzWith.of_dist_le_mul fun u w => by
        rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]; simpa using hΦ u u.2 w w.2⟩
    obtain ⟨z, hz, hzf, -⟩ := hcon.exists_fixedPoint' isClosed_closedBall.isComplete hmaps hpm (edist_ne_top _ _)
    refine ⟨z, mem_ball_iff_norm.2 ((mem_closedBall_iff_norm.1 hz).trans_lt hrε), ?_⟩
    have h3 : z - ((f c)^[N] z - z) / (M - 1) = z := hzf
    have h4 : ((f c)^[N] z - z) / (M - 1) = 0 := by linear_combination -h3
    exact sub_eq_zero.1 ((div_eq_zero_iff.1 h4).resolve_right hM10)

/-- **Tails.** `γ s` is a curve with `F_s(γ s (τ+1)) = γ s τ`, `F_s = f_{c(s)}^N`, jointly continuous, and at `s₀` it lands at a repelling fixed point
`p` of `F_{s₀}`. Then for `s` near `s₀` it lands at a fixed point of `F_s` near `p`, uniformly in `s`. -/
theorem tails {A : Set ℝ} {s₀ : ℝ} (hs₀ : s₀ ∈ A) {c : ℝ → ℂ} (hc : ContinuousWithinAt c A s₀) {p : ℂ} {N : ℕ} (hp : (f (c s₀))^[N] p = p)
    (hM : 1 < ‖deriv (f (c s₀))^[N] p‖) {γ : ℝ → ℝ → ℂ} {T₀ : ℝ} (hγ : ContinuousOn (fun q : ℝ × ℝ => γ q.1 q.2) (A ×ˢ Ici T₀))
    (hF : ∀ s ∈ A, ∀ τ, T₀ ≤ τ → (f (c s))^[N] (γ s (τ + 1)) = γ s τ) (h0 : Tendsto (γ s₀) atTop (𝓝 p)) :
    ∀ ε > 0, ∃ δ > 0, ∃ T, T₀ ≤ T ∧ ∀ s ∈ A, |s - s₀| < δ → ∃ z ∈ ball p ε, (f (c s))^[N] z = z ∧ Tendsto (γ s) atTop (𝓝 z) ∧
      ∀ τ, T ≤ τ → γ s τ ∈ ball p ε := by
  obtain ⟨ρ, hρ, lam, hlam, hex, hfix⟩ := repel hp hM
  intro ε hε
  set r := min (ρ / 4) (ε / 4) with hr
  have hr0 : 0 < r := by positivity
  have hrρ : r ≤ ρ / 4 := min_le_left _ _
  have hrε : r ≤ ε / 4 := min_le_right _ _
  obtain ⟨T₁, hT₁⟩ := (Metric.tendsto_atTop.1 h0) (r / 2) (by positivity)
  set T := max T₀ T₁ with hT
  obtain ⟨δ₁, hδ₁, h1⟩ := hfix (r / 4) (by positivity)
  -- closeness on one fundamental interval
  have h2 : ∀ᶠ s in 𝓝[A] s₀, ∀ τ ∈ Icc T (T + 1), dist (γ s τ) p < r / 2 := by
    rw [eventually_nhdsWithin_iff]
    have := isCompact_Icc.eventually_forall_of_forall_eventually (x₀ := s₀) (K := Icc T (T + 1))
      (P := fun s τ => s ∈ A → τ ∈ Icc T (T + 1) → dist (γ s τ) p < r / 2) (fun τ hτ => by
        have h3 := hγ (s₀, τ) ⟨hs₀, (le_max_left _ _).trans hτ.1⟩
        have h4 : dist (γ s₀ τ) p < r / 2 := hT₁ τ ((le_max_right _ _).trans hτ.1)
        have h5 := (h3.dist (continuousWithinAt_const (b := p))).eventually (gt_mem_nhds h4)
        rw [eventually_nhdsWithin_iff] at h5
        filter_upwards [h5] with q hq hqA hqτ
        exact hq ⟨hqA, (le_max_left _ _).trans hqτ.1⟩)
    filter_upwards [this] with s hs hsA τ hτ using hs τ hτ hsA hτ
  have h3 : ∀ᶠ s in 𝓝[A] s₀, ‖c s - c s₀‖ < min δ₁ ρ := by
    have := (Metric.tendsto_nhds.1 hc) (min δ₁ ρ) (lt_min hδ₁ hρ)
    simpa only [dist_eq_norm] using this
  obtain ⟨δ, hδ, h4⟩ := Metric.mem_nhdsWithin_iff.1 (h2.and h3)
  refine ⟨δ, hδ, T, le_max_left _ _, fun s hs hsδ => ?_⟩
  obtain ⟨h5, h6⟩ := h4 ⟨by rwa [mem_ball, Real.dist_eq], hs⟩
  obtain ⟨z, hz, hzf⟩ := h1 (c s) (h6.trans_le (min_le_left _ _))
  have h7 := hex (c s) (h6.trans_le (min_le_right _ _))
  rw [mem_ball_iff_norm] at hz
  have hzρ : z ∈ ball p ρ := mem_ball_iff_norm.2 (by linarith)
  have hcont : ContinuousOn (γ s) (Ici T₀) := hγ.comp (f := fun τ => (s, τ)) (by fun_prop) fun τ hτ => ⟨hs, hτ⟩
  -- one step of the contraction
  have hst : ∀ τ, T ≤ τ → ‖γ s (τ + 1) - z‖ ≤ r → ‖γ s (τ + 1) - z‖ ≤ lam⁻¹ * ‖γ s τ - z‖ := fun τ hτ h8 => by
    have h9 : γ s (τ + 1) ∈ ball p ρ := mem_ball_iff_norm.2 (by
      have := norm_add_le (γ s (τ + 1) - z) (z - p); rw [sub_add_sub_cancel] at this; linarith)
    have h10 := h7 _ h9 z hzρ
    rw [hF s hs τ ((le_max_left _ _).trans hτ), hzf] at h10
    rw [le_inv_mul_iff₀ (by linarith)]; exact h10
  have hli : lam⁻¹ < 1 := inv_lt_one_of_one_lt₀ hlam
  have hli0 : 0 < lam⁻¹ := inv_pos.2 (by linarith)
  have hinit : ∀ τ ∈ Icc T (T + 1), ‖γ s τ - z‖ < r := fun τ hτ => by
    have h8 := h5 τ hτ
    rw [dist_eq_norm] at h8
    have := norm_sub_le (γ s τ - p) (z - p); rw [sub_sub_sub_cancel_right] at this; linarith
  -- the curve does not leave the disk
  have hstay : ∀ τ, T ≤ τ → ‖γ s τ - z‖ < r := by
    by_contra! hcon
    obtain ⟨τ₁, hτ₁, h8⟩ := hcon
    set E : Set ℝ := {τ | τ ∈ Icc T τ₁ ∧ r ≤ ‖γ s τ - z‖} with hE
    have hEc : IsClosed E := by
      have : ContinuousOn (fun τ => ‖γ s τ - z‖) (Icc T τ₁) :=
        ((hcont.mono (Icc_subset_Ici_self.trans (Ici_subset_Ici.2 (le_max_left T₀ T₁)))).sub continuousOn_const).norm
      exact this.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Ici
    have hEb : BddBelow E := ⟨T, fun τ hτ => hτ.1.1⟩
    have hEm := hEc.csInf_mem ⟨τ₁, ⟨hτ₁, le_rfl⟩, h8⟩ hEb
    set τ₂ := sInf E
    have h9 : ∀ τ, T ≤ τ → τ < τ₂ → ‖γ s τ - z‖ < r := fun τ h10 h11 => by
      by_contra! h12
      exact absurd (csInf_le hEb ⟨⟨h10, h11.le.trans hEm.1.2⟩, h12⟩) (not_le.2 h11)
    have h10 : T + 1 < τ₂ := by
      by_contra! h11
      exact absurd hEm.2 (not_le.2 (hinit τ₂ ⟨hEm.1.1, h11⟩))
    -- at the first exit the distance is exactly `r`
    have h11 : ‖γ s τ₂ - z‖ ≤ r := by
      have h12 : Tendsto (fun τ => ‖γ s τ - z‖) (𝓝[<] τ₂) (𝓝 ‖γ s τ₂ - z‖) := by
        have h13 := (hcont τ₂ ((le_max_left _ _).trans hEm.1.1))
        have h14 : Tendsto (γ s) (𝓝[<] τ₂) (𝓝 (γ s τ₂)) := h13.mono_left (by
          rw [nhdsWithin_le_iff]
          filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (show T₀ < τ₂ by linarith [le_max_left T₀ T₁]))] with τ hτ using (mem_Ioi.1 hτ).le)
        exact (h14.sub tendsto_const_nhds).norm
      refine le_of_tendsto h12 ?_
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (show T < τ₂ by linarith))] with τ h13 h14
      exact (h9 τ (le_of_lt h14) h13).le
    have h12 := hst (τ₂ - 1) (by linarith) (by rwa [sub_add_cancel])
    rw [sub_add_cancel] at h12
    have h13 := h9 (τ₂ - 1) (by linarith) (by linarith)
    have h14 := hEm.2
    have h15 := norm_nonneg (γ s (τ₂ - 1) - z)
    nlinarith
  have hdec : ∀ j : ℕ, ∀ τ, T + j ≤ τ → ‖γ s τ - z‖ ≤ lam⁻¹ ^ j * r := fun j => by
    induction j with
    | zero => intro τ hτ; rw [pow_zero, one_mul]; exact (hstay τ (by simpa using hτ)).le
    | succ j ih =>
      intro τ hτ
      push_cast at hτ
      have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
      have h8 := hst (τ - 1) (by linarith) (by rw [sub_add_cancel]; exact (hstay τ (by linarith)).le)
      rw [sub_add_cancel] at h8
      have h9 := ih (τ - 1) (by linarith)
      calc _ ≤ lam⁻¹ * (lam⁻¹ ^ j * r) := h8.trans (by gcongr)
        _ = _ := by ring
  refine ⟨z, mem_ball_iff_norm.2 (by linarith), hzf, ?_, fun τ hτ => ?_⟩
  · rw [Metric.tendsto_atTop]
    intro e he
    have h8 : Tendsto (fun j : ℕ => lam⁻¹ ^ j * r) atTop (𝓝 0) := by
      have := (tendsto_pow_atTop_nhds_zero_of_lt_one hli0.le hli).mul_const r; rwa [zero_mul] at this
    obtain ⟨j, hj⟩ := (h8.eventually (gt_mem_nhds he)).exists
    exact ⟨T + j, fun τ hτ => by rw [dist_eq_norm]; exact (hdec j τ hτ).trans_lt hj⟩
  · have h8 := hstay τ hτ
    have := norm_add_le (γ s τ - z) (z - p); rw [sub_add_sub_cancel] at this
    exact mem_ball_iff_norm.2 (by linarith)

/-- two fixed points of the iterate near a repelling point are equal -/
lemma repel_unique {c₀ p : ℂ} {N : ℕ} (hp : (f c₀)^[N] p = p) (hM : 1 < ‖deriv (f c₀)^[N] p‖) : ∃ ρ > 0, ∀ c : ℂ, ‖c - c₀‖ < ρ →
    ∀ u ∈ ball p ρ, ∀ w ∈ ball p ρ, (f c)^[N] u = u → (f c)^[N] w = w → u = w := by
  obtain ⟨ρ, hρ, lam, hlam, hex, -⟩ := repel hp hM
  refine ⟨ρ, hρ, fun c hc u hu w hw h1 h2 => ?_⟩
  have h3 := hex c hc u hu w hw
  rw [h1, h2] at h3
  by_contra h4
  have := norm_pos_iff.2 (sub_ne_zero.2 h4)
  nlinarith

end MLC.Centers
end
