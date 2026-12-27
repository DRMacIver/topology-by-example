/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.GlobalLimits

@[expose] public section

/-! # PropositionA3, Second Displacement

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section disp2
variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {M : ℕ → ℝ} {q : ℂ → ℂ}

lemma uu_mark {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) {j : ℕ} (h : B.mult ≠ 0) (hj : ell B j ≠ 0) {x : ℂ} (hx : x ∈ marks B j 0) :
    uu B j x = 0 ∧ deriv (uu B j) x = B.mult - 1 := by
  obtain ⟨_, ⟨i, rfl⟩, rfl⟩ := hx
  have e : Psi B j 0 (PsiI B j 0 (B.b i)) = B.b i := Psi_PsiI _ h hj _ _
  constructor
  · rw [uu, GG, e, show (f c)^[p] (B.b i) = B.b i by rw [B.iterate_b, ZMod.natCast_self, add_zero], sub_self]
  · rw [deriv_uu]
    congr 1
    have h1 : HasDerivAt (GG B j) (ell B j * B.mult / ell B j) (PsiI B j 0 (B.b i)) := by
      have h2 := B.hasDerivAt_return i
      rw [← e] at h2
      have h3 : HasDerivAt (Psi B j 0) (ell B j) (PsiI B j 0 (B.b i)) := by
        unfold Psi; rw [lm_zero]; simpa using ((hasDerivAt_id' _).const_mul (ell B j)).const_add (pt B 0)
      have h4 := ((h2.comp _ h3).sub_const (pt B 0)).div_const (ell B j)
      rw [mul_comm] at h4
      have e2 : GG B j = fun x => ((f c)^[p] (Psi B j 0 x) - pt B 0) / ell B j := by
        funext x; rw [GG, PsiI, lm_zero]
      rw [e2]; exact h4
    rw [h1.deriv, mul_div_cancel_left₀ _ hj]

lemma zero_mem_marks {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) : (0 : ℂ) ∈ marks B j 0 := by
  have := pt_mem_marks B j 0 0; rwa [PsiI_pt] at this

lemma Stat.delta (H : Stat 𝒰 B j S η C₀) : Tendsto (fun n => (B n).mult - 1) 𝒰 (𝓝 0) := by
  have := H.lim.sub_const 1; rwa [sub_self] at this

lemma Stat.zero_nhds (H : Stat 𝒰 B j S η C₀) : ∀ᶠ x in 𝓝[≠] (0 : ℂ), x ∉ S := by
  filter_upwards [mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0 : ℂ) one_pos), self_mem_nhdsWithin] with x hx hx' hxS
  have := H.partC.sep x hxS 0 H.partC.zero hx'
  rw [mem_ball, dist_eq_norm] at hx; linarith

