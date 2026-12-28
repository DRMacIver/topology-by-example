/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Global

@[expose] public section

/-! # PropositionA3, Global Limits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section glob2
variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {M : ℕ → ℝ} {q : ℂ → ℂ}

/-- the defect of the pullback under the return -/
noncomputable def dfc {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : ℝ :=
  ‖PP B j (GG B j x) * deriv (GG B j) x ^ 2 - PP B j x‖ + ‖PP B j x‖ - ‖PP B j (GG B j x) * deriv (GG B j) x ^ 2‖

/-- The defects divided by the gauge converge to the density `E`. -/
lemma defect_tendsto (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {τ : ℕ → ℂ} (hτ : Tendsto τ 𝒰 (𝓝 0)) (hτ0 : ∀ n, τ n ≠ 0)
    {v : ℂ → ℂ} (hv : Differentiable ℂ v)
    (hu : TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / τ n) v 𝒰 univ) {θ : ℂ}
    (hθ : Tendsto (fun n => τ n / ‖τ n‖) 𝒰 (𝓝 θ)) {a : ℂ} (ha : a ∉ S) (hqa : q a ≠ 0) :
    Tendsto (fun z : ℕ × ℂ => dfc (B z.1) (j z.1) z.2 / (‖τ z.1‖ * M z.1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (Ed θ (SS v q a) (q a))) := by
  have ho : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  have hMp : ∀ n, 0 < M n := fun n => one_pos.trans_le (L.one_le n)
  have c1 := lim_diff H L hτ (Eventually.of_forall hτ0) hv hu ha
  have c2 := tlu_tendsto ho L.conv L.diff.continuousOn ha
  have c3 : Tendsto (fun z : ℕ × ℂ => (‖τ z.1‖ : ℝ)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
    have := hτ.norm.comp (tendsto_fst (g := 𝓝 a)); rw [norm_zero] at this; exact this
  have c4 : Tendsto (fun z : ℕ × ℂ => τ z.1 / ‖τ z.1‖) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 θ) := hθ.comp tendsto_fst
  have c3' : Tendsto (fun z : ℕ × ℂ => ((‖τ z.1‖ : ℝ) : ℂ)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
    have := (Complex.continuous_ofReal.tendsto 0).comp c3; rw [Complex.ofReal_zero] at this; exact this
  -- `(|q + τ s| - |q|) / |τ| = (2 Re (θ s conj q) + |τ| |s|²) / (|q + τ s| + |q|)`
  set s : ℕ × ℂ → ℂ := fun z => (PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) * deriv (GG (B z.1) (j z.1)) z.2 ^ 2 -
      PP (B z.1) (j z.1) z.2) / (τ z.1 * M z.1)
  set P : ℕ × ℂ → ℂ := fun z => PP (B z.1) (j z.1) z.2 / M z.1
  set t : ℕ × ℂ → ℂ := fun z => τ z.1 / ‖τ z.1‖
  have c5 : Tendsto (fun z => ‖s z‖ - (2 * (t z * s z * conj (P z)).re + ‖τ z.1‖ * ‖s z‖ ^ 2) /
      (‖P z + (‖τ z.1‖ : ℝ) * (t z * s z)‖ + ‖P z‖)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a)
      (𝓝 (‖SS v q a‖ - (2 * (θ * SS v q a * conj (q a)).re + 0 * ‖SS v q a‖ ^ 2) / (‖q a + 0 * (θ * SS v q a)‖ + ‖q a‖))) := by
    refine c1.norm.sub (Tendsto.div ?_ ?_ ?_)
    · refine Tendsto.add ?_ (c3.mul (c1.norm.pow 2))
      exact ((Complex.continuous_re.tendsto _).comp ((c4.mul c1).mul ((Complex.continuous_conj.tendsto _).comp c2))).const_mul 2
    · exact (c2.add (c3'.mul (c4.mul c1))).norm.add c2.norm
    · have := norm_pos_iff.2 hqa
      rw [zero_mul, add_zero]; positivity
  have e : Ed θ (SS v q a) (q a) = ‖SS v q a‖ - (2 * (θ * SS v q a * conj (q a)).re + 0 * ‖SS v q a‖ ^ 2) /
      (‖q a + 0 * (θ * SS v q a)‖ + ‖q a‖) := by
    have := norm_pos_iff.2 hqa
    rw [Ed, zero_mul, zero_mul, add_zero, add_zero]
    congr 1; field_simp; ring
  rw [e]
  refine c5.congr' ?_
  filter_upwards [c2.eventually_ne hqa] with z hz
  have hz : P z ≠ 0 := hz
  have hT : 0 < ‖τ z.1‖ := norm_pos_iff.2 (hτ0 _)
  have hT' : ((‖τ z.1‖ : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hT.ne'
  have hM' : (M z.1 : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (hMp _).ne'
  have hτz := hτ0 z.1
  set A := PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) * deriv (GG (B z.1) (j z.1)) z.2 ^ 2 with hA
  have e1 : PP (B z.1) (j z.1) z.2 = M z.1 * P z := by simp only [P]; field_simp
  have e2 : A - PP (B z.1) (j z.1) z.2 = M z.1 * (τ z.1 * s z) := by simp only [s]; field_simp; rw [hA]
  have e3 : τ z.1 * s z = ((‖τ z.1‖ : ℝ) : ℂ) * (t z * s z) := by simp only [t]; field_simp
  have e4 : A = M z.1 * (P z + ((‖τ z.1‖ : ℝ) : ℂ) * (t z * s z)) := by rw [mul_add, ← e3, ← e2, ← e1]; ring
  have nM : ‖(M z.1 : ℂ)‖ = M z.1 := by rw [Complex.norm_real, Real.norm_of_nonneg (hMp _).le]
  have ht1 : ‖t z‖ = 1 := by simp only [t]; rw [norm_div, Complex.norm_real, norm_norm, div_self hT.ne']
  have e5 : dfc (B z.1) (j z.1) z.2 / (‖τ z.1‖ * M z.1) = ‖s z‖ - (‖P z + ((‖τ z.1‖ : ℝ) : ℂ) * (t z * s z)‖ - ‖P z‖) / ‖τ z.1‖ := by
    rw [dfc, ← hA, e2, e4, e1, norm_mul, norm_mul, norm_mul, norm_mul, nM]
    have := hMp z.1
    field_simp; ring
  rw [e5]
  congr 1
  have hden : 0 < ‖P z + ((‖τ z.1‖ : ℝ) : ℂ) * (t z * s z)‖ + ‖P z‖ := by have := norm_pos_iff.2 hz; positivity
  rw [div_eq_div_iff hden.ne' hT.ne']
  have e6 : ‖P z + ((‖τ z.1‖ : ℝ) : ℂ) * (t z * s z)‖ ^ 2 = ‖P z‖ ^ 2 + 2 * ‖τ z.1‖ * (t z * s z * conj (P z)).re + ‖τ z.1‖ ^ 2 * ‖s z‖ ^ 2 := by
    have : ‖s z‖ = ‖t z * s z‖ := by rw [norm_mul, ht1, one_mul]
    rw [this]; exact sq_norm_add _ _ _
  linear_combination -e6

/-- the masses of the defects -/
lemma Stat.mass_dfc (H : Stat 𝒰 B j S η C₀) {V : Set ℂ} {r d : ℝ} (hV : IsOpen V) (hr : 0 ≤ r) (hd : 0 < d) (hVr : V ⊆ closedBall 0 r)
    (hVS : ∀ x ∈ V, ∀ s ∈ S, d ≤ ‖x - s‖) : ∀ᶠ n in 𝒰, ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G V ∧
      ∫ x in V, G x ≤ cnt S r * (2 * π * ‖(B n).mult - 1‖) ∧ ∀ x ∈ V, dfc (B n) (j n) x ≤ G x := by
  filter_upwards [H.mass hV hr hd hVr hVS] with n ⟨G, g1, g2, g3⟩
  refine ⟨G, g1, g2, fun x hx => ?_⟩
  have := (g3 x hx).2 0 (p n) (Nat.zero_le _) le_rfl
  rwa [AA_zero, AA_p (H.m0 n) (H.ell_ne n)] at this

lemma dfc_nonneg {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : 0 ≤ dfc B j x := by
  rw [dfc]
  have := norm_sub_norm_le (PP B j (GG B j x) * deriv (GG B j) x ^ 2) (PP B j x)
  linarith

/-- a small ball around a point off `S` -/
lemma Stat.nice_ball (H : Stat 𝒰 B j S η C₀) {a : ℂ} (ha : a ∉ S) : ∃ d > 0, ∀ x ∈ ball a d, ∀ s ∈ S, d ≤ ‖x - s‖ := by
  obtain ⟨r, hr, hrS⟩ := Metric.isOpen_iff.1 H.partC.closed.isOpen_compl a ha
  refine ⟨r / 2, by positivity, fun x hx s hs => ?_⟩
  by_contra hlt; push Not at hlt
  refine hrS (show s ∈ ball a r from ?_) hs
  rw [mem_ball, dist_eq_norm] at hx ⊢
  have := norm_sub_le_norm_sub_add_norm_sub s x a; rw [norm_sub_rev s x] at this; linarith

/-- If the masses are negligible against the gauge, then `2 v' q + v q'` is a constant multiple of `q`. -/
lemma const_of_negligible (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {τ : ℕ → ℂ} (hτ : Tendsto τ 𝒰 (𝓝 0)) (hτ0 : ∀ n, τ n ≠ 0)
    {v : ℂ → ℂ} (hv : Differentiable ℂ v)
    (hu : TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / τ n) v 𝒰 univ)
    (hsm : Tendsto (fun n => ‖(B n).mult - 1‖ / (‖τ n‖ * M n)) 𝒰 (𝓝 0)) :
    ∃ κ : ℂ, ∀ x ∉ S, SS v q x = κ * q x := by
  have ho : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  -- the phase
  obtain ⟨θ, hθ1, hθ⟩ : ∃ θ : ℂ, ‖θ‖ = 1 ∧ Tendsto (fun n => τ n / ‖τ n‖) 𝒰 (𝓝 θ) := by
    obtain ⟨θ, h1, h2⟩ := (isCompact_sphere (0 : ℂ) 1).ultrafilter_le_nhds (𝒰.map fun n => τ n / ‖τ n‖) (by
      rw [Filter.le_principal_iff]
      refine Eventually.of_forall (f := (𝒰 : Filter ℕ)) fun n => ?_
      rw [mem_sphere_zero_iff_norm, norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 (hτ0 n))])
    exact ⟨θ, by simpa using h1, h2⟩
  have hE : ∀ a ∉ S, q a ≠ 0 → Ed θ (SS v q a) (q a) ≤ 0 := by
    intro a ha hqa
    obtain ⟨d, hd, hdS⟩ := H.nice_ball ha
    have hVr : ball a d ⊆ closedBall 0 (‖a‖ + d) := fun x hx => by
      rw [mem_ball, dist_eq_norm] at hx; rw [mem_closedBall_zero_iff]
      have := norm_sub_norm_le x a; linarith
    have hm := H.mass_dfc isOpen_ball (by positivity) hd hVr hdS
    choose! G hG using fun n (h : ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G (ball a d) ∧
      ∫ x in ball a d, G x ≤ cnt S (‖a‖ + d) * (2 * π * ‖(B n).mult - 1‖) ∧ ∀ x ∈ ball a d, dfc (B n) (j n) x ≤ G x) => h
    refine zero_of_integral isOpen_ball (l := (𝒰 : Filter ℕ)) (F := fun n x => dfc (B n) (j n) x / (‖τ n‖ * M n)) (G := fun n x => G n x / (‖τ n‖ * M n))
      (t := fun n => cnt S (‖a‖ + d) * (2 * π) * (‖(B n).mult - 1‖ / (‖τ n‖ * M n))) (mem_ball_self hd)
      (defect_tendsto H L hτ hτ0 hv hu hθ ha hqa) ?_ ?_ (by simpa using hsm.const_mul (cnt S (‖a‖ + d) * (2 * π)))
    · refine Eventually.of_forall fun n x _ => div_nonneg (dfc_nonneg _ _ _) ?_
      have := L.one_le n; positivity
    · filter_upwards [hm] with n hn
      obtain ⟨g1, g2, g3⟩ := hG n hn
      have hpos : 0 < ‖τ n‖ * M n := mul_pos (norm_pos_iff.2 (hτ0 n)) (one_pos.trans_le (L.one_le n))
      refine ⟨g1.div_const _, ?_, fun x hx => by gcongr; exact g3 x hx⟩
      rw [MeasureTheory.integral_div, ← mul_div_assoc, mul_assoc]
      gcongr
  -- a point
  obtain ⟨a, -, haT⟩ := exists_not_mem (L.countable H) 0 one_pos
  have ha : a ∉ S := fun h => haT (Or.inl h)
  have hqa : q a ≠ 0 := fun h => haT (Or.inr ⟨ha, h⟩)
  have hqan : AnalyticOnNhd ℂ q Sᶜ := L.diff.analyticOnNhd ho
  have hvan : AnalyticOnNhd ℂ v univ := hv.differentiableOn.analyticOnNhd isOpen_univ
  have hSan : AnalyticOnNhd ℂ (SS v q) Sᶜ := fun x hx =>
    ((analyticAt_const.mul (hvan x (mem_univ _)).deriv).mul (hqan x hx)).add ((hvan x (mem_univ _)).mul (hqan x hx).deriv)
  have hθ0 : θ ≠ 0 := fun h => by rw [h, norm_zero] at hθ1; exact zero_ne_one hθ1
  have hreal : ∀ᶠ x in 𝓝 a, (θ * (SS v q x / q x)).im = 0 := by
    filter_upwards [ho.mem_nhds ha, (hqan a ha).continuousAt.eventually_ne hqa] with x h1 h2
    exact real_of_Ed hθ1 h2 (hE x h1 h2)
  have hloc := Quad.eventually_const_of_real (analyticAt_const.mul ((hSan a ha).div (hqan a ha) hqa)) hreal
  refine ⟨SS v q a / q a, fun x hx => ?_⟩
  have := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq hSan (g := fun x => SS v q a / q a * q x)
    (fun x hx => analyticAt_const.mul (hqan x hx)) (compl_preconnected H.partC.countable) ha (by
      filter_upwards [hloc, (hqan a ha).continuousAt.eventually_ne hqa] with x h1 h2
      have h3 := mul_left_cancel₀ hθ0 h1
      have h3 : SS v q x / q x = SS v q a / q a := h3
      rw [← h3]; field_simp)
  exact this hx

end glob2

/-- If `2 v' q + v q' = 0`, then `v² q` is constant; the constant is read off at `0`. -/
lemma sq_const {S : Set ℂ} (hS : S.Countable) (hSc : IsClosed S) {q h v : ℂ → ℂ} (hq : DifferentiableOn ℂ q Sᶜ)
    (hh : AnalyticAt ℂ h 0) (hqh : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x) (h0 : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x ∉ S)
    (hv : Differentiable ℂ v) (hv0 : v 0 = 0) (hSS : ∀ x ∉ S, SS v q x = 0) : ∀ x ∉ S, v x ^ 2 * q x = deriv v 0 ^ 2 * h 0 := by
  have ho : IsOpen Sᶜ := hSc.isOpen_compl
  have hd : ∀ x ∈ Sᶜ, HasDerivAt (fun x => v x ^ 2 * q x) 0 x := fun x hx => by
    have h1 := (hq.differentiableAt (ho.mem_nhds hx)).hasDerivAt
    have h2 := ((hv x).hasDerivAt.fun_pow 2).fun_mul h1
    convert h2 using 1
    have := hSS x hx; rw [SS] at this
    push_cast; linear_combination -v x * this
  intro x hx
  have hconst : ∀ y ∈ Sᶜ, v y ^ 2 * q y = v x ^ 2 * q x := fun y hy =>
    ho.is_const_of_deriv_eq_zero (compl_preconnected hS) (fun z hz => (hd z hz).differentiableAt.differentiableWithinAt)
      (fun z hz => (hd z hz).deriv) hy hx
  have hslope : Tendsto (fun x => v x / x) (𝓝[≠] 0) (𝓝 (deriv v 0)) := by
    refine (hv 0).hasDerivAt.tendsto_slope.congr fun x => ?_
    rw [slope_def_field, hv0, sub_zero, sub_zero]
  have h1 : Tendsto (fun y => (v y / y) ^ 2 * h y) (𝓝[≠] 0) (𝓝 (deriv v 0 ^ 2 * h 0)) :=
    (hslope.pow 2).mul (hh.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
  refine tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) h1
  filter_upwards [hqh, h0, self_mem_nhdsWithin] with y a1 a2 a3
  have a3 : y ≠ 0 := a3
  rw [← hconst y a2, a1]; field_simp

/-- the algebra at the end of the proof that the numbers `N` are bounded -/
lemma no_affine {v : ℂ → ℂ} (hv : Differentiable ℂ v) (h0 : v 0 = 0) (h1 : v 1 = 0) (h0' : deriv v 0 = 1) (h1' : deriv v 1 = 1)
    {t₀ t₁ κ : ℂ} (ht : t₀ ≠ 0 ∨ t₁ ≠ 0) (h : ∀ x, 2 * deriv v x * (t₀ + t₁ * x) + v x * t₁ = κ * (t₀ + t₁ * x)) : False := by
  have a0 := h 0
  have a1 := h 1
  rw [h0, h0'] at a0; rw [h1, h1'] at a1
  have hκ : κ = 2 := by
    by_contra hκ
    have hκ' : 2 - κ ≠ 0 := sub_ne_zero.2 (Ne.symm hκ)
    have b0 : t₀ = 0 := (mul_eq_zero.1 (show (2 - κ) * t₀ = 0 by linear_combination a0)).resolve_left hκ'
    have b1 : t₀ + t₁ = 0 := (mul_eq_zero.1 (show (2 - κ) * (t₀ + t₁) = 0 by linear_combination a1)).resolve_left hκ'
    rcases ht with ht | ht
    · exact ht b0
    · exact ht (by rw [b0, zero_add] at b1; exact b1)
  subst hκ
  rcases eq_or_ne t₁ 0 with rfl | ht1
  · have ht0 : t₀ ≠ 0 := ht.resolve_right (fun h => h rfl)
    have hd : ∀ x, HasDerivAt (fun x => v x - x) 0 x := fun x => by
      convert (hv x).hasDerivAt.fun_sub (hasDerivAt_id' x) using 1
      have := h x
      have h3 : 2 * t₀ * (deriv v x - 1) = 0 := by linear_combination this
      exact ((mul_eq_zero.1 h3).resolve_left (mul_ne_zero two_ne_zero ht0)).symm
    have := is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) 1 0
    simp [h0, h1] at this
  · set x₀ := -t₀ / t₁
    have hy : ∀ x, t₀ + t₁ * x = t₁ * (x - x₀) := fun x => by simp only [x₀]; field_simp; ring
    set g : ℂ → ℂ := fun x => v x - 2 / 3 * (x - x₀)
    have hg : ∀ x, HasDerivAt g (deriv v x - 2 / 3) x := fun x => by
      have := (hv x).hasDerivAt.fun_sub (((hasDerivAt_id' x).sub_const x₀).const_mul (2 / 3 : ℂ))
      rwa [mul_one] at this
    have hd : ∀ x, HasDerivAt (fun x => (x - x₀) * g x ^ 2) 0 x := fun x => by
      convert ((hasDerivAt_id' x).sub_const x₀).fun_mul ((hg x).fun_pow 2) using 1
      have h2 := h x
      rw [hy] at h2
      have h3 : t₁ * (2 * (deriv v x - 2 / 3) * (x - x₀) + g x) = 0 := by simp only [g]; linear_combination h2
      have h4 := (mul_eq_zero.1 h3).resolve_left ht1
      push_cast; linear_combination -g x * h4
    have hc := fun x => is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) x x₀
    have hg0 : ∀ x, x ≠ x₀ → g x = 0 := fun x hx => by
      have := hc x
      simp only [sub_self, zero_mul] at this
      exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hx))
    have hgc : g = fun _ => 0 := by
      have hc : Continuous g := by have := hv.continuous; fun_prop
      exact hc.ext_on (dense_compl_singleton x₀) continuous_const fun x hx => hg0 x hx
    have := (hg 0).deriv
    rw [hgc, deriv_const, h0'] at this
    norm_num at this

end MLC.Ident
