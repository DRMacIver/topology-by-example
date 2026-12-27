/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Normalisation

@[expose] public section

/-! # PropositionA3, Displacement

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section disp
variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ} {M : ℕ → ℝ} {q : ℂ → ℂ}

lemma norm_one_add_le (z : ℂ) : ‖1 + z‖ ≤ 1 + z.re + ‖z‖ ^ 2 := by
  have h1 : ‖1 + z‖ ^ 2 = 1 + 2 * z.re + ‖z‖ ^ 2 := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.normSq_apply]
    simp only [add_re, one_re, add_im, one_im]; ring
  have h2 : z.re ^ 2 ≤ ‖z‖ ^ 2 := by
    rw [← sq_abs]; gcongr; exact abs_re_le_norm z
  refine abs_le_of_sq_le_sq' (by nlinarith [sq_nonneg (z.re + ‖z‖ ^ 2)]) (by nlinarith [sq_nonneg (z.re + 1)]) |>.2

/-- the displacement of the return -/
noncomputable def uu {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : ℂ := GG B j x - x

/-- `G^* Ψ^* Q / Ψ^* Q - 1` -/
noncomputable def xi {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : ℂ :=
  PP B j (GG B j x) * deriv (GG B j) x ^ 2 / PP B j x - 1

lemma differentiable_uu {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) : Differentiable ℂ (uu B j) :=
  (differentiable_GG B).sub differentiable_id

lemma deriv_uu {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : deriv (uu B j) x = deriv (GG B j) x - 1 :=
  ((differentiable_GG B x).hasDerivAt.sub (hasDerivAt_id' x)).deriv

/-- `u` and `u'` are small on large disks -/
lemma Stat.small (H : Stat 𝒰 B j S η C₀) (r : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in 𝒰, ∀ x : ℂ, ‖x‖ ≤ r → ‖uu (B n) (j n) x‖ ≤ ε ∧ ‖deriv (uu (B n) (j n)) x‖ ≤ ε := by
  filter_upwards [H.good (r + 1) ε hε] with n g x hx
  refine ⟨g.G_near x (by linarith), ?_⟩
  have := norm_deriv_le_of_forall_mem_sphere_norm_le (c := x) (f := uu (B n) (j n)) (C := ε) one_pos
    ((differentiable_uu _ _).diffContOnCl) fun z hz => g.G_near z (by
      rw [mem_sphere, dist_eq_norm] at hz
      have := norm_sub_norm_le z x; linarith)
  simpa using this

/-- Uniform data near a point that is not in `S` and not a zero of `q`. -/
structure Loc (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (S : Set ℂ) (M : ℕ → ℝ) (q : ℂ → ℂ) (x₀ : ℂ)
    (s m Lam : ℝ) : Prop where
  s_pos : 0 < s
  m_pos : 0 < m
  Lam_nonneg : 0 ≤ Lam
  sLam : s * Lam ≤ 1 / 20
  sub : closedBall x₀ (10 * s) ⊆ Sᶜ ∩ {x | q x ≠ 0}
  dist : ∃ d > 0, ∀ x ∈ ball x₀ (10 * s), ∀ a ∈ S, d ≤ ‖x - a‖
  low : ∀ᶠ n in 𝒰, ∀ x ∈ ball x₀ (10 * s), x ∉ marks (B n) (j n) 0 ∧ m * M n ≤ ‖PP (B n) (j n) x‖
  lip : ∀ᶠ n in 𝒰, ∀ x ∈ ball x₀ (10 * s), ∀ y ∈ ball x₀ (10 * s),
    ‖PP (B n) (j n) y / PP (B n) (j n) x - 1‖ ≤ Lam * ‖y - x‖

lemma exists_loc (H : Stat 𝒰 B j S η C₀) (L : Nrm 𝒰 B j S M q) {x₀ : ℂ} (hx₀ : x₀ ∉ S) (hq : q x₀ ≠ 0) :
    ∃ s m Lam, Loc 𝒰 B j S M q x₀ s m Lam := by
  have hSo : IsOpen Sᶜ := H.partC.closed.isOpen_compl
  have hqc : ContinuousOn q Sᶜ := L.diff.continuousOn
  set m := ‖q x₀‖ / 4 with hm
  have hm0 : 0 < m := by have := norm_pos_iff.2 hq; positivity
  have hnh : {x | x ∈ Sᶜ ∧ 2 * m < ‖q x‖ ∧ ‖q x‖ < 8 * m} ∈ 𝓝 x₀ := by
    have h1 := (hqc.continuousAt (hSo.mem_nhds hx₀)).norm
    have hq0 := norm_pos_iff.2 hq
    filter_upwards [hSo.mem_nhds hx₀, h1.eventually (lt_mem_nhds (show 2 * m < ‖q x₀‖ by rw [hm]; linarith)),
      h1.eventually (gt_mem_nhds (show ‖q x₀‖ < 8 * m by rw [hm]; linarith))] with x h2 h3 h4
    exact ⟨h2, h3, h4⟩
  obtain ⟨R', hR', hsub'⟩ := Metric.mem_nhds_iff.1 hnh
  set R := R' / 4 with hR
  have hR0 : 0 < R := by positivity
  have hsub : ∀ x ∈ closedBall x₀ (3 * R), x ∈ Sᶜ ∧ 2 * m < ‖q x‖ ∧ ‖q x‖ < 8 * m := fun x hx =>
    hsub' (closedBall_subset_ball (by rw [hR]; linarith) hx)
  have hball : ball x₀ (2 * R) ⊆ closedBall 0 (‖x₀‖ + 2 * R) := fun x hx => by
    rw [mem_ball, dist_eq_norm] at hx; rw [mem_closedBall_zero_iff]
    have := norm_sub_norm_le x x₀; linarith
  have hdist : ∀ x ∈ ball x₀ (2 * R), ∀ a ∈ S, R ≤ ‖x - a‖ := by
    intro x hx a ha
    by_contra hlt
    push Not at hlt
    rw [mem_ball, dist_eq_norm] at hx
    refine (hsub a ?_).1 ha
    rw [mem_closedBall, dist_eq_norm]
    have := norm_sub_le_norm_sub_add_norm_sub a x x₀
    rw [norm_sub_rev a x] at this; linarith
  have hfar := H.far hR0 hball hdist
  have hcpt := (tendstoLocallyUniformlyOn_iff_forall_isCompact hSo).1 L.conv (closedBall x₀ (2 * R))
    (fun x hx => (hsub x (closedBall_subset_closedBall (by linarith) hx)).1) (isCompact_closedBall _ _)
  have hMn : ∀ n, ‖(M n : ℂ)‖ = M n := fun n => by
    rw [Complex.norm_real, Real.norm_of_nonneg (zero_le_one.trans (L.one_le n))]
  have hest : ∀ᶠ n in 𝒰, ∀ x ∈ ball x₀ (2 * R), m ≤ ‖PP (B n) (j n) x / M n‖ ∧ ‖PP (B n) (j n) x / M n‖ ≤ 9 * m := by
    filter_upwards [Metric.tendstoUniformlyOn_iff.1 hcpt m hm0] with n hn x hx
    have h1 := hn x (ball_subset_closedBall hx)
    rw [dist_eq_norm] at h1
    have h2 := hsub x (closedBall_subset_closedBall (by linarith) (ball_subset_closedBall hx))
    have h3 := norm_sub_norm_le (q x) (PP (B n) (j n) x / M n)
    have h4 := norm_sub_norm_le (PP (B n) (j n) x / M n) (q x)
    rw [norm_sub_rev] at h4
    constructor <;> linarith [h2.2.1, h2.2.2]
  set Lam := 18 / R with hLam
  have hLam0 : 0 < Lam := by positivity
  set s := min (R / 20) (1 / (20 * Lam)) with hs
  have hs0 : 0 < s := by positivity
  have hsR : 10 * s ≤ R / 2 := by have := min_le_left (R / 20) (1 / (20 * Lam)); linarith
  have hsub2 : ball x₀ (10 * s) ⊆ ball x₀ (2 * R) := ball_subset_ball (by linarith)
  refine ⟨s, m, Lam, hs0, hm0, hLam0.le, ?_, fun x hx => ?_, ⟨R, hR0, fun x hx => hdist x (hsub2 hx)⟩, ?_, ?_⟩
  · calc s * Lam ≤ 1 / (20 * Lam) * Lam := by gcongr; exact min_le_right _ _
      _ = 1 / 20 := by field_simp
  · have := hsub x (closedBall_subset_closedBall (by linarith) hx)
    exact ⟨this.1, norm_pos_iff.1 (by linarith [this.2.1])⟩
  · filter_upwards [hest, hfar] with n h1 h2 x hx
    refine ⟨fun h => ?_, ?_⟩
    · have := h2 x (hsub2 hx) x h
      rw [sub_self, norm_zero] at this; linarith
    · have := (h1 x (hsub2 hx)).1
      rwa [norm_div, hMn, le_div_iff₀ (one_pos.trans_le (L.one_le n))] at this
  · filter_upwards [hest, hfar] with n h1 h2 x hx y hy
    have hMp : (M n : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (one_pos.trans_le (L.one_le n)).ne'
    have hxb : ball x R ⊆ ball x₀ (2 * R) := fun z hz => by
      rw [mem_ball, dist_eq_norm] at hz hx ⊢
      have := norm_sub_le_norm_sub_add_norm_sub z x x₀; linarith
    have hdif : DifferentiableOn ℂ (fun x => PP (B n) (j n) x / M n) (ball x R) := fun z hz =>
      ((PP_differentiableAt (H.ell_ne n) fun h => by
        have := h2 z (hxb hz) z h; rw [sub_self, norm_zero] at this; linarith).div_const _).differentiableWithinAt
    have hyx : y ∈ ball x R := by
      rw [mem_ball, dist_eq_norm] at hx hy ⊢
      have := norm_sub_le_norm_sub_add_norm_sub y x₀ x; rw [norm_sub_rev x₀ x] at this; linarith
    have h3 := Near.osc hdif (fun w hw => (h1 w (hxb hw)).2) hyx
    have h4 := (h1 x (hsub2 hx)).1
    have hP : PP (B n) (j n) x ≠ 0 := fun h => by rw [h, zero_div, norm_zero] at h4; linarith
    have e : PP (B n) (j n) y / PP (B n) (j n) x - 1 =
        (PP (B n) (j n) y / M n - PP (B n) (j n) x / M n) / (PP (B n) (j n) x / M n) := by field_simp
    rw [e, norm_div, div_le_iff₀ (by linarith)]
    refine h3.trans ?_
    calc 2 * (9 * m) / R * ‖y - x‖ = Lam * ‖y - x‖ * m := by rw [hLam]; ring
      _ ≤ _ := by gcongr

/-- the equation for `u'`, with its errors -/
lemma eq_uu {ρ u' ξ : ℂ} {a : ℝ} (h : ρ * (1 + u') ^ 2 = 1 + ξ) (hρ : ‖ρ - 1‖ ≤ a) (hu : ‖u'‖ ≤ 1 / 4) :
    ‖u'‖ ≤ ‖ξ‖ + 2 * a ∧ ‖ξ‖ ≤ 3 * ‖u'‖ + 2 * a := by
  have ha : 0 ≤ a := (norm_nonneg _).trans hρ
  have h1 : ‖(ρ - 1) * (1 + u') ^ 2‖ ≤ a * (5 / 4) ^ 2 := by
    rw [norm_mul, norm_pow]
    have : ‖1 + u'‖ ≤ 5 / 4 := (norm_add_le _ _).trans (by rw [norm_one]; linarith)
    gcongr
  have h2 : ‖u' ^ 2‖ ≤ 1 / 4 * ‖u'‖ := by rw [norm_pow]; nlinarith [norm_nonneg u']
  constructor
  · have e : 2 * u' = ξ - u' ^ 2 - (ρ - 1) * (1 + u') ^ 2 := by linear_combination h
    have h3 : ‖2 * u'‖ ≤ ‖ξ‖ + ‖u' ^ 2‖ + ‖(ρ - 1) * (1 + u') ^ 2‖ := by
      rw [e]; exact (norm_sub_le _ _).trans (add_le_add (norm_sub_le _ _) le_rfl)
    rw [norm_mul, Complex.norm_ofNat] at h3
    linarith [norm_nonneg u', norm_nonneg ξ]
  · have e : ξ = 2 * u' + u' ^ 2 + (ρ - 1) * (1 + u') ^ 2 := by linear_combination -h
    have h3 : ‖ξ‖ ≤ ‖2 * u'‖ + ‖u' ^ 2‖ + ‖(ρ - 1) * (1 + u') ^ 2‖ := by
      rw [e]; exact (norm_add_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
    rw [norm_mul, Complex.norm_ofNat] at h3
    linarith [norm_nonneg u']

/-- `u = O(σ)` near `x`, uniformly along the sequence -/
def OO (𝒰 : Ultrafilter ℕ) (σ : ℕ → ℝ) (u : ℕ → ℂ → ℂ) (x : ℂ) : Prop :=
  ∃ r > 0, ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ n in 𝒰, ∀ y ∈ ball x r, ‖u n y‖ ≤ C * σ n

lemma isOpen_OO (σ : ℕ → ℝ) (u : ℕ → ℂ → ℂ) : IsOpen {x | OO 𝒰 σ u x} := by
  rw [Metric.isOpen_iff]
  rintro x ⟨r, hr, C, hC, h⟩
  refine ⟨r / 2, by positivity, fun y hy => ⟨r / 2, by positivity, C, hC, h.mono fun n hn z hz => hn z ?_⟩⟩
  rw [mem_ball, dist_eq_norm] at *
  have := norm_sub_le_norm_sub_add_norm_sub z y x; linarith

/-- on a compact set the bound is uniform -/
lemma OO.compact {σ : ℕ → ℝ} (hσ : ∀ n, 0 ≤ σ n) {u : ℕ → ℂ → ℂ} {K : Set ℂ} (hK : IsCompact K) (h : ∀ x ∈ K, OO 𝒰 σ u x) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ n in 𝒰, ∀ y ∈ K, ‖u n y‖ ≤ C * σ n := by
  choose! r hr C hC hrC using h
  obtain ⟨t, ht, hcov⟩ := hK.elim_nhds_subcover (fun x => ball x (r x)) fun x hx => ball_mem_nhds x (hr x hx)
  refine ⟨∑ x ∈ t, C x, Finset.sum_nonneg fun x hx => hC x (ht x hx), ?_⟩
  filter_upwards [(Filter.eventually_all_finset t).2 fun x hx => hrC x (ht x hx)] with n hn y hy
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (hcov hy)
  refine (hn x hx y hxy).trans ?_
  have := hσ n
  gcongr
  exact Finset.single_le_sum (f := C) (fun x hx => hC x (ht x hx)) hx

lemma xi_eq {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) :
    PP B j (GG B j x) / PP B j x * (1 + deriv (uu B j) x) ^ 2 = 1 + xi B j x := by
  rw [xi, deriv_uu]; ring

/-- the quantities near `x₀` are under control -/
lemma Loc.basic (H : Stat 𝒰 B j S η C₀) {x₀ : ℂ} {s m Lam : ℝ} (D : Loc 𝒰 B j S M q x₀ s m Lam) (hM : ∀ n, 1 ≤ M n) :
    ∀ᶠ n in 𝒰, ∀ x ∈ ball x₀ (9 * s), GG (B n) (j n) x ∈ ball x₀ (10 * s) ∧ PP (B n) (j n) x ≠ 0 ∧
      DifferentiableAt ℂ (xi (B n) (j n)) x ∧ ‖deriv (uu (B n) (j n)) x‖ ≤ 1 / 20 ∧
      ‖PP (B n) (j n) (GG (B n) (j n) x) / PP (B n) (j n) x - 1‖ ≤ Lam * ‖uu (B n) (j n) x‖ ∧ ‖xi (B n) (j n) x‖ ≤ 1 / 4 := by
  have hs := D.s_pos
  set ε := min s (1 / 20)
  have hε : 0 < ε := by positivity
  filter_upwards [H.small (‖x₀‖ + 9 * s) hε, D.low, D.lip] with n h1 h2 h3 x hx
  have hxn : ‖x‖ ≤ ‖x₀‖ + 9 * s := by
    rw [mem_ball, dist_eq_norm] at hx; have := norm_sub_norm_le x x₀; linarith
  obtain ⟨h4, h5⟩ := h1 x hxn
  have hu1 : ‖uu (B n) (j n) x‖ ≤ s := h4.trans (min_le_left _ _)
  have hx10 : x ∈ ball x₀ (10 * s) := ball_subset_ball (by linarith) hx
  have hGm : GG (B n) (j n) x ∈ ball x₀ (10 * s) := by
    rw [mem_ball, dist_eq_norm] at hx ⊢
    have := norm_sub_le_norm_sub_add_norm_sub (GG (B n) (j n) x) x x₀
    have h6 : ‖GG (B n) (j n) x - x‖ ≤ s := hu1
    linarith
  have hP : PP (B n) (j n) x ≠ 0 := fun h => by
    have := (h2 x hx10).2; rw [h, norm_zero] at this
    have := mul_pos D.m_pos (one_pos.trans_le (hM n)); linarith
  have h7 : ‖PP (B n) (j n) (GG (B n) (j n) x) / PP (B n) (j n) x - 1‖ ≤ Lam * ‖uu (B n) (j n) x‖ := h3 x hx10 _ hGm
  have h8 : ‖deriv (uu (B n) (j n)) x‖ ≤ 1 / 20 := h5.trans (min_le_right _ _)
  refine ⟨hGm, hP, ?_, h8, h7, ?_⟩
  · have d1 := PP_differentiableAt (H.ell_ne n) (h2 x hx10).1
    have d2 := PP_differentiableAt (H.ell_ne n) (h2 _ hGm).1
    have d3 : DifferentiableAt ℂ (deriv (GG (B n) (j n))) x :=
      ((differentiable_GG (B n) (j := j n)).contDiff (n := 2)).differentiable_deriv_two x
    exact (((DifferentiableAt.comp x d2 (differentiable_GG (B n) x)).mul (d3.pow 2)).div d1 hP).sub_const 1
  · have h9 := (eq_uu (xi_eq (B n) (j n) x) h7 (h8.trans (by norm_num))).2
    have h10 : Lam * ‖uu (B n) (j n) x‖ ≤ 1 / 20 := by
      calc _ ≤ Lam * s := by have := D.Lam_nonneg; gcongr
        _ = s * Lam := mul_comm _ _
        _ ≤ _ := D.sLam
    linarith

/-- **The displacement is `O(σ)`, local step.** -/
lemma Loc.step (H : Stat 𝒰 B j S η C₀) (hM : ∀ n, 1 ≤ M n) {x₀ : ℂ} {s m Lam : ℝ} (D : Loc 𝒰 B j S M q x₀ s m Lam)
    {σ : ℕ → ℝ} (hσ : ∀ n, ‖(B n).mult - 1‖ ≤ σ n) {y : ℂ} (hy : y ∈ ball x₀ s)
    (hO : OO 𝒰 σ (fun n => uu (B n) (j n)) y) : OO 𝒰 σ (fun n => uu (B n) (j n)) x₀ := by
  have hs := D.s_pos
  have hm := D.m_pos
  have hL := D.Lam_nonneg
  have hσ0 : ∀ n, 0 ≤ σ n := fun n => (norm_nonneg _).trans (hσ n)
  obtain ⟨r, hr, C, hC, hO⟩ := hO
  obtain ⟨d, hd, hdS⟩ := D.dist
  have hy' : ‖y - x₀‖ < s := by rwa [mem_ball, dist_eq_norm] at hy
  have hsub : ∀ t ≤ 9, ball y ((t - 1) * s) ⊆ ball x₀ (t * s) := fun t _ z hz => by
    rw [mem_ball, dist_eq_norm] at hz ⊢
    have := norm_sub_le_norm_sub_add_norm_sub z y x₀; linarith
  set R := ‖x₀‖ + 10 * s
  have hR : 0 ≤ R := by positivity
  have hVr : ball x₀ (10 * s) ⊆ closedBall 0 R := fun x hx => by
    rw [mem_ball, dist_eq_norm] at hx; rw [mem_closedBall_zero_iff]
    have := norm_sub_norm_le x x₀; linarith
  set r' := r / 2
  have hr' : 0 < r' := by positivity
  set C₁ := 3 * (C / r') + 2 * (Lam * C)
  have hC1 : 0 ≤ C₁ := by positivity
  set C₂ := 6 * C₁ + cnt S R * (2 * π) / m / (2 * s) ^ 2
  have hC2 : 0 ≤ C₂ := by positivity
  refine ⟨s / 2, by positivity, 2 * C + 3 * s * C₂, by positivity, ?_⟩
  filter_upwards [hO, D.basic H hM, D.low, H.mass isOpen_ball hR hd hVr hdS] with n h1 h2 h3 ⟨G, g1, g2, g3⟩
  have hyb : ∀ t : ℝ, 0 ≤ t → t ≤ 8 → ball y (t * s) ⊆ ball x₀ (9 * s) := fun t ht ht' z hz => by
    rw [mem_ball, dist_eq_norm] at hz ⊢
    have := norm_sub_le_norm_sub_add_norm_sub z y x₀; nlinarith
  have hyy : y ∈ ball x₀ (9 * s) := by rw [mem_ball, dist_eq_norm]; linarith
  have duu := differentiable_uu (B n) (j n)
  -- at `y`
  have hu0 : ‖uu (B n) (j n) y‖ ≤ C * σ n := h1 y (mem_ball_self hr)
  have hu1 : ‖deriv (uu (B n) (j n)) y‖ ≤ C / r' * σ n := by
    have := norm_deriv_le_of_forall_mem_sphere_norm_le (c := y) (f := uu (B n) (j n)) (C := C * σ n) hr'
      duu.diffContOnCl fun z hz => h1 z (by rw [mem_sphere] at hz; rw [mem_ball, hz]; simp only [r']; linarith)
    refine this.trans (le_of_eq (by ring))
  have hxi : ‖xi (B n) (j n) y‖ ≤ C₁ * σ n := by
    obtain ⟨-, -, -, a1, a2, -⟩ := h2 y hyy
    refine (eq_uu (xi_eq (B n) (j n) y) a2 (a1.trans (by norm_num))).2.trans ?_
    have : Lam * ‖uu (B n) (j n) y‖ ≤ Lam * (C * σ n) := by gcongr
    calc _ ≤ 3 * (C / r' * σ n) + 2 * (Lam * (C * σ n)) := by linarith
      _ = _ := by ring
  -- Harnack
  have hM0 : 0 < M n := one_pos.trans_le (hM n)
  have hsub4 : ball y (2 * (2 * s)) ⊆ ball x₀ (10 * s) := fun z hz => by
    rw [mem_ball, dist_eq_norm] at hz ⊢
    have := norm_sub_le_norm_sub_add_norm_sub z y x₀; linarith
  have hH := harnack (g := xi (B n) (j n)) (x := y) (s := 2 * s) (t := cnt S R * (2 * π) / m * σ n) (by positivity)
    (fun z hz => (h2 z (hyb 6 (by norm_num) (by norm_num) (by convert hz using 2; ring))).2.2.1.differentiableWithinAt)
    (fun z hz => (h2 z (hyb 4 (by norm_num) (by norm_num) (by convert hz using 2; ring))).2.2.2.2.2)
    (G := fun z => G z / m) ((g1.mono_set hsub4).div_const m) (by have := hσ0 n; positivity) (by
      rw [MeasureTheory.integral_div, div_mul_eq_mul_div]
      gcongr
      have a1 : ∫ z in ball y (2 * (2 * s)), G z ≤ ∫ z in ball x₀ (10 * s), G z := by
        refine MeasureTheory.setIntegral_mono_set g1 ?_ (Eventually.of_forall hsub4)
        exact (MeasureTheory.ae_restrict_iff' measurableSet_ball).2 (Eventually.of_forall fun z hz => (g3 z hz).1)
      refine a1.trans (g2.trans ?_)
      calc _ = cnt S R * (2 * π) * ‖(B n).mult - 1‖ := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (hσ n) (by positivity)) (by
      intro z hz
      have hz9 := hyb 4 (by norm_num) (by norm_num) (by convert hz using 2; ring)
      obtain ⟨-, hP, -⟩ := h2 z hz9
      obtain ⟨hG0, hGz⟩ := g3 z (hsub4 hz)
      have a1 := hGz 0 (p n) (Nat.zero_le _) le_rfl
      rw [AA_zero, AA_p (H.m0 n) (H.ell_ne n)] at a1
      have a2 : PP (B n) (j n) (GG (B n) (j n) z) * deriv (GG (B n) (j n)) z ^ 2 = PP (B n) (j n) z * (1 + xi (B n) (j n) z) := by
        rw [xi]; field_simp; ring
      rw [a2, show PP (B n) (j n) z * (1 + xi (B n) (j n) z) - PP (B n) (j n) z = PP (B n) (j n) z * xi (B n) (j n) z by ring,
        norm_mul, norm_mul] at a1
      have a3 := norm_one_add_le (xi (B n) (j n) z)
      have a4 := (h3 z (hsub4 hz)).2
      have a5 : m ≤ ‖PP (B n) (j n) z‖ := le_trans (by have := hM n; nlinarith) a4
      have a6 : 0 ≤ ‖xi (B n) (j n) z‖ + 1 - ‖1 + xi (B n) (j n) z‖ := by
        have := norm_add_le 1 (xi (B n) (j n) z); rw [norm_one] at this; linarith
      rw [le_div_iff₀ hm]
      have a7 : (‖xi (B n) (j n) z‖ + 1 - ‖1 + xi (B n) (j n) z‖) * m ≤ G z := by
        calc _ ≤ (‖xi (B n) (j n) z‖ + 1 - ‖1 + xi (B n) (j n) z‖) * ‖PP (B n) (j n) z‖ := by gcongr
          _ ≤ G z := by linarith
      exact (mul_le_mul_of_nonneg_right (by linarith) hm.le).trans a7)
  have hX : ∀ z ∈ ball y (2 * s), ‖xi (B n) (j n) z‖ ≤ C₂ * σ n := fun z hz => by
    refine (hH z hz).trans ?_
    calc _ ≤ 6 * (C₁ * σ n) + cnt S R * (2 * π) / m * σ n / (2 * s) ^ 2 := by gcongr
      _ = _ := by simp only [C₂]; ring
  -- the differential equation
  obtain ⟨z₁, hz₁, hmax⟩ := (isCompact_closedBall y (3 / 2 * s)).exists_isMaxOn ⟨y, mem_closedBall_self (by positivity)⟩
    duu.continuous.norm.continuousOn
  set A := ‖uu (B n) (j n) z₁‖
  have hA : ∀ z ∈ closedBall y (3 / 2 * s), ‖uu (B n) (j n) z‖ ≤ A := fun z hz => hmax hz
  have hder : ∀ z ∈ closedBall y (3 / 2 * s), ‖deriv (uu (B n) (j n)) z‖ ≤ C₂ * σ n + 2 * (Lam * A) := fun z hz => by
    have hz2 : z ∈ ball y (2 * s) := closedBall_subset_ball (by linarith) hz
    obtain ⟨-, -, -, a1, a2, -⟩ := h2 z (hyb 2 (by norm_num) (by norm_num) hz2)
    have := (eq_uu (xi_eq (B n) (j n) z) a2 (a1.trans (by norm_num))).1
    have b1 := hX z hz2
    have b2 : Lam * ‖uu (B n) (j n) z‖ ≤ Lam * A := by gcongr; exact hA z hz
    linarith
  have hmv := (convex_closedBall y (3 / 2 * s)).norm_image_sub_le_of_norm_deriv_le (f := uu (B n) (j n))
    (fun z _ => duu z) hder (mem_closedBall_self (by positivity)) hz₁
  have hA2 : A ≤ 2 * C * σ n + 3 * s * C₂ * σ n := by
    have b1 : ‖z₁ - y‖ ≤ 3 / 2 * s := by rwa [mem_closedBall, dist_eq_norm] at hz₁
    have b2 := norm_sub_norm_le (uu (B n) (j n) z₁) (uu (B n) (j n) y)
    have b3 : 0 ≤ C₂ * σ n + 2 * (Lam * A) := by have := hσ0 n; have := norm_nonneg (uu (B n) (j n) z₁); positivity
    have b4 : (C₂ * σ n + 2 * (Lam * A)) * ‖z₁ - y‖ ≤ (C₂ * σ n + 2 * (Lam * A)) * (3 / 2 * s) := by gcongr
    have b5 : s * Lam * A ≤ 1 / 20 * A := by have := D.sLam; have := norm_nonneg (uu (B n) (j n) z₁); gcongr
    have b6 : 0 ≤ C * σ n := mul_nonneg hC (hσ0 n)
    have b7 : 0 ≤ s * C₂ * σ n := mul_nonneg (by positivity) (hσ0 n)
    have b8 : A ≤ C * σ n + (C₂ * σ n + 2 * (Lam * A)) * (3 / 2 * s) := by
      have : ‖uu (B n) (j n) z₁‖ = A := rfl
      rw [this] at b2; linarith [hmv.trans b4]
    have b9 : (C₂ * σ n + 2 * (Lam * A)) * (3 / 2 * s) = 3 / 2 * (s * C₂ * σ n) + 3 * (s * Lam * A) := by ring
    have b10 : 2 * C * σ n + 3 * s * C₂ * σ n = 2 * (C * σ n) + 3 * (s * C₂ * σ n) := by ring
    rw [b9] at b8; rw [b10]; linarith
  intro z hz
  refine (hA z ?_).trans (hA2.trans (le_of_eq (by ring)))
  rw [mem_ball, dist_eq_norm] at hz
  rw [mem_closedBall, dist_eq_norm]
  have := norm_sub_le_norm_sub_add_norm_sub z x₀ y
  rw [norm_sub_rev x₀ y] at this; linarith

end disp

end MLC.Ident
