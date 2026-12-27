/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Finite

@[expose] public section

/-! # PropositionA3, Finite Case

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

section finite2

lemma removable_bdd {F : ℂ → ℂ} {b : ℂ} {r C : ℝ} (hr : 0 < r) (hF : DifferentiableOn ℂ F (ball b r \ {b}))
    (hb : ∀ x ∈ ball b r \ {b}, ‖F x‖ ≤ C) : ∃ g : ℂ → ℂ, AnalyticAt ℂ g b ∧ ∀ᶠ x in 𝓝[≠] b, F x = g x := by
  have hn : ball b r ∈ 𝓝 b := ball_mem_nhds b hr
  have h := Complex.differentiableOn_update_limUnder_of_bddAbove hn hF ⟨C, by rintro _ ⟨x, hx, rfl⟩; exact hb x hx⟩
  refine ⟨_, h.analyticAt hn, ?_⟩
  filter_upwards [self_mem_nhdsWithin] with x hx
  rw [Function.update_of_ne hx]

/-- the order at infinity -/
lemma end_order {Q : ℂ → ℂ} {R K : ℝ} (hR : 0 ≤ R) (hQ : DifferentiableOn ℂ Q {x | R < ‖x‖})
    (hg : ∀ x : ℂ, R < ‖x‖ → ‖Q x‖ ≤ K * (1 + ‖x‖) ^ 4) (hne : ¬ ∀ᶠ x in cobounded ℂ, Q x = 0) :
    ∃ (m : ℤ) (c : ℂ), c ≠ 0 ∧ Tendsto (fun x => Q x / x ^ m) (cobounded ℂ) (𝓝 c) := by
  set r := 1 / (R + 1)
  have hr : 0 < r := by positivity
  have hr1 : r ≤ 1 := by simp only [r]; rw [div_le_one (by positivity)]; linarith
  have hK : 0 ≤ K := by
    have := hg ((R + 1 : ℝ) : ℂ) (by rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)]; linarith)
    exact nonneg_of_mul_nonneg_left ((norm_nonneg _).trans this) (by positivity)
  have hinv : ∀ y ∈ ball (0 : ℂ) r \ {0}, R < ‖y⁻¹‖ := fun y hy => by
    have h1 : 0 < ‖y‖ := norm_pos_iff.2 hy.2
    have h2 : ‖y‖ < r := by simpa using hy.1
    rw [norm_inv]
    have h3 : r⁻¹ < ‖y‖⁻¹ := (inv_lt_inv₀ hr h1).2 h2
    have h4 : r⁻¹ = R + 1 := by simp only [r]; rw [one_div, inv_inv]
    linarith
  have ho : IsOpen {x : ℂ | R < ‖x‖} := isOpen_lt continuous_const continuous_norm
  obtain ⟨g, hg1, hgF⟩ := removable_bdd (F := fun y => y ^ 4 * Q y⁻¹) (b := 0) (C := 16 * K) hr (fun y hy => by
      have h1 : DifferentiableAt ℂ Q y⁻¹ := hQ.differentiableAt (ho.mem_nhds (hinv y hy))
      have h2 : DifferentiableAt ℂ (fun y : ℂ => Q y⁻¹) y := DifferentiableAt.comp y h1 (differentiableAt_inv hy.2)
      exact ((differentiableAt_pow 4).mul h2).differentiableWithinAt) fun y hy => by
    have h1 : 0 < ‖y‖ := norm_pos_iff.2 hy.2
    have h2 : ‖y‖ < r := by simpa using hy.1
    rw [norm_mul, norm_pow]
    calc ‖y‖ ^ 4 * ‖Q y⁻¹‖ ≤ ‖y‖ ^ 4 * (K * (1 + ‖y⁻¹‖) ^ 4) := by gcongr; exact hg _ (hinv y hy)
      _ = K * (‖y‖ + 1) ^ 4 := by rw [norm_inv]; field_simp
      _ ≤ K * 2 ^ 4 := by gcongr; linarith
      _ = 16 * K := by ring
  have hinvT : Tendsto (fun x : ℂ => x⁻¹) (cobounded ℂ) (𝓝[≠] 0) := tendsto_nhdsWithin_iff.2
    ⟨tendsto_inv₀_cobounded, (eventually_ne_cobounded (0 : ℂ)).mono fun x hx => inv_ne_zero hx⟩
  have hgF' := hinvT.eventually hgF
  have hgne : ¬ ∀ᶠ y in 𝓝 (0 : ℂ), g y = 0 := fun h => hne <| by
    filter_upwards [hgF', hinvT.eventually (h.filter_mono nhdsWithin_le_nhds), eventually_ne_cobounded (0 : ℂ)] with x h1 h2 h3
    rw [h2, inv_inv] at h1
    exact (mul_eq_zero.1 h1).resolve_left (pow_ne_zero 4 (inv_ne_zero h3))
  obtain ⟨k, u, hu, hu0, he⟩ := hg1.exists_eventuallyEq_pow_smul_ne_zero_iff.2 hgne
  refine ⟨4 - k, u 0, hu0, ?_⟩
  refine ((hu.continuousAt.tendsto.comp (hinvT.mono_right nhdsWithin_le_nhds))).congr' ?_
  filter_upwards [hgF', hinvT.eventually (he.filter_mono nhdsWithin_le_nhds), eventually_ne_cobounded (0 : ℂ)] with x h1 h2 h3
  rw [h2, inv_inv, sub_zero, smul_eq_mul] at h1
  have h4 : Q x = x ^ 4 * ((x⁻¹) ^ k * u x⁻¹) := by rw [← h1]; field_simp
  simp only [Function.comp_apply]
  rw [h4, zpow_sub₀ h3, zpow_natCast]
  rw [show ((4 : ℤ)) = ((4 : ℕ) : ℤ) by norm_num, zpow_natCast, inv_pow]
  generalize u x⁻¹ = w
  field_simp

/-- an entire function of linear growth is affine -/
lemma affine_of_growth {v : ℂ → ℂ} (hv : Differentiable ℂ v) {C : ℝ} (h : ∀ x, ‖v x‖ ≤ C * (1 + ‖x‖)) :
    ∃ a b : ℂ, ∀ x, v x = a + b * x := by
  have hC : 0 ≤ C := by have := (norm_nonneg _).trans (h 0); simpa using this
  have hv' : Differentiable ℂ (deriv v) := (hv.contDiff (n := 2)).differentiable_deriv_two
  have hb : ∀ x, ‖deriv v x‖ ≤ 2 * C := fun x => by
    have hR : 0 < 1 + ‖x‖ := by positivity
    have := norm_deriv_le_of_forall_mem_sphere_norm_le (c := x) (f := v) (C := C * (2 * (1 + ‖x‖))) hR hv.diffContOnCl fun z hz => by
      refine (h z).trans ?_
      rw [mem_sphere, dist_eq_norm] at hz
      have := norm_sub_norm_le z x
      gcongr; linarith
    refine this.trans (le_of_eq ?_); field_simp
  have hc : ∀ x, deriv v x = deriv v 0 := fun x => hv'.apply_eq_apply_of_bounded
    (isBounded_iff_forall_norm_le.2 ⟨2 * C, by rintro _ ⟨x, rfl⟩; exact hb x⟩) x 0
  refine ⟨v 0, deriv v 0, fun x => ?_⟩
  have hd : ∀ x, HasDerivAt (fun x => v x - deriv v 0 * x) 0 x := fun x => by
    have := (hv x).hasDerivAt.fun_sub ((hasDerivAt_id' x).const_mul (deriv v 0))
    rwa [hc x, mul_one, sub_self] at this
  have := is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) x 0
  simp only [mul_zero, sub_zero] at this
  linear_combination this

/-- integration along a ray -/
lemma ray {F F' : ℂ → ℂ} {e : ℂ} (he : ‖e‖ = 1) {ρ₁ ρ M : ℝ} (h : ρ₁ ≤ ρ)
    (hd : ∀ t ∈ Icc ρ₁ ρ, HasDerivAt F (F' (t * e)) (t * e)) (hb : ∀ t ∈ Icc ρ₁ ρ, ‖F' (t * e)‖ ≤ M) :
    ‖F (ρ * e)‖ ≤ ‖F (ρ₁ * e)‖ + M * (ρ - ρ₁) := by
  have hd' : ∀ t ∈ Icc ρ₁ ρ, HasDerivWithinAt (fun t : ℝ => F (t * e)) (e * F' (t * e)) (Icc ρ₁ ρ) t := fun t ht => by
    have a3 : HasDerivAt (fun t : ℝ => (t : ℂ) * e) e t := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := t)).mul_const e
    exact (HasDerivAt.scomp (h := fun t : ℝ => (t : ℂ) * e) t (hd t ht) a3).hasDerivWithinAt
  have hmv := norm_image_sub_le_of_norm_deriv_le_segment' (C := M) hd' (fun t ht => by
    rw [norm_mul, he, one_mul]; exact hb t (Ico_subset_Icc_self ht)) ρ (right_mem_Icc.2 h)
  have := norm_sub_norm_le (F (ρ * e)) (F (ρ₁ * e)); linarith

/-- the derivative of `v² Q` -/
lemma hasDerivAt_sq {v Q s : ℂ → ℂ} {x : ℂ} (hv : DifferentiableAt ℂ v x) (hQ : DifferentiableAt ℂ Q x) (hs : s x = SS v Q x) :
    HasDerivAt (fun x => v x ^ 2 * Q x) (v x * s x) x := by
  have a2 := (hv.hasDerivAt.fun_pow 2).fun_mul hQ.hasDerivAt
  convert a2 using 1
  rw [hs, SS]; push_cast; ring

/-- the bound on one circle -/
lemma v_growth_aux {v Q s : ℂ → ℂ} (hv : Differentiable ℂ v) {ρ₁ ρ K a C4 : ℝ} {m : ℕ} (ha : 0 < a) (hK : 0 ≤ K) (hC4 : 0 ≤ C4)
    (hρ1 : 1 ≤ ρ₁) (hρ : ρ₁ ≤ ρ) (hQ : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → DifferentiableAt ℂ Q x) (hSS : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → s x = SS v Q x)
    (hlow : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → a * ‖x‖ ^ m ≤ ‖Q x‖) (hs : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → ‖s x‖ ≤ K * ‖x‖ ^ m)
    (h4 : ∀ x ∈ sphere (0 : ℂ) ρ₁, ‖v x ^ 2 * Q x‖ ≤ C4) {y : ℂ} (hy : ‖y‖ = ρ) : ‖v y‖ ≤ 1 + (C4 + K * ρ) / a := by
  have hρ0 : 0 < ρ := by linarith
  obtain ⟨x, hx, hmax⟩ := Complex.exists_mem_frontier_isMaxOn_norm (f := v) (isBounded_ball (x := (0 : ℂ)) (r := ρ))
    ⟨0, mem_ball_self hρ0⟩ hv.diffContOnCl
  rw [frontier_ball _ hρ0.ne', mem_sphere_zero_iff_norm] at hx
  rw [closure_ball _ hρ0.ne'] at hmax
  have hVm : ∀ z : ℂ, ‖z‖ ≤ ρ → ‖v z‖ ≤ ‖v x‖ := fun z hz => hmax (mem_closedBall_zero_iff.2 hz)
  refine (hVm y hy.le).trans ?_
  generalize hVe : ‖v x‖ = V at hVm
  have hq : 0 ≤ (C4 + K * ρ) / a := by positivity
  rcases le_total V 1 with hV1 | hV1
  · linarith
  obtain ⟨e, he, hxe⟩ : ∃ e : ℂ, ‖e‖ = 1 ∧ (ρ : ℂ) * e = x := by
    have : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hρ0.ne'
    refine ⟨x / ρ, ?_, by field_simp⟩
    rw [norm_div, hx, Complex.norm_real, Real.norm_of_nonneg hρ0.le, div_self hρ0.ne']
  have hte : ∀ t : ℝ, 0 ≤ t → ‖(t : ℂ) * e‖ = t := fun t ht => by
    rw [norm_mul, he, mul_one, Complex.norm_real, Real.norm_of_nonneg ht]
  have c1 := h4 (ρ₁ * e) (by rw [mem_sphere_zero_iff_norm, hte _ (by positivity)])
  have hmv := ray (F := fun x => v x ^ 2 * Q x) (F' := fun x => v x * s x) (M := V * (K * ρ ^ m)) he hρ (fun t ht => by
      have a0 : ρ₁ ≤ ‖(t : ℂ) * e‖ := by rw [hte t (by linarith [ht.1])]; exact ht.1
      exact hasDerivAt_sq (hv _) (hQ _ a0) (hSS _ a0)) (fun t ht => by
    have ht0 : 0 ≤ t := by linarith [ht.1]
    have b1 := hVm (t * e) (by rw [hte t ht0]; exact ht.2)
    have b2 := hs (t * e) (by rw [hte t ht0]; exact ht.1)
    rw [hte t ht0] at b2
    have b3 : K * t ^ m ≤ K * ρ ^ m := by gcongr; exact ht.2
    rw [norm_mul]
    exact mul_le_mul b1 (b2.trans b3) (norm_nonneg _) (by positivity))
  simp only [hxe] at hmv
  have c3 := hlow x (by rw [hx]; exact hρ)
  rw [hx] at c3
  have hρm : 1 ≤ ρ ^ m := one_le_pow₀ (by linarith)
  have c4 : V ^ 2 * (a * ρ ^ m) ≤ C4 * V * ρ ^ m + V * (K * ρ ^ m) * ρ := by
    have c5 : V ^ 2 * (a * ρ ^ m) ≤ ‖v x ^ 2 * Q x‖ := by rw [norm_mul, norm_pow, hVe]; gcongr
    have d1 : C4 ≤ C4 * V * ρ ^ m := by
      have : 1 ≤ V * ρ ^ m := one_le_mul_of_one_le_of_one_le hV1 hρm
      nlinarith
    have d2 : V * (K * ρ ^ m) * (ρ - ρ₁) ≤ V * (K * ρ ^ m) * ρ := by gcongr; linarith
    linarith
  have c5 : V * a ≤ C4 + K * ρ := by
    have hp : 0 < V * ρ ^ m := by positivity
    refine le_of_mul_le_mul_left ?_ hp
    calc _ = V ^ 2 * (a * ρ ^ m) := by ring
      _ ≤ _ := c4
      _ = _ := by ring
  have c6 : V ≤ (C4 + K * ρ) / a := by rw [le_div_iff₀ ha]; exact c5
  linarith

/-- the growth of `v` in the case `m ≥ 0` -/
lemma v_growth {v Q s : ℂ → ℂ} (hv : Differentiable ℂ v) {R K : ℝ} {m : ℕ} {c : ℂ} (hc : c ≠ 0)
    (hQ : DifferentiableOn ℂ Q {x | R < ‖x‖}) (hSS : ∀ x : ℂ, R < ‖x‖ → s x = SS v Q x)
    (hlim : Tendsto (fun x => Q x / x ^ m) (cobounded ℂ) (𝓝 c)) (hK : 0 ≤ K)
    (hs : ∀ᶠ x in cobounded ℂ, ‖s x‖ ≤ K * ‖x‖ ^ m) : ∃ C, ∀ x, ‖v x‖ ≤ C * (1 + ‖x‖) := by
  have hc0 := norm_pos_iff.2 hc
  have h1 : ∀ᶠ x in cobounded ℂ, ‖c‖ / 2 * ‖x‖ ^ m ≤ ‖Q x‖ := by
    filter_upwards [hlim.norm.eventually (lt_mem_nhds (show ‖c‖ / 2 < ‖c‖ by linarith)), eventually_ne_cobounded (0 : ℂ)] with x a1 a2
    have := norm_pos_iff.2 a2
    rw [norm_div, norm_pow, lt_div_iff₀ (by positivity)] at a1
    exact a1.le
  obtain ⟨ρ', -, hρ'⟩ := (hasBasis_cobounded_norm (E := ℂ)).eventually_iff.1 (h1.and hs)
  obtain ⟨ρ₁, hρ1, g1, g2⟩ : ∃ ρ₁ : ℝ, 1 ≤ ρ₁ ∧ ρ' ≤ ρ₁ ∧ R < ρ₁ :=
    ⟨max (max ρ' (R + 1)) 1, le_max_right _ _, (le_max_left _ _).trans (le_max_left _ _),
      (lt_add_one R).trans_le ((le_max_right _ _).trans (le_max_left _ _))⟩
  have ho : IsOpen {x : ℂ | R < ‖x‖} := isOpen_lt continuous_const continuous_norm
  have hQc : ContinuousOn Q (sphere 0 ρ₁) := fun x hx => by
    have hx : ‖x‖ = ρ₁ := mem_sphere_zero_iff_norm.1 hx
    exact (hQ.differentiableAt (ho.mem_nhds (show R < ‖x‖ by rw [hx]; exact g2))).continuousAt.continuousWithinAt
  have hvc : ContinuousOn (fun x => v x ^ 2 * Q x) (sphere 0 ρ₁) := (hv.continuous.pow 2).continuousOn.mul hQc
  obtain ⟨C4, hC4⟩ := (isCompact_sphere (0 : ℂ) ρ₁).exists_bound_of_continuousOn hvc
  obtain ⟨V₀, hV₀⟩ := (isCompact_closedBall (0 : ℂ) ρ₁).exists_bound_of_continuousOn hv.continuous.continuousOn
  have hV00 : 0 ≤ V₀ := (norm_nonneg _).trans (hV₀ 0 (mem_closedBall_self (by positivity)))
  have hC5 : 0 ≤ max C4 0 := le_max_right _ _
  refine ⟨V₀ + 1 + (max C4 0 + K) / (‖c‖ / 2), fun y => ?_⟩
  have hA : 0 ≤ (max C4 0 + K) / (‖c‖ / 2) := by positivity
  have h0 := norm_nonneg y
  rcases le_total ‖y‖ ρ₁ with hy | hy
  · have a1 := hV₀ y (mem_closedBall_zero_iff.2 hy)
    have : 0 ≤ (V₀ + 1 + (max C4 0 + K) / (‖c‖ / 2)) * ‖y‖ := by positivity
    linarith
  · have b1 : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → DifferentiableAt ℂ Q x := fun x hx => hQ.differentiableAt (ho.mem_nhds (g2.trans_le hx))
    have b2 : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → s x = SS v Q x := fun x hx => hSS x (g2.trans_le hx)
    have b3 : ∀ x : ℂ, ρ₁ ≤ ‖x‖ → ‖c‖ / 2 * ‖x‖ ^ m ≤ ‖Q x‖ ∧ ‖s x‖ ≤ K * ‖x‖ ^ m := fun x hx => hρ' (g1.trans hx)
    have b4 : ∀ x ∈ sphere (0 : ℂ) ρ₁, ‖v x ^ 2 * Q x‖ ≤ max C4 0 := fun x hx => (hC4 x hx).trans (le_max_left _ _)
    have a1 : ‖v y‖ ≤ 1 + (max C4 0 + K * ‖y‖) / (‖c‖ / 2) :=
      v_growth_aux (s := s) hv (half_pos hc0) hK hC5 hρ1 hy b1 b2 (fun x hx => (b3 x hx).1) (fun x hx => (b3 x hx).2) b4 rfl
    have a2 : (max C4 0 + K * ‖y‖) / (‖c‖ / 2) ≤ (max C4 0 + K) / (‖c‖ / 2) * (1 + ‖y‖) := by
      rw [div_mul_eq_mul_div]; gcongr; nlinarith
    have a3 : 0 ≤ V₀ * (1 + ‖y‖) := by positivity
    linarith

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {v Q : ℂ → ℂ}

lemma Disp.not_affine (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {C : ℝ} (h : ∀ x, ‖v x‖ ≤ C * (1 + ‖x‖)) : False := by
  obtain ⟨a, b, hab⟩ := affine_of_growth D.dv h
  have h0 := D.zero 0 H.partC.zero
  have h1 := D.zero 1 H.partC.one
  have h2 := D.one 0 H.partC.zero
  rw [hab] at h0 h1
  have ha : a = 0 := by simpa using h0
  have hb : b = 0 := by simpa [ha] using h1
  have : v = fun _ => 0 := funext fun x => by rw [hab, ha, hb]; ring
  rw [this, deriv_const] at h2
  exact zero_ne_one h2

/-- if `S_0 = 0`, then **(A.23)** -/
lemma Disp.sq_eq_one (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) (h : ∀ x ∉ S, SS v Q x = 0) : ∀ x ∉ S, v x ^ 2 * Q x = 1 := by
  obtain ⟨k, a1, a2, a3, -⟩ := D.pole
  intro x hx
  rw [sq_const H.partC.countable H.partC.closed D.nrm.diff a1 a2 H.zero_nhds D.dv (D.zero 0 H.partC.zero) h x hx, a3,
    D.one 0 H.partC.zero]; norm_num

/-- **`S` is infinite.** -/
theorem Disp.infinite (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) : S.Infinite := by
  intro hfin
  obtain ⟨s, hs, hsS⟩ := D.exists_S0 H
  obtain ⟨θ, hθ, harea⟩ := D.area H
  -- `S` in a disk
  obtain ⟨R₀, hR₀⟩ := hfin.isBounded.exists_norm_le
  have hR₀0 : 0 ≤ R₀ := (norm_nonneg _).trans (hR₀ 0 H.partC.zero)
  set R := R₀ + 1
  have hRS : ∀ x : ℂ, R < ‖x‖ → x ∉ S := fun x hx h => by have := hR₀ x h; simp only [R] at hx; linarith
  have hQd : DifferentiableOn ℂ Q {x | R < ‖x‖} := D.nrm.diff.mono fun x hx => hRS x hx
  obtain ⟨K, hK, hg⟩ := D.nrm.growth
  have hne : ¬ ∀ᶠ x in cobounded ℂ, Q x = 0 := by
    intro h
    obtain ⟨ρ, -, hρ⟩ := (hasBasis_cobounded_norm (E := ℂ)).eventually_iff.1 h
    have hT := D.nrm.countable H
    obtain ⟨y, hy, hyT⟩ := exists_not_mem hT ((|ρ| + R + 1 + 1 : ℝ) : ℂ) one_pos
    have h1 : |ρ| + R + 1 < ‖y‖ := by
      rw [mem_ball, dist_eq_norm, norm_sub_rev] at hy
      have := norm_sub_norm_le ((|ρ| + R + 1 + 1 : ℝ) : ℂ) y
      rw [Complex.norm_real, Real.norm_of_nonneg (by positivity)] at this; linarith
    have h2 := le_abs_self ρ
    have h3 := abs_nonneg ρ
    have hR0 : 0 < R := by simp only [R]; linarith
    exact hyT (Or.inr ⟨hRS y (by linarith), hρ (show ρ ≤ ‖y‖ by linarith)⟩)
  obtain ⟨m, e, he, hlim⟩ := end_order (by simp only [R]; linarith : 0 ≤ R) hQd (K := K) (fun x hx => by
    have := hg x (hRS x hx) 1 one_pos le_rfl fun a ha => by
      have := hR₀ a ha; have := norm_sub_norm_le x a; simp only [R] at hx; linarith
    simpa using this) hne
  obtain ⟨K', ρ₀, hK', hρ₀, hbd⟩ := end_bound hs he hlim hθ (C := S.ncard * (2 * π)) fun r hr => by
    obtain ⟨h1, h2⟩ := harea s hs hsS r hr
    refine ⟨h1, h2.trans ?_⟩
    gcongr
    exact ncard_le_ncard inter_subset_left hfin
  rcases lt_or_ge m 0 with hm | hm
  · -- `S_0 = 0`
    have hs0 : ∀ x, s x = 0 := by
      have hlim0 : Tendsto s (cobounded ℂ) (𝓝 0) := by
        have h1 : Tendsto (fun x : ℂ => K' * (1 / ‖x‖ ^ 2)) (cobounded ℂ) (𝓝 0) := by
          have h2 : Tendsto (fun x : ℂ => ‖x‖ ^ 2) (cobounded ℂ) atTop := (tendsto_pow_atTop two_ne_zero).comp tendsto_norm_cobounded_atTop
          simpa using (h2.inv_tendsto_atTop).const_mul K'
        refine squeeze_zero_norm' ?_ h1
        filter_upwards [(hasBasis_cobounded_norm (E := ℂ)).eventually_iff.2 ⟨ρ₀, trivial, fun x hx => hx⟩] with x hx
        have := hbd x hx
        rwa [ite_eq_left hm, add_zero] at this
      have hc : Tendsto s (cocompact ℂ) (𝓝 0) := by rwa [← Metric.cobounded_eq_cocompact]
      exact fun x => hs.apply_eq_of_tendsto_cocompact x hc
    have h1 := D.sq_eq_one H fun x hx => by rw [← hsS x hx, hs0]
    obtain ⟨x₀, hx₀, hfix, hSeq⟩ := H.partC.finite hfin
    have hη : η 1 ≠ 1 := fun h => by
      have := hfix 1 H.partC.one
      rw [h, one_mul] at this
      exact one_ne_zero (by linear_combination this : (1 : ℂ) = 0)
    have h2 : v x₀ = 0 := by
      have := D.equivariant H H.partC.one x₀
      rw [hfix 1 H.partC.one] at this
      have h3 : (1 - η 1) * v x₀ = 0 := by linear_combination this
      exact (mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 (Ne.symm hη))
    have h3 : x₀ ∉ S := fun h => by
      rw [hSeq] at h
      obtain ⟨ω, hω, h⟩ := h
      have h4 : ω * x₀ = 0 := by linear_combination h
      have h5 : ω = 0 := (mul_eq_zero.1 h4).resolve_right hx₀
      rw [h5, zero_pow] at hω
      · exact zero_ne_one hω
      · exact ((ncard_pos hfin).2 ⟨0, H.partC.zero⟩).ne'
    have := h1 x₀ h3
    rw [h2] at this; norm_num at this
  · obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le hm
    obtain ⟨C, hC⟩ := v_growth D.dv he hQd (fun x hx => hsS x (hRS x hx)) (by simpa using hlim) (K := 2 * K') (by positivity) (by
      filter_upwards [(hasBasis_cobounded_norm (E := ℂ)).eventually_iff.2 ⟨max ρ₀ 1, trivial, fun x hx => hx⟩] with x hx
      have hx : max ρ₀ 1 ≤ ‖x‖ := hx
      have h1 := hbd x ((le_max_left _ _).trans hx)
      have h2 : 1 ≤ ‖x‖ := (le_max_right _ _).trans hx
      rw [ite_eq_right (not_lt.2 hm)] at h1
      simp only [zpow_natCast] at h1
      refine h1.trans ?_
      have h3 : 1 ≤ ‖x‖ ^ k := one_le_pow₀ h2
      have h4 : 1 / ‖x‖ ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; exact one_le_pow₀ h2
      nlinarith)
    exact D.not_affine H hC

end finite2

end MLC.Ident
