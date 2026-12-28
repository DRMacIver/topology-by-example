/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Transport

@[expose] public section

/-! # PropositionA3, Analytic

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section anadata

/-- extension over a discrete set of removable singularities -/
lemma entire_ext {S : Set ℂ} (hSc : IsClosed S) {F : ℂ → ℂ} (hF : DifferentiableOn ℂ F Sᶜ)
    (h : ∀ b ∈ S, ∃ g : ℂ → ℂ, AnalyticAt ℂ g b ∧ ∀ᶠ x in 𝓝[≠] b, x ∉ S ∧ F x = g x) :
    ∃ F' : ℂ → ℂ, Differentiable ℂ F' ∧ ∀ x ∉ S, F' x = F x := by
  classical
  refine ⟨fun x => if x ∈ S then limUnder (𝓝[≠] x) F else F x, fun x => ?_, fun x hx => ite_eq_right hx⟩
  by_cases hx : x ∈ S
  · obtain ⟨g, hg, hgF⟩ := h x hx
    have h1 : limUnder (𝓝[≠] x) F = g x := by
      refine Tendsto.limUnder_eq ((hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
      filter_upwards [hgF] with y hy using hy.2.symm
    refine hg.differentiableAt.congr_of_eventuallyEq ?_
    rw [eventually_nhdsWithin_iff] at hgF
    filter_upwards [hgF] with y hy
    rcases eq_or_ne y x with rfl | hne
    · simp only [hx, ite_true, h1]
    · obtain ⟨a1, a2⟩ := hy hne
      simp only [a1, ite_false, a2]
  · refine (hF.differentiableAt (hSc.isOpen_compl.mem_nhds hx)).congr_of_eventuallyEq ?_
    filter_upwards [hSc.isOpen_compl.mem_nhds hx] with y hy
    exact ite_eq_right hy

/-- `2 v' Q + v Q'` has a removable singularity at `0` -/
lemma SS_removable {v Q h : ℂ → ℂ} (hv : Differentiable ℂ v) (hv0 : v 0 = 0) (hv1 : deriv v 0 = 1) (hh : AnalyticAt ℂ h 0)
    (hhQ : ∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * Q x) (h0 : h 0 = 1) (h1 : deriv h 0 = -deriv (deriv v) 0) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ ∀ᶠ x in 𝓝[≠] (0 : ℂ), SS v Q x = g x := by
  -- `v = x w`
  obtain ⟨w, hw, hvw⟩ : ∃ w : ℂ → ℂ, AnalyticAt ℂ w 0 ∧ ∀ᶠ x in 𝓝 (0 : ℂ), v x = x * w x := by
    have h2 : ((1 : ℕ) : ℕ∞) ≤ analyticOrderAt v 0 := by
      rw [Nat.cast_one, Order.one_le_iff_ne_zero, ne_eq, (hv.analyticAt 0).analyticOrderAt_eq_zero, not_not]; exact hv0
    obtain ⟨w, hw, he⟩ := (natCast_le_analyticOrderAt (hv.analyticAt 0)).1 h2
    exact ⟨w, hw, he.mono fun x hx => by simpa using hx⟩
  have hdv : ∀ᶠ x in 𝓝 (0 : ℂ), deriv v x = w x + x * deriv w x := by
    filter_upwards [hvw.eventually_nhds, hw.eventually_analyticAt] with x hx hx'
    rw [EventuallyEq.deriv_eq hx]
    have h1 : deriv (fun x => x * w x) x = _ := ((hasDerivAt_id' x).mul hx'.differentiableAt.hasDerivAt).deriv
    rw [h1, one_mul]
  have hw0 : w 0 = 1 := by have := hdv.self_of_nhds; rw [hv1] at this; simpa using this.symm
  have hddv : deriv (deriv v) 0 = 2 * deriv w 0 := by
    rw [EventuallyEq.deriv_eq hdv]
    have h1 := (hw.differentiableAt.hasDerivAt).add ((hasDerivAt_id' (0 : ℂ)).mul hw.deriv.differentiableAt.hasDerivAt)
    have h2 : deriv (fun x => w x + x * deriv w x) 0 = _ := h1.deriv
    rw [h2]; ring
  -- `x S = 2 h w' + w h'`
  set N : ℂ → ℂ := fun x => 2 * h x * deriv w x + w x * deriv h x
  have hN : AnalyticAt ℂ N 0 := ((analyticAt_const.mul hh).mul hw.deriv).add (hw.mul hh.deriv)
  have hN0 : N 0 = 0 := by simp only [N]; rw [h0, hw0, h1, hddv]; ring
  obtain ⟨g, hg, hNg⟩ : ∃ g : ℂ → ℂ, AnalyticAt ℂ g 0 ∧ ∀ᶠ x in 𝓝 (0 : ℂ), N x = x * g x := by
    have h2 : ((1 : ℕ) : ℕ∞) ≤ analyticOrderAt N 0 := by
      rw [Nat.cast_one, Order.one_le_iff_ne_zero, ne_eq, hN.analyticOrderAt_eq_zero, not_not]; exact hN0
    obtain ⟨w, hw, he⟩ := (natCast_le_analyticOrderAt hN).1 h2
    exact ⟨w, hw, he.mono fun x hx => by simpa using hx⟩
  refine ⟨g, hg, ?_⟩
  have h2 : ∀ᶠ x in 𝓝[≠] (0 : ℂ), ∀ᶠ y in 𝓝 x, h y = y ^ 2 * Q y := by
    have := eventually_eventually_nhdsWithin.2 hhQ
    filter_upwards [this, self_mem_nhdsWithin] with x h1 h2
    rwa [nhdsWithin_eq_nhds.2 (isOpen_compl_singleton.mem_nhds h2)] at h1
  filter_upwards [h2, hhQ, hNg.filter_mono nhdsWithin_le_nhds, hvw.filter_mono nhdsWithin_le_nhds, hdv.filter_mono nhdsWithin_le_nhds,
    hh.eventually_analyticAt.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with x a1 a2 a3 a4 a5 a6 a7
  have a7 : x ≠ 0 := a7
  have e1 : Q =ᶠ[𝓝 x] fun y => h y / y ^ 2 := by
    filter_upwards [a1, isOpen_compl_singleton.mem_nhds a7] with y b1 b2
    have b2 : y ≠ 0 := b2
    rw [b1]; field_simp
  have e2 : HasDerivAt (fun y => h y / y ^ 2) _ x :=
    a6.differentiableAt.hasDerivAt.div (hasDerivAt_pow 2 x) (pow_ne_zero 2 a7)
  have e3 : x * SS v Q x = x * g x := by
    rw [← a3, SS, a5, a4, e1.deriv_eq, e2.deriv, e1.self_of_nhds]
    simp only [N]
    field_simp
    push_cast; ring
  exact mul_left_cancel₀ a7 e3

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {v Q : ℂ → ℂ}

/-- the index of a point of `S` -/
lemma Stat.exists_index (H : Stat 𝒰 B j S η C₀) {a : ℂ} (ha : a ∈ S) : ∃ m : ℕ → ℕ, (∀ n, m n ≤ p n) ∧
    ToFun (𝒰 : Filter ℕ) (fun n x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x))) (fun x => a + η a * x) := by
  have hidx : ∃ m : ℕ → ℕ, ∀ᶠ n in 𝒰, m n < p n ∧ ‖PsiI (B n) (j n) 0 (pt (B n) (m n)) - a‖ < 1 / 2 := by
    have := H.partC.index a ha
    choose! m hm using fun n (h : ∃! m, m < p n ∧ ‖PsiI (B n) (j n) 0 (pt (B n) m) - a‖ < 1 / 2) => h.exists
    exact ⟨m, this.mono fun n hn => hm n hn⟩
  obtain ⟨m, hm⟩ := hidx
  have hlim : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) 𝒰 (𝓝 a) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [hm, H.locConv (‖a‖ + 1) (min (ε / 2) (1 / 4)) (by positivity)] with n h1 h2
    have h3 : ‖PsiI (B n) (j n) 0 (pt (B n) (m n))‖ ≤ ‖a‖ + 1 := by
      have := norm_sub_norm_le (PsiI (B n) (j n) 0 (pt (B n) (m n))) a; linarith [h1.2]
    obtain ⟨y, hy, hy'⟩ := h2.1 _ (pt_mem_marks _ _ _ _) h3
    have : y = a := by
      by_contra hne
      have h4 := H.partC.sep y hy a ha hne
      have h5 := norm_sub_le_norm_sub_add_norm_sub y (PsiI (B n) (j n) 0 (pt (B n) (m n))) a
      rw [norm_sub_rev y (PsiI (B n) (j n) 0 (pt (B n) (m n)))] at h5
      linarith [h1.2, hy'.trans (min_le_right _ _)]
    rw [this] at hy'
    rw [dist_eq_norm]; exact (hy'.trans (min_le_left _ _)).trans_lt (by linarith)
  have hG := H.partC.limit a ha m (hm.mono fun n hn => hn.1) hlim
  refine ⟨fun n => min (m n) (p n), fun n => min_le_right _ _, fun R ε hε => ?_⟩
  filter_upwards [hG R ε hε, hm] with n h1 h2
  rwa [min_eq_left h2.1.le]

lemma PartC.eta_ne (h : PartC (𝒰 : Filter ℕ) B j S η) {a : ℂ} (ha : a ∈ S) : η a ≠ 0 :=
  norm_ne_zero_iff.1 (by rw [h.norm a ha]; exact one_ne_zero)

lemma PartC.not_mem (h : PartC (𝒰 : Filter ℕ) B j S η) {a x : ℂ} (ha : a ∈ S) (hx : x ∉ S) : a + η a * x ∉ S := by
  intro h1
  rw [← h.onto a ha] at h1
  obtain ⟨y, hy, hyx⟩ := h1
  have : y = x := mul_left_cancel₀ (h.eta_ne ha) (add_left_cancel hyx)
  exact hx (this ▸ hy)

/-- **The differential is invariant under the limits of partial returns.** -/
lemma Disp.invariant (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {a : ℂ} (ha : a ∈ S) {x : ℂ} (hx : x ∉ S) :
    Q (a + η a * x) * η a ^ 2 = Q x := by
  obtain ⟨m, hm, hG⟩ := H.exists_index ha
  have hdF : ∀ n, Differentiable ℂ fun x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x)) := fun n => by
    have := ((Quad.differentiable_f (c n)).iterate (m n)).comp (differentiable_Psi (B n) (j := j n) 0)
    exact (this.sub_const _).div_const _
  have h1 := (D.PP_lim H (H.partC.not_mem ha hx)).comp (tendsto_id.prodMk (hG.tlu.tendsto_at (mem_univ x)))
  have h2 := (hG.tlu.deriv (Eventually.of_forall fun n => (hdF n).differentiableOn) isOpen_univ).tendsto_at (mem_univ x)
  have h3 : deriv (fun x => a + η a * x) x = η a := by
    simp
  rw [h3] at h2
  have h4 := (D.AA_lim H hm hx).comp (tendsto_id.prodMk (tendsto_const_nhds (x := x)))
  refine tendsto_nhds_unique (h1.mul (h2.pow 2)) (h4.congr fun n => ?_)
  simp only [Function.comp_apply, id]
  have e : (f (c n))^[m n] ∘ Psi (B n) (j n) 0 =
      fun x => pt (B n) 0 + ell (B n) (j n) * PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x)) := funext fun x => by
    have := Psi_PsiI (B n) (H.m0 n) (H.ell_ne n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x))
    rw [Psi, lm_zero] at this; exact this.symm
  have e2 : deriv ((f (c n))^[m n] ∘ Psi (B n) (j n) 0) x =
      ell (B n) (j n) * deriv (fun x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x))) x := by
    rw [e]; exact (((hdF n x).hasDerivAt.const_mul _).const_add _).deriv
  rw [AA, e2, PP, Psi_PsiI (B n) (H.m0 n) (H.ell_ne n)]; ring

