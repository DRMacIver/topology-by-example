/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.IntegralBounds

@[expose] public section

/-! # PropositionA3, Last Step

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

section stepF

/-- continuous convergence to a constant is uniform on compact sets -/
lemma uniform_of_compact {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {κ : ℂ} {K : Set ℂ} (hK : IsCompact K)
    (h : ∀ a ∈ K, Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 a) (𝓝 κ)) {ε : ℝ} (hε : 0 < ε) : ∀ᶠ n in l, ∀ x ∈ K, ‖F n x - κ‖ ≤ ε := by
  refine hK.induction_on (p := fun K => ∀ᶠ n in l, ∀ x ∈ K, ‖F n x - κ‖ ≤ ε) (by simp) (fun s t hst ht => ht.mono fun n hn x hx => hn x (hst hx))
    (fun s t hs ht => by filter_upwards [hs, ht] with n h1 h2 x hx using hx.elim (h1 x) (h2 x)) fun a ha => ?_
  have h1 := Metric.tendsto_nhds.1 (h a ha) ε hε
  obtain ⟨p1, hp1, p2, hp2, h2⟩ := eventually_prod_iff.1 h1
  exact ⟨{x | p2 x}, mem_nhdsWithin_of_mem_nhds hp2, hp1.mono fun n hn x hx => by rw [← dist_eq_norm]; exact (h2 hn hx).le⟩

