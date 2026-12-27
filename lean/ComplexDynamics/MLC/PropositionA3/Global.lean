/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Displacement

@[expose] public section

/-! # PropositionA3, Global

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section glob
variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {M : ℕ → ℝ} {q : ℂ → ℂ}

lemma PartC.countable (h : PartC (𝒰 : Filter ℕ) B j S η) : S.Countable := by
  have : S = ⋃ n : ℕ, S ∩ closedBall 0 n := by
    rw [← inter_iUnion, iUnion_closedBall_nat, inter_univ]
  rw [this]
  exact countable_iUnion fun n => (h.fin n).countable

lemma compl_preconnected {T : Set ℂ} (hT : T.Countable) : IsPreconnected Tᶜ :=
  (hT.isConnected_compl_of_one_lt_rank (by rw [Complex.rank_real_complex]; norm_num)).isPreconnected

/-- the zeros of the limit differential, with the limit set, are countable -/
lemma Nrm.countable (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) : (S ∪ {x | x ∉ S ∧ q x = 0}).Countable := by
  refine H.partC.countable.union ?_
  have ho : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  have han : AnalyticOnNhd ℂ q Sᶜ := L.diff.analyticOnNhd ho
  have hne : ¬ ∀ x ∈ Sᶜ, q x = 0 := by
    intro h0
    obtain ⟨h, h1, h2, h3⟩ := L.germ
    refine h3 ?_
    have hS : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x ∈ Sᶜ := by
      filter_upwards [mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0 : ℂ) one_pos), self_mem_nhdsWithin] with x hx hx' hxS
      have := H.partC.sep x hxS 0 H.partC.zero hx'
      rw [mem_ball, dist_eq_norm] at hx; linarith
    have h4 : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = 0 := by
      filter_upwards [h2, hS] with x a1 a2; rw [a1, h0 x a2, mul_zero]
    exact (h1.frequently_zero_iff_eventually_zero).1 h4.frequently
  refine IsLindelof.countable_of_isDiscrete (HereditarilyLindelofSpace.isLindelof _) (isDiscrete_iff_nhdsNE.2 fun x hx => ?_)
  rcases (han x hx.1).eventually_eq_zero_or_eventually_ne_zero with h | h
  · exact absurd (han.eqOn_zero_of_preconnected_of_eventuallyEq_zero (compl_preconnected H.partC.countable) hx.1 h) hne
  · rw [← disjoint_iff, disjoint_principal_right]
    filter_upwards [h] with y hy hy'
    exact hy hy'.2

/-- circles of small radius avoid a countable set -/
lemma exists_circle {T : Set ℂ} (hT : T.Countable) (x : ℂ) {r : ℝ} (hr : 0 < r) : ∃ s ∈ Ioo 0 r, sphere x s ⊆ Tᶜ := by
  have h1 : ((fun y => dist y x) '' T).Countable := hT.image _
  obtain ⟨s, hs, hs'⟩ := (h1.dense_compl ℝ).inter_open_nonempty (Ioo 0 r) isOpen_Ioo (nonempty_Ioo.2 hr)
  exact ⟨s, hs, fun y hy hyT => hs' ⟨y, hyT, hy⟩⟩

lemma exists_not_mem {T : Set ℂ} (hT : T.Countable) (x : ℂ) {r : ℝ} (hr : 0 < r) : ∃ y ∈ ball x r, y ∉ T := by
  obtain ⟨s, hs, h⟩ := exists_circle hT x hr
  have : circleMap x s 0 ∈ sphere x s := circleMap_mem_sphere _ hs.1.le _
  exact ⟨_, by rw [mem_ball, mem_sphere.1 this]; exact hs.2, h this⟩