lemma SS_equivariant (hS : IsClosed S) (hv : Differentiable ℂ v) (hQ : DifferentiableOn ℂ Q Sᶜ) {a e : ℂ} (he : e ≠ 0)
    (h1 : ∀ x, v (a + e * x) = e * v x) (h2 : ∀ x ∉ S, a + e * x ∉ S ∧ Q (a + e * x) * e ^ 2 = Q x) {x : ℂ} (hx : x ∉ S) :
    SS v Q (a + e * x) * e ^ 2 = SS v Q x := by
  have hg : HasDerivAt (fun x => a + e * x) e x := by simpa using ((hasDerivAt_id' x).const_mul e).const_add a
  have a1 : deriv v (a + e * x) * e = e * deriv v x := by
    have b1 : HasDerivAt (fun y => v (a + e * y)) (deriv v (a + e * x) * e) x :=
      HasDerivAt.comp (h₂ := v) (h := fun y => a + e * y) x (hv (a + e * x)).hasDerivAt hg
    rw [show (fun y => v (a + e * y)) = fun y => e * v y from funext h1] at b1
    exact b1.unique ((hv x).hasDerivAt.const_mul e)
  have ho := hS.isOpen_compl
  have a2 : deriv Q (a + e * x) * e * e ^ 2 = deriv Q x := by
    have b1 : HasDerivAt (fun y => Q (a + e * y)) (deriv Q (a + e * x) * e) x :=
      HasDerivAt.comp (h₂ := Q) (h := fun y => a + e * y) x (hQ.differentiableAt (ho.mem_nhds (h2 x hx).1)).hasDerivAt hg
    rw [← (b1.mul_const (e ^ 2)).deriv]
    refine EventuallyEq.deriv_eq ?_
    filter_upwards [ho.mem_nhds hx] with y hy using (h2 y hy).2
  have a1' : deriv v (a + e * x) = deriv v x := mul_right_cancel₀ he (by rw [a1, mul_comm])
  rw [SS, SS, a1', h1, ← a2, ← (h2 x hx).2]; ring

/-- `S_0`, the entire extension of `2 v' Q + v Q'` -/
lemma Disp.exists_S0 (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) : ∃ s : ℂ → ℂ, Differentiable ℂ s ∧ ∀ x ∉ S, s x = SS v Q x := by
  have hSc := H.partC.closed
  have ho := hSc.isOpen_compl
  have hv' : Differentiable ℂ (deriv v) := (D.dv.contDiff (n := 2)).differentiable_deriv_two
  have hd : DifferentiableOn ℂ (SS v Q) Sᶜ :=
    ((hv'.differentiableOn.const_mul 2).mul D.nrm.diff).add (D.dv.differentiableOn.mul (D.nrm.diff.deriv ho))
  refine entire_ext hSc hd fun b hb => ?_
  obtain ⟨h, a1, a2, a3, a4⟩ := D.pole
  obtain ⟨g, hg, hgS⟩ := SS_removable D.dv (D.zero 0 H.partC.zero) (D.one 0 H.partC.zero) a1 a2 a3 a4
  have he := H.partC.eta_ne hb
  -- transport by `g_b`
  set k : ℂ → ℂ := fun y => (y - b) / η b
  have hk : Tendsto k (𝓝[≠] b) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt k b := by simp only [k]; fun_prop
      have h2 : k b = 0 := by simp [k]
      have := this.tendsto; rw [h2] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with y hy
      exact div_ne_zero (sub_ne_zero.2 hy) he
  refine ⟨fun y => g (k y) / η b ^ 2, ?_, ?_⟩
  · have hk0 : k b = 0 := by simp [k]
    have hka : AnalyticAt ℂ k b := (analyticAt_id.sub analyticAt_const).div_const
    exact (AnalyticAt.comp (g := g) (by rwa [hk0]) hka).div_const
  · filter_upwards [hk.eventually hgS, hk.eventually H.zero_nhds] with y b1 b2
    have e : b + η b * k y = y := by simp only [k]; field_simp; ring
    have b3 := H.partC.not_mem hb b2
    have b4 := SS_equivariant hSc D.dv D.nrm.diff he (fun x => D.equivariant H hb x)
      (fun x hx => ⟨H.partC.not_mem hb hx, D.invariant H hb hx⟩) b2
    rw [e] at b3 b4
    refine ⟨b3, ?_⟩
    rw [← b1, ← b4]; field_simp

end anadata

end MLC.Ident