/-- **The displacement (A.16).** -/
theorem exists_displacement (H : Stat 𝒰 B j S η C₀) : ∃ v : ℂ → ℂ, Differentiable ℂ v ∧
    TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / ((B n).mult - 1)) v 𝒰 univ := by
  obtain ⟨M, q, L⟩ := H.exists_nrm
  have hδ0 : ∀ n, 0 < ‖(B n).mult - 1‖ := fun n => norm_pos_iff.2 (sub_ne_zero.2 (H.m1 n))
  choose x hx hmax using fun n => (isCompact_closedBall (0 : ℂ) 1).exists_isMaxOn ⟨0, mem_closedBall_self zero_le_one⟩
    (differentiable_uu (B n) (j n)).continuous.norm.continuousOn
  set σ : ℕ → ℝ := fun n => max ‖(B n).mult - 1‖ ‖uu (B n) (j n) (x n)‖
  have hσ0 : ∀ n, 0 < σ n := fun n => lt_max_of_lt_left (hδ0 n)
  have hσ1 : ∀ n, ‖(B n).mult - 1‖ ≤ σ n := fun n => le_max_left _ _
  have hbd : ∀ n, ∀ y ∈ ball (0 : ℂ) 1, ‖uu (B n) (j n) y‖ ≤ σ n := fun n y hy =>
    (hmax n (ball_subset_closedBall hy)).trans (le_max_right _ _)
  rcases bdd_or_atTop 𝒰 (fun n => σ n / ‖(B n).mult - 1‖) with ⟨K, hK⟩ | hinf
  · refine exists_limit H L (fun n => le_rfl) (y := 0) ⟨1, one_pos, max K 0, le_max_right _ _, hK.mono fun n hn y hy => ?_⟩
    rw [div_le_iff₀ (hδ0 n)] at hn
    refine (hbd n y hy).trans (hn.trans ?_)
    gcongr; exact le_max_left _ _
  exfalso
  set τ : ℕ → ℂ := fun n => (σ n : ℂ)
  have hτn : ∀ n, ‖τ n‖ = σ n := fun n => by simp only [τ]; rw [Complex.norm_real, Real.norm_of_nonneg (hσ0 n).le]
  have hτ0 : ∀ n, τ n ≠ 0 := fun n => Complex.ofReal_ne_zero.2 (hσ0 n).ne'
  have hτ : Tendsto τ 𝒰 (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [H.small 1 (half_pos hε), (Metric.tendsto_nhds.1 H.delta (ε / 2) (half_pos hε))] with n h1 h2
    rw [dist_zero_right] at h2 ⊢
    rw [hτn]
    exact (max_le h2.le (h1 _ (mem_closedBall_zero_iff.1 (hx n))).1).trans_lt (by linarith)
  obtain ⟨v, hv, hu⟩ := exists_limit H L (τ := τ) (fun n => by rw [hτn]; exact hσ1 n) (y := 0)
    ⟨1, one_pos, 1, zero_le_one, Eventually.of_forall fun n y hy => by
      show _ ≤ 1 * ‖τ n‖
      rw [hτn, one_mul]; exact hbd n y hy⟩
  have hr0 : Tendsto (fun n => ‖(B n).mult - 1‖ / σ n) 𝒰 (𝓝 0) :=
    hinf.inv_tendsto_atTop.congr fun n => by simp only [Pi.inv_apply, inv_div]
  obtain ⟨κ, hκ⟩ := const_of_negligible H L hτ hτ0 hv hu (by
    refine squeeze_zero (fun n => by have := L.one_le n; positivity) (fun n => ?_) hr0
    rw [hτn]
    have := L.one_le n; have := hσ0 n
    gcongr; nlinarith)
  have hpt : ∀ y, Tendsto (fun n => uu (B n) (j n) y / τ n) 𝒰 (𝓝 (v y)) := fun y => hu.tendsto_at (mem_univ y)
  have hv0 : v 0 = 0 := tendsto_nhds_unique (hpt 0) (tendsto_const_nhds.congr fun n => by
    rw [(uu_mark (B n) (H.m0 n) (H.ell_ne n) (zero_mem_marks _ _)).1, zero_div])
  have hv0' : deriv v 0 = 0 := by
    have h1 := (hu.deriv (Eventually.of_forall fun n => ((differentiable_uu _ _).div_const _).differentiableOn) isOpen_univ).tendsto_at
      (mem_univ 0)
    refine tendsto_nhds_unique h1 (squeeze_zero_norm (fun n => le_of_eq ?_) hr0)
    simp only [Function.comp_apply]
    rw [deriv_div_const, (uu_mark (B n) (H.m0 n) (H.ell_ne n) (zero_mem_marks _ _)).2, norm_div, hτn]
  obtain ⟨h, h1, h2, h3⟩ := L.germ
  obtain ⟨k, hk⟩ := order_lemma h1 h2 h3 (hv.analyticAt 0) hv0 (by
    filter_upwards [H.zero_nhds] with y hy using hκ y hy)
  rw [hv0', mul_zero] at hk
  have hz := sq_const H.partC.countable H.partC.closed L.diff h1 h2 H.zero_nhds hv hv0 (fun x hx => by rw [hκ x hx, hk, zero_mul])
  have hvz : v = fun _ => 0 := by
    have hd : Dense (S ∪ {x | x ∉ S ∧ q x = 0})ᶜ := (L.countable H).dense_compl ℝ
    refine hv.continuous.ext_on hd continuous_const fun y hy => ?_
    have a1 : y ∉ S := fun h => hy (Or.inl h)
    have a2 : q y ≠ 0 := fun h => hy (Or.inr ⟨a1, h⟩)
    have := hz y a1
    rw [hv0', zero_pow two_ne_zero, zero_mul] at this
    exact pow_eq_zero_iff two_ne_zero |>.1 ((mul_eq_zero.1 this).resolve_right a2)
  -- the maximum is `1`
  obtain ⟨x₀, -, hx₀⟩ := (isCompact_closedBall (0 : ℂ) 1).ultrafilter_le_nhds (𝒰.map x) (by
    rw [Filter.le_principal_iff]; exact Eventually.of_forall (f := (𝒰 : Filter ℕ)) hx)
  have hx₀ : Tendsto x 𝒰 (𝓝 x₀) := hx₀
  have h4 := (tlu_tendsto isOpen_univ hu hv.continuous.continuousOn (mem_univ x₀)).comp (tendsto_id.prodMk hx₀)
  rw [hvz] at h4
  have h5 : ∀ᶠ n in 𝒰, ‖uu (B n) (j n) (x n) / τ n‖ = 1 := by
    filter_upwards [hinf.eventually_gt_atTop 1] with n hn
    rw [lt_div_iff₀ (hδ0 n), one_mul] at hn
    have : σ n = ‖uu (B n) (j n) (x n)‖ := by
      rcases max_choice ‖(B n).mult - 1‖ ‖uu (B n) (j n) (x n)‖ with h | h
      · exact absurd h (by exact hn.ne')
      · exact h
    rw [norm_div, hτn, ← this, div_self (hσ0 n).ne']
  have h6 := tendsto_nhds_unique h4.norm (tendsto_const_nhds.congr' (h5.mono fun n hn => hn.symm))
  simp at h6

/-- **The limits `v` and `Q_*` in A.3.** -/
structure Disp (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (S : Set ℂ) (v Q : ℂ → ℂ) : Prop where
  dv : Differentiable ℂ v
  conv : TendstoLocallyUniformlyOn (fun n x => uu (B n) (j n) x / ((B n).mult - 1)) v 𝒰 univ
  zero : ∀ a ∈ S, v a = 0
  one : ∀ a ∈ S, deriv v a = 1
  nrm : Nrm 𝒰 B j S (fun _ => 1) Q
  pole : ∃ h : ℂ → ℂ, AnalyticAt ℂ h 0 ∧ (∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * Q x) ∧ h 0 = 1 ∧ deriv h 0 = -deriv (deriv v) 0

/-- **(A.20)** at `0` -/
lemma ell_a0 {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) {j : ℕ} (h : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hj : ell B j ≠ 0) :
    ell B j * B.a 0 = -(deriv (deriv (uu B j)) 0 / (B.mult - 1)) / B.mult := by
  have h2 := coef_transport (B := B) h h1 p
  have e1 : deriv (uu B j) = fun x => deriv (f c)^[p] (Psi B j 0 x) - 1 := by
    funext x
    rw [deriv_uu]
    have h3 : HasDerivAt (Psi B j 0) (ell B j) x := by
      unfold Psi; rw [lm_zero]; simpa using ((hasDerivAt_id' _).const_mul (ell B j)).const_add (pt B 0)
    have h4 := ((((Quad.hasDerivAt_iterate c (Psi B j 0 x) p).differentiableAt.hasDerivAt).comp _ h3).sub_const (pt B 0)).div_const (ell B j)
    have e2 : GG B j = fun x => ((f c)^[p] (Psi B j 0 x) - pt B 0) / ell B j := by
      funext x; rw [GG, PsiI, lm_zero]
    have h5 := h4.deriv
    simp only [Function.comp_apply] at h5
    rw [e2, h5, mul_div_cancel_right₀ _ hj]
  have e2 : deriv (deriv (uu B j)) 0 = ell B j * deriv (deriv (f c)^[p]) (pt B 0) := by
    rw [e1, deriv_sub_const]
    have h3 : HasDerivAt (Psi B j 0) (ell B j) 0 := by
      unfold Psi; rw [lm_zero]; simpa using ((hasDerivAt_id' (0 : ℂ)).const_mul (ell B j)).const_add (pt B 0)
    have h4 : Psi B j 0 0 = pt B 0 := by rw [Psi, mul_zero, add_zero]
    have h5 : DifferentiableAt ℂ (deriv (f c)^[p]) (Psi B j 0 0) :=
      ((Differentiable.iterate (Quad.differentiable_f c) p).contDiff (n := 2)).differentiable_deriv_two _
    have := (h5.hasDerivAt.comp (0 : ℂ) h3).deriv
    rw [h4] at this
    rw [mul_comm]; exact this
  rw [Dm_p, ZMod.natCast_self] at h2
  have h3 : B.mult - 1 ≠ 0 := sub_ne_zero.2 h1
  rw [e2]
  field_simp at h2 ⊢
  linear_combination h2

theorem exists_disp (H : Stat 𝒰 B j S η C₀) : ∃ v Q, Disp 𝒰 B j S v Q := by
  obtain ⟨v, hv, hu⟩ := exists_displacement H
  obtain ⟨M, q, L⟩ := H.exists_nrm
  have hδ0 : ∀ n, (B n).mult - 1 ≠ 0 := fun n => sub_ne_zero.2 (H.m1 n)
  have hud := hu.deriv (Eventually.of_forall fun n => ((differentiable_uu _ _).div_const _).differentiableOn) isOpen_univ
  have hv' : Continuous (deriv v) := (hv.contDiff (n := 1)).continuous_deriv_one
  -- the marks near a point of `S`
  have hmk : ∀ a ∈ S, ∃ x : ℕ → ℂ, (∀ᶠ n in 𝒰, x n ∈ marks (B n) (j n) 0) ∧ Tendsto x 𝒰 (𝓝 a) := by
    intro a ha
    have h1 : ∀ ε > 0, ∀ᶠ n in 𝒰, ∃ x ∈ marks (B n) (j n) 0, ‖x - a‖ ≤ ε := fun ε hε =>
      (H.locConv ‖a‖ ε hε).mono fun n hn => hn.2 a ha le_rfl
    choose x hx hmin using fun n => (marks_finite (B n) (j n) 0).isCompact.exists_isMinOn ⟨_, zero_mem_marks _ _⟩
      (f := fun x => ‖x - a‖) (by fun_prop)
    refine ⟨x, Eventually.of_forall hx, Metric.tendsto_nhds.2 fun ε hε => ?_⟩
    filter_upwards [h1 (ε / 2) (by positivity)] with n ⟨y, hy, hy'⟩
    rw [dist_eq_norm]
    exact ((hmin n hy).trans hy').trans_lt (by linarith)
  have hz : ∀ a ∈ S, v a = 0 := fun a ha => by
    obtain ⟨x, h1, h2⟩ := hmk a ha
    have h4 := (tlu_tendsto isOpen_univ hu hv.continuous.continuousOn (mem_univ a)).comp (tendsto_id.prodMk h2)
    refine tendsto_nhds_unique h4 (tendsto_const_nhds.congr' (h1.mono fun n hn => ?_))
    simp only [Function.comp_apply, id]; rw [(uu_mark (B n) (H.m0 n) (H.ell_ne n) hn).1, zero_div]
  have ho : ∀ a ∈ S, deriv v a = 1 := fun a ha => by
    obtain ⟨x, h1, h2⟩ := hmk a ha
    have h4 := (tlu_tendsto isOpen_univ hud hv'.continuousOn (mem_univ a)).comp (tendsto_id.prodMk h2)
    refine tendsto_nhds_unique h4 (tendsto_const_nhds.congr' (h1.mono fun n hn => ?_))
    simp only [Function.comp_apply, id]
    rw [deriv_div_const, (uu_mark (B n) (H.m0 n) (H.ell_ne n) hn).2, div_self (hδ0 n)]
  -- the simple coefficient
  have ha0 : Tendsto (fun n => ell (B n) (j n) * (B n).a 0) 𝒰 (𝓝 (-deriv (deriv v) 0)) := by
    have hudd := (hud.deriv (Eventually.of_forall fun n => by
      have := (((differentiable_uu (B n) (j n)).div_const ((B n).mult - 1)).contDiff (n := 2)).differentiable_deriv_two
      exact this.differentiableOn) isOpen_univ).tendsto_at (mem_univ 0)
    have h1 : Tendsto (fun n => -(deriv (deriv (uu (B n) (j n))) 0 / ((B n).mult - 1)) / (B n).mult) 𝒰 (𝓝 (-deriv (deriv v) 0 / 1)) := by
      refine (Tendsto.neg (hudd.congr fun n => ?_)).div H.lim one_ne_zero
      simp only [Function.comp_apply]
      rw [show deriv (fun x => uu (B n) (j n) x / ((B n).mult - 1)) = fun x => deriv (uu (B n) (j n)) x / ((B n).mult - 1) from
        funext fun x => deriv_div_const _, deriv_div_const]
    rw [div_one] at h1
    exact h1.congr fun n => (ell_a0 (B n) (H.m0 n) (H.m1 n) (H.ell_ne n)).symm
  have hMp : ∀ n, 0 < M n := fun n => one_pos.trans_le (L.one_le n)
  -- `M` is bounded
  obtain ⟨K, hK⟩ : ∃ K, ∀ᶠ n in 𝒰, M n ≤ K := by
    refine (bdd_or_atTop 𝒰 M).resolve_right fun hinf => ?_
    obtain ⟨t₀, t₁, ht, hq⟩ := L.affine hinf ⟨‖-deriv (deriv v) 0‖ + 1,
      (ha0.norm.eventually (gt_mem_nhds (by linarith))).mono fun n hn => hn.le⟩
    obtain ⟨κ, hκ⟩ := const_of_negligible H L H.delta hδ0 hv hu (hinf.inv_tendsto_atTop.congr fun n => by
      have := norm_ne_zero_iff.2 (hδ0 n); have := (hMp n).ne'
      simp only [Pi.inv_apply]; field_simp)
    refine no_affine hv (hz 0 H.partC.zero) (hz 1 H.partC.one) (ho 0 H.partC.zero) (ho 1 H.partC.one) (κ := κ) ht ?_
    have hd : Dense Sᶜ := H.partC.countable.dense_compl ℝ
    have := Continuous.ext_on hd (f := fun x => 2 * deriv v x * (t₀ + t₁ * x) + v x * t₁) (g := fun x => κ * (t₀ + t₁ * x))
      (by have := hv.continuous; fun_prop) (by fun_prop) (fun x hx => by
        have h1 := hκ x hx
        have h2 : q =ᶠ[𝓝 x] fun x => t₀ + t₁ * x := by
          filter_upwards [H.partC.closed.isOpen_compl.mem_nhds hx] with y hy using hq y hy
        have h3 : HasDerivAt (fun x => t₀ + t₁ * x) t₁ x := by
          simpa using ((hasDerivAt_id' x).const_mul t₁).const_add t₀
        rw [SS, h2.deriv_eq, h3.deriv, hq x hx] at h1; exact h1)
    exact fun x => congrFun this x
  obtain ⟨M₀, hM₀, hMl⟩ := (isCompact_Icc (a := (1 : ℝ)) (b := K)).ultrafilter_le_nhds (𝒰.map M) (by
    rw [Filter.le_principal_iff]; exact hK.mono fun n hn => ⟨L.one_le n, hn⟩)
  have hMl : Tendsto M 𝒰 (𝓝 M₀) := hMl
  have hM₀0 : (M₀ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (one_pos.trans_le hM₀.1).ne'
  have hMlc : Tendsto (fun n => (M n : ℂ)) 𝒰 (𝓝 (M₀ : ℂ)) := (Complex.continuous_ofReal.tendsto _).comp hMl
  have hMne : ∀ n, (M n : ℂ) ≠ 0 := fun n => Complex.ofReal_ne_zero.2 (hMp n).ne'
  have hopen : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  obtain ⟨h, h1, h2, h3, h4⟩ := L.pole
  have hh0 : (M₀ : ℂ) * h 0 = 1 := by
    refine tendsto_nhds_unique (hMlc.mul h3) (tendsto_const_nhds.congr fun n => ?_)
    have := hMne n; field_simp
  have hh1 : (M₀ : ℂ) * deriv h 0 = -deriv (deriv v) 0 := by
    refine tendsto_nhds_unique (hMlc.mul h4) (ha0.congr fun n => ?_)
    have := hMne n; field_simp
  have hana : AnalyticAt ℂ (fun x => (M₀ : ℂ) * h x) 0 := analyticAt_const.mul h1
  have hhq : ∀ᶠ x in 𝓝[≠] (0 : ℂ), (M₀ : ℂ) * h x = x ^ 2 * (M₀ * q x) := h2.mono fun x hx => by rw [hx]; ring
  have hd0 : deriv (fun x => (M₀ : ℂ) * h x) 0 = -deriv (deriv v) 0 := by
    rw [deriv_const_mul _ h1.differentiableAt, hh1]
  refine ⟨v, fun x => M₀ * q x, hv, hu, hz, ho, ⟨fun _ => le_rfl, L.diff.const_mul _, ?_, ⟨_, hana, hhq, fun h => ?_⟩, ?_,
    ⟨_, hana, hhq, ?_, ?_⟩, fun h => ?_⟩, ⟨_, hana, hhq, hh0, hd0⟩⟩
  · obtain ⟨Q, hQ, hQc⟩ := montel (𝒰 := 𝒰) hopen (F := fun n x => PP (B n) (j n) x / ((1 : ℝ) : ℂ)) fun x hx => by
      obtain ⟨d, hd, hdS⟩ := H.nice_ball hx
      have hsub : ball x d ⊆ Sᶜ := fun y hy hyS => by have := hdS y hy y hyS; rw [sub_self, norm_zero] at this; linarith
      have c1 := (tlu_tendsto hopen L.conv L.diff.continuousOn hx).norm.eventually (gt_mem_nhds (lt_add_one ‖q x‖))
      obtain ⟨pa, a1, pb, a2, a12⟩ := eventually_prod_iff.1 c1
      obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 (inter_mem a2 (ball_mem_nhds x hd))
      have hfar := H.far (V := ball x d) (r := ‖x‖ + d) hd (fun y hy => by
        rw [mem_ball, dist_eq_norm] at hy; rw [mem_closedBall_zero_iff]
        have := norm_sub_norm_le y x; linarith) hdS
      refine ⟨s, hs, K * (‖q x‖ + 1), ?_⟩
      filter_upwards [a1, hK, hfar] with n b1 b2 b3
      constructor
      · intro y hy
        refine ((PP_differentiableAt (H.ell_ne n) fun h => ?_).div_const _).differentiableWithinAt
        have := b3 y (hs' hy).2 y h; rw [sub_self, norm_zero] at this; linarith
      · intro y hy
        have b4 : ‖PP (B n) (j n) y / M n‖ < ‖q x‖ + 1 := a12 b1 (hs' hy).1
        rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (hMp n).le, div_lt_iff₀ (hMp n)] at b4
        rw [Complex.ofReal_one, div_one]
        calc _ ≤ (‖q x‖ + 1) * M n := b4.le
          _ ≤ (‖q x‖ + 1) * K := by gcongr
          _ = _ := mul_comm _ _
    refine hQc.congr_right fun x hx => ?_
    refine tendsto_nhds_unique (hQc.tendsto_at hx) ((hMlc.mul (L.conv.tendsto_at hx)).congr fun n => ?_)
    have := hMne n; rw [Complex.ofReal_one]; field_simp
  · have := h.self_of_nhds
    rw [hh0] at this; exact one_ne_zero this
  · obtain ⟨K', hK', hg⟩ := L.growth
    refine ⟨M₀ * K', mul_nonneg (zero_le_one.trans hM₀.1) hK', fun x hx d hd hd1 hdS => ?_⟩
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (zero_le_one.trans hM₀.1)]
    calc _ ≤ M₀ * (K' * (1 + ‖x‖) ^ 4 / d ^ 2) := by gcongr; exacts [zero_le_one.trans hM₀.1, hg x hx d hd hd1 hdS]
      _ = _ := by ring
  · simp only [hh0]; simp
  · rw [hd0]; simpa using ha0
  · obtain ⟨n, hn⟩ := (h.eventually_gt_atTop 1).exists
    exact absurd hn (lt_irrefl _)

end disp2

end MLC.Ident