/-- **The displacement is `O(σ)` everywhere**, if this holds near one point. -/
lemma OO.everywhere (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {σ : ℕ → ℝ} (hσ : ∀ n, ‖(B n).mult - 1‖ ≤ σ n) {y : ℂ}
    (hO : OO 𝒰 σ (fun n => uu (B n) (j n)) y) (x : ℂ) : OO 𝒰 σ (fun n => uu (B n) (j n)) x := by
  have hσ0 : ∀ n, 0 ≤ σ n := fun n => (norm_nonneg _).trans (hσ n)
  set T := S ∪ {x | x ∉ S ∧ q x = 0}
  have hT := L.countable H
  set W := {x | OO 𝒰 σ (fun n => uu (B n) (j n)) x}
  have hW : IsOpen W := isOpen_OO _ _
  have hTW : Tᶜ ⊆ W := by
    refine (compl_preconnected hT).subset_of_closure_inter_subset hW ?_ ?_
    · obtain ⟨r, hr, h⟩ := Metric.isOpen_iff.1 hW y hO
      obtain ⟨z, hz, hz'⟩ := exists_not_mem hT y hr
      exact ⟨z, hz', h hz⟩
    · rintro x₀ ⟨hx, hx'⟩
      have h1 : x₀ ∉ S := fun h => hx' (Or.inl h)
      obtain ⟨s, m, Lam, D⟩ := exists_loc H L h1 fun h => hx' (Or.inr ⟨h1, h⟩)
      obtain ⟨z, hz, hz'⟩ := Metric.mem_closure_iff.1 hx s D.s_pos
      exact D.step H L.one_le hσ (by rwa [mem_ball, dist_comm]) hz
  obtain ⟨s, hs, hsT⟩ := exists_circle hT x one_pos
  obtain ⟨C, hC, h⟩ := OO.compact hσ0 (isCompact_sphere x s) fun z hz => hTW (hsT hz)
  refine ⟨s, hs.1, C, hC, h.mono fun n hn z hz => ?_⟩
  exact Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball (differentiable_uu (B n) (j n)).diffContOnCl
    (fun w hw => hn w (by rwa [frontier_ball _ hs.1.ne'] at hw)) (subset_closure hz)

/-- **The variation of the differential under the return**, divided by a gauge. -/
lemma lim_diff (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {τ : ℕ → ℂ} (hτ : Tendsto τ 𝒰 (𝓝 0)) (hτ0 : ∀ᶠ n in 𝒰, τ n ≠ 0)
    {v : ℂ → ℂ} (hv : Differentiable ℂ v)
    (hu : TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / τ n) v 𝒰 univ) {a : ℂ} (ha : a ∉ S) :
    Tendsto (fun z : ℕ × ℂ => (PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) * deriv (GG (B z.1) (j z.1)) z.2 ^ 2 -
      PP (B z.1) (j z.1) z.2) / (τ z.1 * M z.1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (2 * deriv v a * q a + v a * deriv q a)) := by
  have ho : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  have hM : ∀ n, (M n : ℂ) ≠ 0 := fun n => Complex.ofReal_ne_zero.2 (one_pos.trans_le (L.one_le n)).ne'
  -- the convergences
  have c1 := tlu_tendsto isOpen_univ hu hv.continuous.continuousOn (mem_univ a)
  have hdu : ∀ n, DifferentiableOn ℂ (fun x => uu (B n) (j n) x / τ n) univ := fun n =>
    ((differentiable_uu _ _).div_const _).differentiableOn
  have c2 := tlu_tendsto isOpen_univ (hu.deriv (Eventually.of_forall hdu) isOpen_univ)
    (hv.contDiff (n := 1)).continuous_deriv_one.continuousOn (mem_univ a)
  have c2' : Tendsto (fun z : ℕ × ℂ => deriv (uu (B z.1) (j z.1)) z.2 / τ z.1) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (deriv v a)) := by
    refine c2.congr fun z => ?_
    simp only [Function.comp_apply]; exact deriv_div_const _
  have ht : Tendsto (fun z : ℕ × ℂ => τ z.1) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := hτ.comp tendsto_fst
  have ht0 : ∀ᶠ z : ℕ × ℂ in (𝒰 : Filter ℕ) ×ˢ 𝓝 a, τ z.1 ≠ 0 := tendsto_fst.eventually hτ0
  have c3 : Tendsto (fun z : ℕ × ℂ => uu (B z.1) (j z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
    have := c1.mul ht; rw [mul_zero] at this
    exact this.congr' (ht0.mono fun z hz => div_mul_cancel₀ _ hz)
  have c4 : Tendsto (fun z : ℕ × ℂ => deriv (uu (B z.1) (j z.1)) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
    have := c2'.mul ht; rw [mul_zero] at this
    exact this.congr' (ht0.mono fun z hz => div_mul_cancel₀ _ hz)
  have c5 : Tendsto (fun z : ℕ × ℂ => GG (B z.1) (j z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 a) := by
    have := c3.add tendsto_snd; rw [zero_add] at this
    exact this.congr fun z => by simp [uu]
  have c6 := tlu_tendsto ho L.conv L.diff.continuousOn ha
  -- the difference quotient
  have hdist : ∃ r > 0, ball a r ⊆ Sᶜ := Metric.isOpen_iff.1 ho a ha
  obtain ⟨r, hr, hrS⟩ := hdist
  have hfar := H.far (V := ball a (r / 2)) (r := ‖a‖ + r / 2) (d := r / 2) (by positivity) (fun x hx => by
    rw [mem_ball, dist_eq_norm] at hx; rw [mem_closedBall_zero_iff]
    have := norm_sub_norm_le x a; linarith) (fun x hx s hs => by
    by_contra hlt; push Not at hlt
    refine hrS (show s ∈ ball a r from ?_) hs
    rw [mem_ball, dist_eq_norm] at hx ⊢
    have := norm_sub_le_norm_sub_add_norm_sub s x a; rw [norm_sub_rev s x] at this; linarith)
  have hdF : ∀ᶠ n in 𝒰, DifferentiableOn ℂ (fun x => PP (B n) (j n) x / M n) (ball a (r / 2)) := by
    filter_upwards [hfar] with n hn x hx
    exact ((PP_differentiableAt (H.ell_ne n) fun h => by
      have := hn x hx x h; rw [sub_self, norm_zero] at this; linarith).div_const _).differentiableWithinAt
  have hsub2 : ball a (r / 2) ⊆ Sᶜ := (ball_subset_ball (by linarith)).trans hrS
  have hdc := (L.conv.mono hsub2).deriv hdF isOpen_ball
  have hq' : ContinuousOn (deriv q) (ball a (r / 2)) :=
    ((L.diff.mono hsub2).deriv isOpen_ball).continuousOn
  have c7 := tlu_tendsto isOpen_ball hdc hq' (mem_ball_self (by positivity : 0 < r / 2))
  have c8 : Tendsto (fun z : ℕ × ℂ => (PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) / M z.1 - PP (B z.1) (j z.1) z.2 / M z.1) / τ z.1 -
      deriv q a * (uu (B z.1) (j z.1) z.2 / τ z.1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    set K := ‖v a‖ + 1
    have hK : 0 < K := by positivity
    obtain ⟨pa, h1, pb, h2, h12⟩ := eventually_prod_iff.1 (Metric.tendsto_nhds.1 c7 (ε / (2 * K)) (by positivity))
    obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 (inter_mem h2 (ball_mem_nhds a (by positivity : 0 < r / 2)))
    have e1 : ∀ᶠ z : ℕ × ℂ in (𝒰 : Filter ℕ) ×ˢ 𝓝 a, z.2 ∈ ball a s := tendsto_snd.eventually (ball_mem_nhds a hs)
    have e2 : ∀ᶠ z : ℕ × ℂ in (𝒰 : Filter ℕ) ×ˢ 𝓝 a, ‖uu (B z.1) (j z.1) z.2 / τ z.1‖ < K :=
      c1.norm.eventually (gt_mem_nhds (by simp only [K]; linarith))
    filter_upwards [tendsto_fst.eventually h1, tendsto_fst.eventually hdF, e1, c5.eventually (ball_mem_nhds a hs), e2, ht0]
      with ⟨n, x⟩ a1 a2 a3 a4 a5 a6
    simp only at a1 a2 a3 a4 a5 a6
    set F : ℂ → ℂ := fun x => PP (B n) (j n) x / M n
    have b1 : ∀ w ∈ ball a s, HasDerivAt (fun w => F w - deriv q a * w) (deriv F w - deriv q a) w := fun w hw => by
      have := (a2.differentiableAt (isOpen_ball.mem_nhds (hs' hw).2)).hasDerivAt
      simpa using this.fun_sub ((hasDerivAt_id' w).const_mul (deriv q a))
    have b2 := (convex_ball a s).norm_image_sub_le_of_norm_deriv_le (C := ε / (2 * K)) (fun w hw => (b1 w hw).differentiableAt)
      (fun w hw => by
        rw [(b1 w hw).deriv, ← dist_eq_norm]
        exact (h12 a1 (hs' hw).1).le) a3 a4
    have e : (F (GG (B n) (j n) x) - F x) / τ n - deriv q a * (uu (B n) (j n) x / τ n) =
        (F (GG (B n) (j n) x) - deriv q a * GG (B n) (j n) x - (F x - deriv q a * x)) / τ n := by
      simp only [uu]; ring
    rw [dist_zero_right]
    show ‖(F (GG (B n) (j n) x) - F x) / τ n - deriv q a * (uu (B n) (j n) x / τ n)‖ < ε
    rw [e, norm_div]
    calc _ ≤ ε / (2 * K) * ‖GG (B n) (j n) x - x‖ / ‖τ n‖ := by gcongr
      _ = ε / (2 * K) * ‖uu (B n) (j n) x / τ n‖ := by rw [norm_div]; simp only [uu]; ring
      _ ≤ ε / (2 * K) * K := by gcongr
      _ < ε := by field_simp; linarith
  have c9 : Tendsto (fun z : ℕ × ℂ => ((PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) / M z.1 - PP (B z.1) (j z.1) z.2 / M z.1) / τ z.1 -
      deriv q a * (uu (B z.1) (j z.1) z.2 / τ z.1) + deriv q a * (uu (B z.1) (j z.1) z.2 / τ z.1)) * (1 + deriv (uu (B z.1) (j z.1)) z.2) ^ 2 +
      PP (B z.1) (j z.1) z.2 / M z.1 * (deriv (uu (B z.1) (j z.1)) z.2 / τ z.1) * (2 + deriv (uu (B z.1) (j z.1)) z.2))
      ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 ((0 + deriv q a * v a) * (1 + 0) ^ 2 + q a * deriv v a * (2 + 0))) :=
    ((c8.add (c1.const_mul _)).mul ((c4.const_add 1).pow 2)).add ((c6.mul c2').mul (c4.const_add 2))
  have e : 2 * deriv v a * q a + v a * deriv q a = (0 + deriv q a * v a) * (1 + 0) ^ 2 + q a * deriv v a * (2 + 0) := by ring
  rw [e]
  refine c9.congr' (ht0.mono fun z hz => ?_)
  rw [deriv_uu]
  have := hM z.1
  field_simp
  ring

/-- a limit of `u / τ` exists as soon as `u = O(τ)` near one point -/
lemma exists_limit (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {τ : ℕ → ℂ} (hτ : ∀ n, ‖(B n).mult - 1‖ ≤ ‖τ n‖) {y : ℂ}
    (hO : OO 𝒰 (fun n => ‖τ n‖) (fun n => uu (B n) (j n)) y) :
    ∃ v : ℂ → ℂ, Differentiable ℂ v ∧ TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / τ n) v 𝒰 univ := by
  have hτ0 : ∀ n, 0 < ‖τ n‖ := fun n => (norm_pos_iff.2 (sub_ne_zero.2 (H.m1 n))).trans_le (hτ n)
  obtain ⟨v, hv, h⟩ := montel (𝒰 := 𝒰) isOpen_univ (F := fun n x => uu (B n) (j n) x / τ n) fun x _ => by
    obtain ⟨r, hr, C, hC, h⟩ := hO.everywhere H L hτ x
    refine ⟨r, hr, C, h.mono fun n hn => ⟨((differentiable_uu _ _).div_const _).differentiableOn, fun w hw => ?_⟩⟩
    rw [norm_div, div_le_iff₀ (hτ0 n)]; exact hn w hw
  exact ⟨v, differentiableOn_univ.1 hv, h⟩

end glob

lemma sq_norm_add (a b : ℂ) (r : ℝ) : ‖a + (r : ℂ) * b‖ ^ 2 = ‖a‖ ^ 2 + 2 * r * (b * conj a).re + r ^ 2 * ‖b‖ ^ 2 := by
  rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply,
    Complex.normSq_apply, Complex.normSq_apply, Complex.mul_re, Complex.conj_re, Complex.conj_im, add_re, add_im,
    Complex.re_ofReal_mul, Complex.im_ofReal_mul]
  ring

/-- `2 v' q + v q'` -/
noncomputable def SS (v q : ℂ → ℂ) (x : ℂ) : ℂ := 2 * deriv v x * q x + v x * deriv q x

/-- The density `E` of A.3 for the value `s` of `S` and the value `q` of the differential. -/
noncomputable def Ed (θ s q : ℂ) : ℝ := ‖s‖ - (θ * s * conj q).re / ‖q‖

lemma Ed_nonneg {θ : ℂ} (hθ : ‖θ‖ = 1) (s q : ℂ) : 0 ≤ Ed θ s q := by
  rw [Ed, sub_nonneg]
  rcases eq_or_ne q 0 with rfl | hq
  · simp
  · rw [div_le_iff₀ (norm_pos_iff.2 hq)]
    refine (re_le_norm _).trans ?_
    rw [norm_mul, norm_mul, hθ, one_mul, RCLike.norm_conj]

/-- `E = 0` means that `θ s / q` is real -/
lemma real_of_Ed {θ s q : ℂ} (hθ : ‖θ‖ = 1) (hq : q ≠ 0) (h : Ed θ s q ≤ 0) : (θ * (s / q)).im = 0 := by
  have hq' := norm_pos_iff.2 hq
  have h1 : ‖s‖ * ‖q‖ ≤ (θ * s * conj q).re := by
    rw [Ed, sub_nonpos, le_div_iff₀ hq'] at h; exact h
  have h2 : ‖θ * s * conj q‖ = ‖s‖ * ‖q‖ := by rw [norm_mul, norm_mul, hθ, one_mul, RCLike.norm_conj]
  have h3 : (θ * s * conj q).im = 0 := by
    rw [← h2] at h1
    exact ((Complex.abs_re_eq_norm).1 (le_antisymm (abs_re_le_norm _) (h1.trans (le_abs_self _))))
  have e : θ * (s / q) = θ * s * conj q / ((‖q‖ ^ 2 : ℝ) : ℂ) := by
    have : ((‖q‖ ^ 2 : ℝ) : ℂ) = q * conj q := by rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    rw [this]
    have hc : conj q ≠ 0 := (map_ne_zero _).2 hq
    field_simp
  rw [e, Complex.div_ofReal_im, h3, zero_div]

/-- the logarithmic derivative times `x` -/
lemma order_lemma {q h v : ℂ → ℂ} {κ : ℂ} (hh : AnalyticAt ℂ h 0) (hq : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x)
    (hne : ¬ ∀ᶠ x in 𝓝 (0 : ℂ), h x = 0) (hv : AnalyticAt ℂ v 0) (hv0 : v 0 = 0)
    (hS : ∀ᶠ x in 𝓝[≠] (0 : ℂ), SS v q x = κ * q x) : ∃ k : ℕ, κ = k * deriv v 0 := by
  obtain ⟨k, g, hg, hg0, he⟩ := hh.exists_eventuallyEq_pow_smul_ne_zero_iff.2 hne
  refine ⟨k, ?_⟩
  have he' : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x ^ k * g x = x ^ 2 * q x := by
    filter_upwards [hq, he.filter_mono nhdsWithin_le_nhds] with x h1 h2
    rw [← h1, h2, sub_zero, smul_eq_mul]
  -- the derivative
  have hd : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x * deriv q x * g x = q x * ((k - 2) * g x + x * deriv g x) := by
    have h1 : ∀ᶠ x in 𝓝[≠] (0 : ℂ), ∀ᶠ y in 𝓝 x, y ^ k * g y = y ^ 2 * q y := by
      have := eventually_eventually_nhdsWithin.2 he'
      filter_upwards [this, self_mem_nhdsWithin] with x h1 h2
      rwa [nhdsWithin_eq_nhds.2 (isOpen_compl_singleton.mem_nhds h2)] at h1
    filter_upwards [h1, he', hg.eventually_analyticAt.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x h1 h2 h3 h4
    have h4 : x ≠ 0 := h4
    have e1 : q =ᶠ[𝓝 x] fun y => y ^ k * g y / y ^ 2 := by
      filter_upwards [h1, isOpen_compl_singleton.mem_nhds h4] with y a1 a2
      have a2 : y ≠ 0 := a2
      rw [a1]; field_simp
    have e2 : HasDerivAt (fun y => y ^ k * g y / y ^ 2) _ x :=
      (((hasDerivAt_pow k x).mul h3.differentiableAt.hasDerivAt).div (hasDerivAt_pow 2 x) (pow_ne_zero 2 h4))
    have e3 : q x = x ^ k * g x / x ^ 2 := e1.self_of_nhds
    have e4 : ((fun y : ℂ => y ^ k) * g) x = x ^ k * g x := rfl
    rw [e1.deriv_eq, e2.deriv, e3, e4]
    rcases k with _ | k
    · field_simp; push_cast; ring
    · rw [Nat.add_sub_cancel]; field_simp; push_cast; ring
  have hgne : ∀ᶠ x in 𝓝[≠] (0 : ℂ), g x ≠ 0 := (hg.continuousAt.eventually_ne hg0).filter_mono nhdsWithin_le_nhds
  have hslope : Tendsto (fun x => v x / x) (𝓝[≠] 0) (𝓝 (deriv v 0)) := by
    have := hv.differentiableAt.hasDerivAt.tendsto_slope
    refine this.congr fun x => ?_
    rw [slope_def_field, hv0, sub_zero, sub_zero]
  have hlim : Tendsto (fun x => 2 * deriv v x + v x / x * ((k - 2) + x * deriv g x / g x)) (𝓝[≠] 0)
      (𝓝 (2 * deriv v 0 + deriv v 0 * ((k - 2) + 0 * deriv g 0 / g 0))) := by
    refine Tendsto.add ?_ (hslope.mul (tendsto_const_nhds.add ?_))
    · exact (hv.deriv.continuousAt.tendsto.const_mul 2).mono_left nhdsWithin_le_nhds
    · exact ((continuousAt_id.mul hg.deriv.continuousAt).div hg.continuousAt hg0).tendsto.mono_left nhdsWithin_le_nhds
  have hκ : ∀ᶠ x in 𝓝[≠] (0 : ℂ), 2 * deriv v x + v x / x * ((k - 2) + x * deriv g x / g x) = κ := by
    filter_upwards [hS, hd, hgne, he', self_mem_nhdsWithin] with x h1 h2 h3 h4 h5
    have h5 : x ≠ 0 := h5
    have h6 : q x ≠ 0 := fun h => by
      rw [h, mul_zero] at h4; exact mul_ne_zero (pow_ne_zero k h5) h3 h4
    rw [SS] at h1
    have h7 : deriv q x = q x * ((k - 2) * g x + x * deriv g x) / (x * g x) := by
      field_simp; linear_combination h2
    rw [h7] at h1
    have h8 : (2 * deriv v x + v x / x * ((k - 2) + x * deriv g x / g x)) * q x = κ * q x := by
      rw [← h1]; field_simp
    exact mul_right_cancel₀ h6 h8
  have := tendsto_nhds_unique hlim (tendsto_const_nhds.congr' (hκ.mono fun x hx => hx.symm))
  rw [← this]; ring

end MLC.Ident