/-- continuous convergence to a continuous function is locally uniform -/
lemma tlu_of_tendsto {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {g : ℂ → ℂ} (hg : Continuous g)
    (h : ∀ a, Tendsto (fun z : ι × ℂ => F z.1 z.2) (l ×ˢ 𝓝 a) (𝓝 (g a))) : TendstoLocallyUniformlyOn F g l univ := by
  rw [Metric.tendstoLocallyUniformlyOn_iff]
  intro ε hε a _
  obtain ⟨p1, hp1, p2, hp2, h2⟩ := eventually_prod_iff.1 (Metric.tendsto_nhds.1 (h a) (ε / 2) (half_pos hε))
  refine ⟨{x | p2 x} ∩ {x | dist (g x) (g a) < ε / 2}, mem_nhdsWithin_of_mem_nhds (inter_mem hp2 (Metric.tendsto_nhds.1 (hg.tendsto a) _ (half_pos hε))),
    hp1.mono fun n hn x hx => ?_⟩
  have h3 : dist (F n x) (g a) < ε / 2 := h2 hn hx.1
  have h4 : dist (g x) (g a) < ε / 2 := hx.2
  have := dist_triangle_right (g x) (F n x) (g a)
  linarith

section one
variable {c : ℂ} {p : ℕ} [NeZero p]

/-- **The entire function `(f^p(z) - z) Q(z) (μ - (f^p)'(z))`**: the poles of `Q` cancel. -/
lemma exists_H (B : Cycle c p) : ∃ H : ℂ → ℂ, Differentiable ℂ H ∧
    ∀ z ∉ pts B, H z = ((f c)^[p] z - z) * B.Q z * (B.mult - deriv (f c)^[p] z) := by
  have hd : Differentiable ℂ (f c)^[p] := (Quad.differentiable_f c).iterate p
  have hdd : Differentiable ℂ (deriv (f c)^[p]) := (hd.contDiff (n := 2)).differentiable_deriv_two
  have hF : Differentiable ℂ fun z => (f c)^[p] z - z := hd.sub differentiable_id
  have hE : Differentiable ℂ fun z => B.mult - deriv (f c)^[p] z := (differentiable_const _).sub hdd
  refine entire_ext (S := pts B) (pts_finite B).isClosed (F := fun z => ((f c)^[p] z - z) * B.Q z * (B.mult - deriv (f c)^[p] z)) (fun z hz =>
    (((hF z).mul (differentiableAt_Q B hz)).mul (hE z)).differentiableWithinAt) ?_
  rintro b ⟨i, rfl⟩
  have an : ∀ {g : ℂ → ℂ}, Differentiable ℂ g → AnalyticAt ℂ (dslope g (B.b i)) (B.b i) := fun hg =>
    Differentiable.analyticAt (differentiableOn_univ.1 ((Complex.differentiableOn_dslope univ_mem).2 hg.differentiableOn)) _
  set R : ℂ → ℂ := fun z => ∑ k ∈ Finset.univ.erase i, (1 / (z - B.b k) ^ 2 + B.a k / (z - B.b k))
  have hR : AnalyticAt ℂ R (B.b i) := by
    refine Finset.analyticAt_fun_sum (f := fun k z => 1 / (z - B.b k) ^ 2 + B.a k / (z - B.b k)) _ fun k hk => ?_
    have h1 : B.b i - B.b k ≠ 0 := sub_ne_zero.2 fun h => (Finset.ne_of_mem_erase hk) (B.inj h).symm
    have h2 : AnalyticAt ℂ (fun z => z - B.b k) (B.b i) := by fun_prop
    have h3 : AnalyticAt ℂ (fun z => 1 / (z - B.b k) ^ 2) (B.b i) := AnalyticAt.fun_div analyticAt_const (h2.fun_pow 2) (pow_ne_zero 2 h1)
    have h4 : AnalyticAt ℂ (fun z => B.a k / (z - B.b k)) (B.b i) := AnalyticAt.fun_div analyticAt_const h2 h1
    exact h3.fun_add h4
  refine ⟨fun z => dslope (fun z => (f c)^[p] z - z) (B.b i) z * (1 + B.a i * (z - B.b i) + (z - B.b i) ^ 2 * R z) *
    dslope (fun z => B.mult - deriv (f c)^[p] z) (B.b i) z, ?_, ?_⟩
  · have h2 : AnalyticAt ℂ (fun z => 1 + B.a i * (z - B.b i) + (z - B.b i) ^ 2 * R z) (B.b i) := by fun_prop
    exact ((an hF).fun_mul h2).fun_mul (an hE)
  · have hfin : (pts B \ {B.b i}).Finite := (pts_finite B).subset sdiff_subset
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (hfin.isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl)] with z hz hz2
    have hz : z ≠ B.b i := hz
    have hz0 := sub_ne_zero.2 hz
    refine ⟨fun h => hz2 ⟨h, hz⟩, ?_⟩
    have e1 := sub_smul_dslope (fun z => (f c)^[p] z - z) (B.b i) z
    have e2 := sub_smul_dslope (fun z => B.mult - deriv (f c)^[p] z) (B.b i) z
    simp only [B.iterate_period, sub_self, sub_zero, smul_eq_mul, (B.hasDerivAt_return i).deriv] at e1 e2
    have e3 : B.Q z = 1 / (z - B.b i) ^ 2 + B.a i / (z - B.b i) + R z := by
      rw [Cycle.Q, ← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    show ((f c)^[p] z - z) * B.Q z * (B.mult - deriv (f c)^[p] z) = _
    rw [← e1, ← e2, e3]
    field_simp

lemma sum_shift_zero {p : ℕ} (g : ℕ → ℂ) (hg : ∀ k, g (k + p) = g k) (j : ℕ) :
    ∑ k ∈ Finset.range p, (g (k + j) - g k) = 0 := by
  rw [Finset.sum_sub_distrib, sub_eq_zero]
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [← ih]
    have h1 := Finset.sum_range_succ (fun k => g (k + j)) p
    have h2 := Finset.sum_range_succ' (fun k => g (k + j)) p
    have h3 : g (p + j) = g (0 + j) := by rw [zero_add, add_comm]; exact hg j
    rw [h2, h3] at h1
    have h4 := add_right_cancel h1
    rw [← h4]
    exact Finset.sum_congr rfl fun k _ => by congr 1; ring

/-- the function `H` in the coordinate `Ψ_k` -/
lemma H_coord {B : Cycle c p} {j : ℕ} (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hj : ell B j ≠ 0) (k : ℕ) {H : ℂ → ℂ}
    (hH : ∀ z ∉ pts B, H z = ((f c)^[p] z - z) * B.Q z * (B.mult - deriv (f c)^[p] z)) {x : ℂ} (hx : Psi B j k x ∉ pts B) :
    lm B j k * H (Psi B j k x) / (B.mult - 1) ^ 2 =
      (Gk B j k x - x) / (B.mult - 1) * Pk B j k x * (1 - deriv (fun x => (Gk B j k x - x) / (B.mult - 1)) x) := by
  have hl := lm_ne B h0 hj k
  have hδ := sub_ne_zero.2 h1
  have e1 : (f c)^[p] (Psi B j k x) - Psi B j k x = lm B j k * (Gk B j k x - x) := by
    have h2 := Psi_PsiI B h0 hj k ((f c)^[p] (Psi B j k x))
    rw [← h2]
    simp only [Gk, Psi]; ring
  have hPsi : HasDerivAt (Psi B j k) (lm B j k) x := by
    have := ((hasDerivAt_id' x).const_mul (lm B j k)).const_add (pt B k)
    rwa [mul_one] at this
  have hG : HasDerivAt (Gk B j k) (deriv (f c)^[p] (Psi B j k x)) x := by
    have h2 : HasDerivAt (fun x => (f c)^[p] (Psi B j k x)) (deriv (f c)^[p] (Psi B j k x) * lm B j k) x :=
      HasDerivAt.comp x (((Quad.differentiable_f c).iterate p) _).hasDerivAt hPsi
    have h3 := (h2.sub_const (pt B k)).div_const (lm B j k)
    rwa [mul_div_cancel_right₀ _ hl] at h3
  have e2 : deriv (fun x => (Gk B j k x - x) / (B.mult - 1)) x = (deriv (f c)^[p] (Psi B j k x) - 1) / (B.mult - 1) :=
    ((hG.fun_sub (hasDerivAt_id' x)).div_const _).deriv
  rw [hH _ hx, e1, e2, Pk]
  field_simp
  ring

lemma differentiable_Gk (B : Cycle c p) (j k : ℕ) : Differentiable ℂ (Gk B j k) := by
  have h1 : Differentiable ℂ fun x => (f c)^[p] (Psi B j k x) := ((Quad.differentiable_f c).iterate p).comp (differentiable_Psi B k)
  exact (h1.sub_const _).div_const _

end one

variable {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ} {𝒰 : Ultrafilter ℕ} {S : Set ℂ}
  {η : ℂ → ℂ} {C₀ : ℝ} {v Q : ℂ → ℂ}

/-- on a compact set disjoint from the limit of the marks there are eventually no marks -/
lemma Stat.off_marks (H : Stat 𝒰 B j ZZ η C₀) {k : ℕ → ℕ} (hk : ∀ n, k n < p n) {a : ℂ} (ha : ‖a‖ = 3 / 2) :
    ∀ᶠ z in (𝒰 : Filter ℕ) ×ˢ 𝓝 a, Psi (B z.1) (j z.1) (k z.1) z.2 ∉ pts (B z.1) := by
  have h1 := (H.partC.conv 2 (1 / 8) (by norm_num)).prod_mk (ball_mem_nhds a (show (0 : ℝ) < 1 / 8 by norm_num))
  filter_upwards [h1] with z hz hmem
  obtain ⟨h2, h3⟩ := hz
  have h3 : ‖z.2 - a‖ < 1 / 8 := by rwa [← dist_eq_norm]
  have h4 := norm_sub_norm_le z.2 a
  have h5 := norm_sub_norm_le a z.2
  rw [norm_sub_rev] at h5
  obtain ⟨y, ⟨m, rfl⟩, hy⟩ := (h2 (k z.1) (hk z.1)).1 z.2 ⟨_, hmem, PsiI_Psi (B z.1) (H.m0 z.1) (H.ell_ne z.1) (k z.1) z.2⟩ (by linarith)
  have h6 := norm_sub_norm_le z.2 (m : ℂ)
  have h7 := norm_sub_norm_le (m : ℂ) z.2
  rw [norm_sub_rev] at h7
  have hy : ‖z.2 - (m : ℂ)‖ ≤ 1 / 8 := hy
  have h8 : ‖(m : ℂ)‖ = ((|m| : ℤ) : ℝ) := by rw [Complex.norm_intCast]; push_cast; rfl
  have h9 : (1 : ℝ) < ((|m| : ℤ) : ℝ) := by rw [← h8]; linarith
  have h10 : ((|m| : ℤ) : ℝ) < 2 := by rw [← h8]; linarith
  have h11 : (1 : ℤ) < |m| := by exact_mod_cast h9
  have h12 : |m| < 2 := by exact_mod_cast h10
  omega

/-- **The increments of the primitive.** -/
lemma Disp.increment (H : Stat 𝒰 B j ZZ η C₀) (D : Disp 𝒰 B j ZZ v Q) (hvQ : ∀ x ∉ ZZ, v x ^ 2 * Q x = 1) {κ : ℂ} (hκ : κ ≠ 0)
    (hκv : ∀ x, 1 - deriv v x = κ * v x) {h P : ℕ → ℂ → ℂ} (hd : ∀ n, Differentiable ℂ (h n))
    (hh : ∀ n, ∀ z ∉ pts (B n), h n z = ((f (c n))^[p n] z - z) * (B n).Q z * ((B n).mult - deriv (f (c n))^[p n] z))
    (hP : ∀ n z, HasDerivAt (P n) (h n z) z) {k : ℕ → ℕ} (hk : ∀ n, k n < p n) :
    ∀ᶠ n in 𝒰, ‖(P n (pt (B n) (k n + j n)) - P n (pt (B n) (k n))) / ((B n).mult - 1) ^ 2 - κ‖ ≤ ‖κ‖ / 2 := by
  have hκ0 := norm_pos_iff.2 hκ
  set U : ℕ → ℂ → ℂ := fun n x => lm (B n) (j n) (k n) * h n (Psi (B n) (j n) (k n) x) / ((B n).mult - 1) ^ 2
  set V : ℕ → ℂ → ℂ := fun n x => (Gk (B n) (j n) (k n) x - x) / ((B n).mult - 1)
  have hV := fun a => D.at_k H (fun n => (hk n).le) a
  have hVd : ∀ n, Differentiable ℂ (V n) := fun n => ((differentiable_Gk _ _ _).sub differentiable_id).div_const _
  have hV' : ∀ a, Tendsto (fun z : ℕ × ℂ => deriv (V z.1) z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 (deriv v a)) := fun a =>
    tlu_tendsto isOpen_univ ((tlu_of_tendsto (F := V) D.dv.continuous hV).deriv (Eventually.of_forall fun n => (hVd n).differentiableOn) isOpen_univ)
      (D.dv.differentiableOn.deriv isOpen_univ).continuousOn (mem_univ a)
  have hUd : ∀ n, Differentiable ℂ (U n) := fun n => (((hd n).comp (differentiable_Psi (B n) (k n))).const_mul _).div_const _
  have hU : ∀ a ∈ sphere (0 : ℂ) (3 / 2), Tendsto (fun z : ℕ × ℂ => U z.1 z.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 a) (𝓝 κ) := fun a ha => by
    rw [mem_sphere_zero_iff_norm] at ha
    have haZ : a ∉ ZZ := by
      rintro ⟨m, rfl⟩
      have h1 : ‖(m : ℂ)‖ = 3 / 2 := ha
      rw [Complex.norm_intCast, ← Int.cast_abs] at h1
      have h2 : ((2 * |m| : ℤ) : ℝ) = (3 : ℤ) := by push_cast; push_cast at h1; linarith
      have h3 : 2 * |m| = 3 := by exact_mod_cast h2
      omega
    have h1 := ((hV a).mul (D.Pk_lim H (fun n => (hk n).le) haZ)).mul ((hV' a).const_sub 1)
    have h2 : v a * Q a * (1 - deriv v a) = κ := by rw [hκv]; linear_combination κ * hvQ a haZ
    rw [h2] at h1
    refine h1.congr' ?_
    filter_upwards [H.off_marks hk ha] with z hz
    exact (H_coord (H.m0 z.1) (H.m1 z.1) (H.ell_ne z.1) (k z.1) (hh z.1) hz).symm
  filter_upwards [uniform_of_compact (isCompact_sphere 0 (3 / 2)) hU (show 0 < ‖κ‖ / 4 by positivity), H.good 1 (1 / 8) (by norm_num)] with n h1 h2
  have h3 : ∀ x ∈ closedBall (0 : ℂ) (3 / 2), ‖U n x - κ‖ ≤ ‖κ‖ / 4 := fun x hx => by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le (f := fun x => U n x - κ) (U := ball 0 (3 / 2)) isBounded_ball
      ((hUd n).sub_const κ).diffContOnCl (fun y hy => h1 y ?_) ?_
    · rwa [frontier_ball _ (by norm_num)] at hy
    · rwa [closure_ball _ (by norm_num)]
  set e := PsiI (B n) (j n) (k n) (pt (B n) (k n + j n))
  have he : ‖e - 1‖ ≤ 1 / 8 := by
    have h4 := h2.T_near (k n) (hk n).le 1 (by simp)
    rw [TT, Psi_one, iter_pt, add_comm (j n)] at h4
    exact h4
  have he2 : ‖e‖ ≤ 9 / 8 := by
    have := norm_sub_norm_le e 1
    rw [norm_one] at this; linarith
  have hg : ∀ x, HasDerivAt (fun x => P n (Psi (B n) (j n) (k n) x) / ((B n).mult - 1) ^ 2 - κ * x) (U n x - κ) x := fun x => by
    have hPsi : HasDerivAt (Psi (B n) (j n) (k n)) (lm (B n) (j n) (k n)) x := by
      have := ((hasDerivAt_id' x).const_mul (lm (B n) (j n) (k n))).const_add (pt (B n) (k n))
      rwa [mul_one] at this
    have h5 : HasDerivAt (fun x => P n (Psi (B n) (j n) (k n) x)) (h n (Psi (B n) (j n) (k n) x) * lm (B n) (j n) (k n)) x :=
      HasDerivAt.comp x (hP n _) hPsi
    refine ((h5.div_const (((B n).mult - 1) ^ 2)).fun_sub ((hasDerivAt_id' x).const_mul κ)).congr_deriv ?_
    simp only [U]; rw [mul_one, mul_comm (h n _)]
  have h6 := (convex_closedBall (0 : ℂ) (3 / 2)).norm_image_sub_le_of_norm_hasDerivWithin_le (fun x hx => (hg x).hasDerivWithinAt) h3
    (mem_closedBall_self (by norm_num)) (show e ∈ closedBall (0 : ℂ) (3 / 2) by rw [mem_closedBall_zero_iff]; linarith)
  rw [Psi_PsiI (B n) (H.m0 n) (H.ell_ne n), Psi_zero, sub_zero, mul_zero, sub_zero] at h6
  have h7 : (P n (pt (B n) (k n + j n)) - P n (pt (B n) (k n))) / ((B n).mult - 1) ^ 2 - κ =
      (P n (pt (B n) (k n + j n)) / ((B n).mult - 1) ^ 2 - κ * e - P n (pt (B n) (k n)) / ((B n).mult - 1) ^ 2) + κ * (e - 1) := by ring
  rw [h7]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul]
  have h8 : ‖κ‖ / 4 * ‖e‖ ≤ ‖κ‖ / 4 * (9 / 8) := by gcongr
  have h9 : ‖κ‖ * ‖e - 1‖ ≤ ‖κ‖ * (1 / 8) := by gcongr
  linarith

/-- **The end of the proof of Proposition A.3**: the situation `Stat` is impossible. -/
theorem Stat.false (H : Stat 𝒰 B j S η C₀) : False := by
  classical
  obtain ⟨v, Q, D⟩ := exists_disp H
  obtain ⟨hS, hvQ, κ, hκ, hκv⟩ := D.final H
  subst hS
  have hκ0 := norm_pos_iff.2 hκ
  choose h hd hh using fun n => exists_H (B n)
  choose P hP using fun n => (hd n).isExactOn_univ
  have hP : ∀ n z, HasDerivAt (P n) (h n z) z := fun n z => hP n z (mem_univ z)
  set W : ℕ → ℕ → ℂ := fun n k => (P n (pt (B n) (k + j n)) - P n (pt (B n) k)) / ((B n).mult - 1) ^ 2
  have key : ∀ᶠ n in 𝒰, ∀ k < p n, ‖W n k - κ‖ ≤ ‖κ‖ / 2 := by
    by_contra hne
    rw [← Ultrafilter.eventually_not] at hne
    set k : ℕ → ℕ := fun n => if h : ∃ k < p n, ¬ ‖W n k - κ‖ ≤ ‖κ‖ / 2 then h.choose else 0
    have hk : ∀ n, k n < p n := fun n => by
      simp only [k]
      split_ifs with h1
      · exact h1.choose_spec.1
      · exact Nat.pos_of_ne_zero (NeZero.ne _)
    obtain ⟨n, h1, h2⟩ := (hne.and (D.increment H hvQ hκ hκv hd hh hP hk)).exists
    push Not at h1
    have h3 : ∃ k < p n, ¬ ‖W n k - κ‖ ≤ ‖κ‖ / 2 := by obtain ⟨k, a, b⟩ := h1; exact ⟨k, a, not_le.2 b⟩
    have h4 : k n = h3.choose := by simp only [k]; rw [dite_eq_left h3]
    have h5 := h3.choose_spec.2
    rw [← h4] at h5
    exact h5 h2
  obtain ⟨n, hn⟩ := key.exists
  have h1 : ∑ k ∈ Finset.range (p n), W n k = 0 := by
    have h2 := sum_shift_zero (p := p n) (fun k => P n (pt (B n) k)) (fun k => by rw [pt_add_p]) (j n)
    simp only [W]
    rw [← Finset.sum_div, h2, zero_div]
  have h2 : ‖∑ k ∈ Finset.range (p n), (W n k - κ)‖ ≤ p n * (‖κ‖ / 2) := by
    refine (norm_sum_le_of_le _ fun k hk => hn k (Finset.mem_range.1 hk)).trans (le_of_eq ?_)
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  rw [Finset.sum_sub_distrib, h1, Finset.sum_const, Finset.card_range, zero_sub, norm_neg, nsmul_eq_mul, norm_mul, Complex.norm_natCast] at h2
  have h3 : (0 : ℝ) < p n := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne (p n))
  nlinarith

end stepF

end MLC.Ident
