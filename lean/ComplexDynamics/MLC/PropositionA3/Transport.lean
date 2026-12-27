/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.SecondDisplacement

@[expose] public section

/-! # PropositionA3, Transport

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section transp

lemma ToFun.tlu {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {g : ℂ → ℂ} (h : ToFun l F g) : TendstoLocallyUniformlyOn F g l univ := by
  rw [Metric.tendstoLocallyUniformlyOn_iff]
  intro ε hε x _
  refine ⟨ball x 1, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds x one_pos), ?_⟩
  filter_upwards [h (‖x‖ + 1) (ε / 2) (by positivity)] with n hn y hy
  rw [mem_ball, dist_eq_norm] at hy
  have h1 := hn y (by have := norm_sub_norm_le y x; linarith)
  rw [dist_eq_norm, norm_sub_rev]; linarith

/-- difference quotients along `x ↦ K_n x` -/
lemma quot_lim {ι : Type*} {l : Filter ι} {F K : ι → ℂ → ℂ} {τ : ι → ℂ} {a w d : ℂ} {r : ℝ} (hr : 0 < r)
    (_hτ0 : ∀ n, τ n ≠ 0) (hF : ∀ᶠ n in l, DifferentiableOn ℂ (F n) (ball a r))
    (hd : Tendsto (fun z : ι × ℂ => deriv (F z.1) z.2) (l ×ˢ 𝓝 a) (𝓝 d))
    (hK : Tendsto (fun z : ι × ℂ => K z.1 z.2) (l ×ˢ 𝓝 a) (𝓝 a))
    (hw : Tendsto (fun z : ι × ℂ => (K z.1 z.2 - z.2) / τ z.1) (l ×ˢ 𝓝 a) (𝓝 w)) :
    Tendsto (fun z : ι × ℂ => (F z.1 (K z.1 z.2) - F z.1 z.2) / τ z.1) (l ×ˢ 𝓝 a) (𝓝 (d * w)) := by
  have key : Tendsto (fun z : ι × ℂ => (F z.1 (K z.1 z.2) - F z.1 z.2) / τ z.1 - d * ((K z.1 z.2 - z.2) / τ z.1)) (l ×ˢ 𝓝 a) (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    set A := ‖w‖ + 1
    have hA : 0 < A := by positivity
    obtain ⟨pa, h1, pb, h2, h12⟩ := eventually_prod_iff.1 (Metric.tendsto_nhds.1 hd (ε / (2 * A)) (by positivity))
    obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 (inter_mem h2 (ball_mem_nhds a hr))
    have e1 : ∀ᶠ z : ι × ℂ in l ×ˢ 𝓝 a, z.2 ∈ ball a s := tendsto_snd.eventually (ball_mem_nhds a hs)
    have e2 : ∀ᶠ z : ι × ℂ in l ×ˢ 𝓝 a, ‖(K z.1 z.2 - z.2) / τ z.1‖ < A :=
      hw.norm.eventually (gt_mem_nhds (by simp only [A]; linarith))
    filter_upwards [tendsto_fst.eventually h1, tendsto_fst.eventually hF, e1, hK.eventually (ball_mem_nhds a hs), e2]
      with ⟨n, x⟩ a1 a2 a3 a4 a5
    simp only at a1 a2 a3 a4 a5
    have b1 : ∀ w ∈ ball a s, HasDerivAt (fun w => F n w - d * w) (deriv (F n) w - d) w := fun w hw => by
      have := (a2.differentiableAt (isOpen_ball.mem_nhds (hs' hw).2)).hasDerivAt
      simpa using this.fun_sub ((hasDerivAt_id' w).const_mul d)
    have b2 := (convex_ball a s).norm_image_sub_le_of_norm_deriv_le (C := ε / (2 * A)) (fun w hw => (b1 w hw).differentiableAt)
      (fun w hw => by
        rw [(b1 w hw).deriv, ← dist_eq_norm]
        exact (h12 a1 (hs' hw).1).le) a3 a4
    have e : (F n (K n x) - F n x) / τ n - d * ((K n x - x) / τ n) =
        (F n (K n x) - d * K n x - (F n x - d * x)) / τ n := by ring
    rw [dist_zero_right]
    show ‖(F n (K n x) - F n x) / τ n - d * ((K n x - x) / τ n)‖ < ε
    rw [e, norm_div]
    calc _ ≤ ε / (2 * A) * ‖K n x - x‖ / ‖τ n‖ := by gcongr
      _ = ε / (2 * A) * ‖(K n x - x) / τ n‖ := by rw [norm_div]; ring
      _ ≤ ε / (2 * A) * A := by gcongr
      _ < ε := by field_simp; linarith
  have := key.add (hw.const_mul d)
  rw [zero_add] at this
  exact this.congr fun z => by ring

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {v Q : ℂ → ℂ}

lemma Disp.uu_lim (D : Disp 𝒰 B j S v Q) (a : ℂ) :
    Tendsto (fun z : ℕ × ℂ => (GG (B z.1) (j z.1) z.2 - z.2) / ((B z.1).mult - 1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (v a)) :=
  tlu_tendsto isOpen_univ D.conv D.dv.continuous.continuousOn (mem_univ a)

lemma Stat.GG_lim (H : Stat 𝒰 B j S η C₀) (a : ℂ) :
    Tendsto (fun z : ℕ × ℂ => GG (B z.1) (j z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 a) :=
  tlu_tendsto isOpen_univ (ToFun.tlu (g := fun x => x) fun R ε hε => (H.good R ε hε).mono fun _ g x hx => g.G_near x hx)
    continuous_id.continuousOn (mem_univ a)

/-- displacements of maps commuting with the return -/
lemma Disp.comp (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {F : ℕ → ℂ → ℂ} {g : ℂ → ℂ} (hF : ∀ n, Differentiable ℂ (F n))
    (hg : Differentiable ℂ g) (h : ToFun (𝒰 : Filter ℕ) F g) (a : ℂ) :
    Tendsto (fun z : ℕ × ℂ => (F z.1 (GG (B z.1) (j z.1) z.2) - F z.1 z.2) / ((B z.1).mult - 1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a)
      (𝓝 (deriv g a * v a)) := by
  have hδ0 : ∀ n, (B n).mult - 1 ≠ 0 := fun n => sub_ne_zero.2 (H.m1 n)
  refine quot_lim (F := F) (K := fun n x => GG (B n) (j n) x) (τ := fun n => (B n).mult - 1) one_pos hδ0 (Eventually.of_forall fun n => (hF n).differentiableOn) ?_ (H.GG_lim a) (D.uu_lim a)
  exact tlu_tendsto isOpen_univ (h.tlu.deriv (Eventually.of_forall fun n => (hF n).differentiableOn) isOpen_univ)
    (hg.contDiff (n := 1)).continuous_deriv_one.continuousOn (mem_univ a)

lemma iter_comm (c : ℂ) (m k : ℕ) (z : ℂ) : (f c)^[m] ((f c)^[k] z) = (f c)^[k] ((f c)^[m] z) := by
  rw [← Function.iterate_add_apply, ← Function.iterate_add_apply, add_comm]

/-- **(A.21)** -/
lemma Disp.equivariant (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {a : ℂ} (ha : a ∈ S) (x : ℂ) :
    v (a + η a * x) = η a * v x := by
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
  have hdg : Differentiable ℂ fun x => a + η a * x := by fun_prop
  have hdF : ∀ n, Differentiable ℂ fun x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x)) := fun n => by
    have := ((Quad.differentiable_f (c n)).iterate (m n)).comp (differentiable_Psi (B n) (j := j n) 0)
    exact (this.sub_const _).div_const _
  have h1 := (D.comp H hdF hdg hG x).comp (tendsto_id.prodMk (tendsto_const_nhds (x := x)))
  have h2 := (D.uu_lim (a + η a * x)).comp (tendsto_id.prodMk ((hG.tlu.tendsto_at (mem_univ x))))
  have h3 : deriv (fun x => a + η a * x) x = η a := by
    simp
  rw [h3] at h1
  refine tendsto_nhds_unique h2 (h1.congr fun n => ?_)
  simp only [Function.comp_apply, id]
  congr 2
  rw [Psi_GG _ (H.m0 n) (H.ell_ne n), iter_comm, GG, Psi_PsiI _ (H.m0 n) (H.ell_ne n)]

/-- the return in the coordinate `Ψ_k` -/
noncomputable def Gk {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j k : ℕ) (x : ℂ) : ℂ := PsiI B j k ((f c)^[p] (Psi B j k x))

/-- `Ψ_k^* Q` -/
noncomputable def Pk {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j k : ℕ) (x : ℂ) : ℂ := B.Q (Psi B j k x) * lm B j k ^ 2

lemma Stat.TT_tf (H : Stat 𝒰 B j S η C₀) {k : ℕ → ℕ} (hk : ∀ n, k n ≤ p n) :
    ToFun (𝒰 : Filter ℕ) (fun n => TT (B n) (j n) (k n)) fun x => x :=
  fun R ε hε => (H.good R ε hε).mono fun n g x hx => g.T_near _ (hk n) x hx

/-- transfer from the coordinate of `b_0` to the one of `b_k` -/
lemma Stat.transfer (H : Stat 𝒰 B j S η C₀) {k : ℕ → ℕ} (hk : ∀ n, k n ≤ p n) {F : ℕ → ℂ → ℂ} {a y : ℂ}
    (h : Tendsto (fun z : ℕ × ℂ => F z.1 (TT (B z.1) (j z.1) (k z.1) z.2)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 y)) :
    Tendsto (fun z : ℕ × ℂ => F z.1 z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 y) := by
  rw [tendsto_iff_forall_eventually_mem] at h ⊢
  intro U hU
  obtain ⟨pa, h1, pb, h2, h12⟩ := eventually_prod_iff.1 (h U hU)
  obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 h2
  refine eventually_prod_iff.2 ⟨_, h1.and (H.good (2 * (‖a‖ + s) + 3 * (s / 2)) (s / 2) (half_pos hs)), _, ball_mem_nhds a (half_pos hs), ?_⟩
  rintro n ⟨hn, g⟩ x hx
  have hx : dist x a < s / 2 := hx
  rw [dist_eq_norm] at hx
  obtain ⟨w, hw, hwx⟩ := g.surj (half_pos hs) (hk n) (y := x) (by have := norm_sub_norm_le x a; linarith)
  have h3 : w ∈ ball a s := by
    rw [mem_ball, dist_eq_norm]
    have := norm_sub_le_norm_sub_add_norm_sub w x a; linarith
  have := h12 hn (hs' h3)
  simp only at this ⊢
  rwa [hw] at this

/-- **(A.26)**, along a sequence of indices -/
lemma Disp.at_k (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {k : ℕ → ℕ} (hk : ∀ n, k n ≤ p n) (a : ℂ) :
    Tendsto (fun z : ℕ × ℂ => (Gk (B z.1) (j z.1) (k z.1) z.2 - z.2) / ((B z.1).mult - 1)) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (v a)) := by
  refine H.transfer hk (F := fun n x => (Gk (B n) (j n) (k n) x - x) / ((B n).mult - 1)) ?_
  have h1 := D.comp H (fun n => differentiable_TT (B n) (k n)) differentiable_id (H.TT_tf hk) a
  rw [deriv_id, one_mul] at h1
  refine h1.congr fun z => ?_
  congr 2
  rw [Gk, Psi_TT _ (H.m0 _) (H.ell_ne _), TT, Psi_GG _ (H.m0 _) (H.ell_ne _), iter_comm]

lemma differentiableAt_Q {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) {z : ℂ} (hz : z ∉ range B.b) : DifferentiableAt ℂ B.Q z := by
  unfold Quad.Cycle.Q
  exact DifferentiableAt.fun_sum fun i _ => diff_term _ _ _ (sub_ne_zero.2 fun h => hz ⟨i, h.symm⟩)

lemma differentiableAt_AA {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) {Φ : ℂ → ℂ} (hΦ : Differentiable ℂ Φ) {k : ℕ} {y : ℂ}
    (hy : (f c)^[k] (Φ y) ∉ range B.b) : DifferentiableAt ℂ (AA B Φ k) y := by
  have hF : Differentiable ℂ ((f c)^[k] ∘ Φ) := ((Quad.differentiable_f c).iterate k).comp hΦ
  have b6 : DifferentiableAt ℂ B.Q (((f c)^[k] ∘ Φ) y) := differentiableAt_Q B hy
  have b7 : DifferentiableAt ℂ (deriv ((f c)^[k] ∘ Φ)) y := (hF.contDiff (n := 2)).differentiable_deriv_two y
  exact (DifferentiableAt.comp y b6 (hF y)).mul (b7.pow 2)

/-- a small mean gives a small value -/
lemma small_of_mass {g : ℂ → ℂ} {G : ℂ → ℝ} {a x : ℂ} {s ε t : ℝ} (hs : 0 < s) (hε : 0 < ε) (hdiff : DifferentiableOn ℂ g (ball a s))
    (hx : ‖x - a‖ < s / 4) (g1 : MeasureTheory.IntegrableOn G (ball a s)) (g0 : ∀ y ∈ ball a s, 0 ≤ G y)
    (g2 : ∫ y in ball a s, G y ≤ t) (ht : t < ε * s ^ 2 / 32) (hb : ∀ y ∈ ball a s, ‖g y‖ ≤ ε / 16 + 2 * G y) : ‖g x‖ < ε := by
  have hsub : closedBall x (s / 2) ⊆ ball a s := fun y hy => by
    rw [mem_closedBall, dist_eq_norm] at hy; rw [mem_ball, dist_eq_norm]
    have := norm_sub_le_norm_sub_add_norm_sub y x a; linarith
  have hsub' : ball x (s / 2) ⊆ ball a s := ball_subset_closedBall.trans hsub
  have c2 := area_mean (g := g) (x := x) (r := s / 2) (R := 3 / 4 * s) (by positivity) (by linarith)
    (hdiff.mono fun y hy => by
      rw [mem_ball, dist_eq_norm] at hy ⊢
      have := norm_sub_le_norm_sub_add_norm_sub y x a; linarith)
  have hint : MeasureTheory.IntegrableOn g (ball x (s / 2)) :=
    ((hdiff.continuousOn.mono hsub).integrableOn_compact (isCompact_closedBall _ _)).mono_set ball_subset_closedBall
  have hci : MeasureTheory.IntegrableOn (fun _ : ℂ => ε / 16) (ball x (s / 2)) :=
    MeasureTheory.integrableOn_const MeasureTheory.measure_ball_lt_top.ne
  have c3 : ∫ y in ball x (s / 2), ‖g y‖ ≤ ∫ y in ball x (s / 2), (ε / 16 + 2 * G y) :=
    MeasureTheory.setIntegral_mono_on hint.norm (hci.add ((g1.mono_set hsub').const_mul 2)) measurableSet_ball fun y hy => hb y (hsub' hy)
  have c4 : ∫ y in ball x (s / 2), (ε / 16 + 2 * G y) ≤ ε / 16 * (π * (s / 2) ^ 2) + 2 * (ε * s ^ 2 / 32) := by
    rw [MeasureTheory.integral_add hci ((g1.mono_set hsub').const_mul 2), MeasureTheory.setIntegral_const,
      volume_real_ball _ (by positivity), smul_eq_mul, mul_comm]
    refine add_le_add le_rfl ?_
    rw [MeasureTheory.integral_const_mul]
    have : ∫ y in ball x (s / 2), G y ≤ ∫ y in ball a s, G y := by
      refine MeasureTheory.setIntegral_mono_set g1 ?_ (Eventually.of_forall hsub')
      exact (MeasureTheory.ae_restrict_iff' measurableSet_ball).2 (Eventually.of_forall fun z hz => g0 z hz)
    linarith
  have c5 : π * (s / 2) ^ 2 * ‖g x‖ ≤ ε / 16 * (π * (s / 2) ^ 2) + 2 * (ε * s ^ 2 / 32) := by
    refine le_trans ?_ (c3.trans c4)
    refine le_trans (le_of_eq ?_) (MeasureTheory.norm_integral_le_integral_norm _)
    rw [c2, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  have hpi := Real.pi_gt_three
  have hs2 : 0 < s ^ 2 := by positivity
  have c6 : ε / 16 * (π * (s / 2) ^ 2) + 2 * (ε * s ^ 2 / 32) < π * (s / 2) ^ 2 * ε := by
    have : 0 < ε * s ^ 2 := by positivity
    nlinarith
  exact lt_of_mul_lt_mul_left (c5.trans_lt c6) (by positivity)

lemma Disp.PP_lim (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {a : ℂ} (ha : a ∉ S) :
    Tendsto (fun z : ℕ × ℂ => PP (B z.1) (j z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (Q a)) := by
  have h := tlu_tendsto H.partC.closed.isOpen_compl D.nrm.conv D.nrm.diff.continuousOn ha
  exact h.congr fun z => by rw [Complex.ofReal_one, div_one]

lemma Disp.ret_lim (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {a : ℂ} (ha : a ∉ S) :
    Tendsto (fun z : ℕ × ℂ => PP (B z.1) (j z.1) (GG (B z.1) (j z.1) z.2) * deriv (GG (B z.1) (j z.1)) z.2 ^ 2 -
      PP (B z.1) (j z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) := by
  have hδ0 : ∀ n, (B n).mult - 1 ≠ 0 := fun n => sub_ne_zero.2 (H.m1 n)
  have := (lim_diff H D.nrm H.delta (Eventually.of_forall hδ0) D.dv D.conv ha).mul (H.delta.comp (tendsto_fst (g := 𝓝 a)))
  rw [mul_zero] at this
  refine this.congr fun z => ?_
  have := hδ0 z.1
  simp only [Function.comp_apply, Complex.ofReal_one, mul_one]
  field_simp

lemma iter_not_mem {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j k : ℕ} (hk : k ≤ p) {y : ℂ} (h : GG B j y ∉ marks B j 0) :
    (f c)^[k] (Psi B j 0 y) ∉ range B.b := by
  rintro ⟨i, hi⟩
  refine h ⟨B.b (i + ((p - k : ℕ) : ZMod p)), mem_range_self _, ?_⟩
  have e : (f c)^[p] (Psi B j 0 y) = (f c)^[p - k] ((f c)^[k] (Psi B j 0 y)) := by
    rw [← Function.iterate_add_apply, Nat.sub_add_cancel hk]
  rw [GG, e, ← hi, B.iterate_b]

/-- one member of the sequence -/
lemma AA_small {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j k : ℕ} (hk : k ≤ p) (hm : B.mult ≠ 0) (hj : ell B j ≠ 0) {a : ℂ}
    {s ε t d : ℝ} (hs : 0 < s) (hε : 0 < ε) (hd : 0 < d) (hnot : ∀ y ∈ ball a s, ∀ z ∈ marks B j 0, d / 2 ≤ ‖y - z‖)
    (hG : ∀ y ∈ ball a s, ‖GG B j y - y‖ ≤ d / 4) {G : ℂ → ℝ} (g1 : MeasureTheory.IntegrableOn G (ball a s))
    (g2 : ∫ y in ball a s, G y ≤ t) (ht : t < ε * s ^ 2 / 32)
    (g3 : ∀ x ∈ ball a s, 0 ≤ G x ∧ ∀ i k, i ≤ k → k ≤ p →
      ‖AA B (Psi B j 0) k x - AA B (Psi B j 0) i x‖ + ‖AA B (Psi B j 0) i x‖ - ‖AA B (Psi B j 0) k x‖ ≤ G x)
    (h : ∀ y ∈ ball a s, ‖PP B j (GG B j y) * deriv (GG B j) y ^ 2 - PP B j y‖ ≤ ε / 16) {x : ℂ} (hx : ‖x - a‖ < s / 4) :
    ‖AA B (Psi B j 0) k x - PP B j x‖ < ε := by
  have hdiff : DifferentiableOn ℂ (fun y => AA B (Psi B j 0) k y - PP B j y) (ball a s) := fun y hy => by
    refine DifferentiableAt.differentiableWithinAt (DifferentiableAt.sub ?_ (PP_differentiableAt hj fun h => ?_))
    · refine differentiableAt_AA B (differentiable_Psi B 0) (iter_not_mem hk fun b3 => ?_)
      have b4 := hnot y hy _ b3
      have b5 := hG y hy
      rw [norm_sub_rev] at b5; linarith
    · have := hnot y hy y h; rw [sub_self, norm_zero] at this; linarith
  refine small_of_mass (g := fun y => AA B (Psi B j 0) k y - PP B j y) hs hε hdiff hx g1 (fun y hy => (g3 y hy).1) g2 ht fun y hy => ?_
  obtain ⟨-, b1⟩ := g3 y hy
  have b2 := b1 0 k (Nat.zero_le _) hk
  have b3 := b1 k p hk le_rfl
  have b4 := h y hy
  have b5 := norm_sub_norm_le (PP B j (GG B j y) * deriv (GG B j) y ^ 2) (PP B j y)
  rw [AA_zero] at b2
  rw [AA_p hm hj] at b3
  have b6 := norm_nonneg (PP B j (GG B j y) * deriv (GG B j) y ^ 2 - AA B (Psi B j 0) k y)
  linarith

/-- the pullbacks along the orbit differ by `o(1)` -/
lemma Disp.AA_lim (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {k : ℕ → ℕ} (hk : ∀ n, k n ≤ p n) {a : ℂ} (ha : a ∉ S) :
    Tendsto (fun z : ℕ × ℂ => AA (B z.1) (Psi (B z.1) (j z.1) 0) (k z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (Q a)) := by
  suffices h : Tendsto (fun z : ℕ × ℂ => AA (B z.1) (Psi (B z.1) (j z.1) 0) (k z.1) z.2 - PP (B z.1) (j z.1) z.2)
      ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 0) by
    have := h.add (D.PP_lim H ha); rw [zero_add] at this
    exact this.congr fun z => by ring
  obtain ⟨d, hd, hdS⟩ := H.nice_ball ha
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨pa, h1, pb, h2, h12⟩ := eventually_prod_iff.1 (Metric.tendsto_nhds.1 (D.ret_lim H ha) (ε / 16) (by positivity))
  obtain ⟨s, hs, hs'⟩ := Metric.mem_nhds_iff.1 (inter_mem h2 (ball_mem_nhds a hd))
  have hVr : ball a s ⊆ closedBall 0 (‖a‖ + s) := fun x hx => by
    rw [mem_ball, dist_eq_norm] at hx; rw [mem_closedBall_zero_iff]
    have := norm_sub_norm_le x a; linarith
  have hVS : ∀ x ∈ ball a s, ∀ y ∈ S, d ≤ ‖x - y‖ := fun x hx => hdS x (hs' hx).2
  have hmu : ∀ᶠ n in 𝒰, cnt S (‖a‖ + s) * (2 * π * ‖(B n).mult - 1‖) < ε * s ^ 2 / 32 := by
    have := (H.delta.norm.const_mul (cnt S (‖a‖ + s) * (2 * π)))
    rw [norm_zero, mul_zero] at this
    exact (this.congr fun n => by ring).eventually (gt_mem_nhds (by positivity : (0 : ℝ) < ε * s ^ 2 / 32))
  have key : ∀ᶠ n in 𝒰, ∀ x ∈ ball a (s / 4), ‖AA (B n) (Psi (B n) (j n) 0) (k n) x - PP (B n) (j n) x‖ < ε := by
    filter_upwards [h1, hmu, H.mass isOpen_ball (by positivity) hd hVr hVS, H.good (‖a‖ + s) (d / 4) (by positivity),
      H.far hd hVr hVS] with n a1 a2 ⟨G, g1, g2, g3⟩ g a3 x hx
    rw [mem_ball, dist_eq_norm] at hx
    refine AA_small (hk n) (H.m0 n) (H.ell_ne n) hs hε hd a3 (fun y hy => g.G_near y (mem_closedBall_zero_iff.1 (hVr hy)))
      g1 g2 a2 g3 (fun y hy => ?_) hx
    have := h12 a1 (hs' hy).1
    rw [dist_zero_right] at this
    exact this.le
  filter_upwards [tendsto_fst.eventually key, tendsto_snd.eventually (ball_mem_nhds a (by positivity : 0 < s / 4))] with z h3 h4
  rw [dist_zero_right]; exact h3 _ h4

/-- **(A.27)**, along a sequence of indices -/
lemma Disp.Pk_lim (H : Stat 𝒰 B j S η C₀) (D : Disp 𝒰 B j S v Q) {k : ℕ → ℕ} (hk : ∀ n, k n ≤ p n) {a : ℂ} (ha : a ∉ S) :
    Tendsto (fun z : ℕ × ℂ => Pk (B z.1) (j z.1) (k z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (Q a)) := by
  refine H.transfer hk (F := fun n x => Pk (B n) (j n) (k n) x) ?_
  have h1 : Tendsto (fun z : ℕ × ℂ => deriv (TT (B z.1) (j z.1) (k z.1)) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 1) := by
    have := tlu_tendsto isOpen_univ ((H.TT_tf hk).tlu.deriv (Eventually.of_forall fun n => (differentiable_TT (B n) (k n)).differentiableOn)
      isOpen_univ) (by rw [show deriv (fun x : ℂ => x) = fun _ => 1 from funext fun x => (hasDerivAt_id' x).deriv]; exact continuousOn_const)
      (mem_univ a)
    rw [show deriv (fun x : ℂ => x) a = 1 from (hasDerivAt_id' a).deriv] at this
    exact this
  have h2 := (D.AA_lim H hk ha).div (h1.pow 2) (by norm_num)
  rw [one_pow, div_one] at h2
  refine h2.congr' ((h1.eventually_ne one_ne_zero).mono fun z hz => ?_)
  have e : (f (c z.1))^[k z.1] ∘ Psi (B z.1) (j z.1) 0 = fun x => Psi (B z.1) (j z.1) (k z.1) (TT (B z.1) (j z.1) (k z.1) x) :=
    funext fun x => (Psi_TT _ (H.m0 _) (H.ell_ne _) _ x).symm
  have e2 : deriv (fun x => Psi (B z.1) (j z.1) (k z.1) (TT (B z.1) (j z.1) (k z.1) x)) z.2 =
      lm (B z.1) (j z.1) (k z.1) * deriv (TT (B z.1) (j z.1) (k z.1)) z.2 := by
    unfold Psi
    exact (((differentiable_TT (B z.1) (k z.1) z.2).hasDerivAt.const_mul _).const_add _).deriv
  simp only [AA, e, e2, ← Psi_TT _ (H.m0 _) (H.ell_ne _), Pk, Pi.div_apply]
  field_simp

end transp

end MLC.Ident
