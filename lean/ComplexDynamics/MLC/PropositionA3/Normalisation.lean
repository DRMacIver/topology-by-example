/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Statistics

@[expose] public section

/-! # PropositionA3, Normalisation

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section nrm

lemma pfr_mul {κ : Type} [Fintype κ] (e : κ → ℂ) (ω w : ℂ) (a : κ → ℂ) (x : ℂ) :
    pfr e (ω * w) (fun i => ω * a i) x = ω * pfr e w a x := by
  rw [pfr, pfr, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring

/-- `Ψ^* Q` -/
noncomputable def PP {c : ℂ} {p : ℕ} [NeZero p] (B : Cycle c p) (j : ℕ) (x : ℂ) : ℂ := B.Q (Psi B j 0 x) * ell B j ^ 2

section one
variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ}

lemma PP_eq (hj : ell B j ≠ 0) (x : ℂ) : PP B j x = pfr (fun i => PsiI B j 0 (B.b i)) 1 (fun i => ell B j * B.a i) x := by
  have h := Q_pfr B (pt B 0) hj 1 x
  simp only [one_mul] at h
  rw [PP, Psi, lm_zero, h]
  simp only [PsiI, lm_zero]

lemma range_marks : (range fun i => PsiI B j 0 (B.b i)) = marks B j 0 := by
  rw [marks, pts, ← range_comp]; rfl

lemma PP_differentiableAt (hj : ell B j ≠ 0) {x : ℂ} (hx : x ∉ marks B j 0) : DifferentiableAt ℂ (PP B j) x := by
  rw [show PP B j = fun x => pfr (fun i => PsiI B j 0 (B.b i)) 1 (fun i => ell B j * B.a i) x from funext (PP_eq hj)]
  unfold pfr
  refine DifferentiableAt.fun_sum fun i _ => diff_term _ _ _ (sub_ne_zero.2 fun h => hx ?_)
  rw [← range_marks]; exact ⟨i, h.symm⟩

lemma AA_zero (x : ℂ) : AA B (Psi B j 0) 0 x = PP B j x := by
  have : deriv (Psi B j 0) x = ell B j := by
    have h : HasDerivAt (Psi B j 0) (ell B j) x := by
      unfold Psi; rw [lm_zero]; simpa using ((hasDerivAt_id' x).const_mul (ell B j)).const_add (pt B 0)
    exact h.deriv
  simp only [AA, Function.iterate_zero, id, Function.id_comp, this, PP]

lemma AA_p (h : B.mult ≠ 0) (hj : ell B j ≠ 0) (x : ℂ) :
    AA B (Psi B j 0) p x = PP B j (GG B j x) * deriv (GG B j) x ^ 2 := by
  have e : (f c)^[p] ∘ Psi B j 0 = fun x => Psi B j 0 (GG B j x) := funext fun x => (Psi_GG B h hj x).symm
  have : deriv (fun x => Psi B j 0 (GG B j x)) x = ell B j * deriv (GG B j) x := by
    unfold Psi; rw [lm_zero]
    exact (((differentiable_GG B x).hasDerivAt.const_mul (ell B j)).const_add (pt B 0)).deriv
  simp only [AA, e, this, ← Psi_GG B h hj, PP]; ring

end one

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ}

/-- The limit (A.13) of the normalized differentials `M⁻¹ Ψ^* Q`. -/
structure Nrm (𝒰 : Ultrafilter ℕ) (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ) (S : Set ℂ) (M : ℕ → ℝ) (q : ℂ → ℂ) : Prop where
  one_le : ∀ n, 1 ≤ M n
  diff : DifferentiableOn ℂ q Sᶜ
  conv : TendstoLocallyUniformlyOn (fun n x => PP (B n) (j n) x / M n) q 𝒰 Sᶜ
  germ : ∃ h : ℂ → ℂ, AnalyticAt ℂ h 0 ∧ (∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x) ∧ ¬ ∀ᶠ x in 𝓝 (0 : ℂ), h x = 0
  growth : ∃ K : ℝ, 0 ≤ K ∧ ∀ x ∉ S, ∀ d : ℝ, 0 < d → d ≤ 1 → (∀ s ∈ S, d ≤ ‖x - s‖) → ‖q x‖ ≤ K * (1 + ‖x‖) ^ 4 / d ^ 2
  pole : ∃ h : ℂ → ℂ, AnalyticAt ℂ h 0 ∧ (∀ᶠ x in 𝓝[≠] (0 : ℂ), h x = x ^ 2 * q x) ∧
    Tendsto (fun n => 1 / (M n : ℂ)) 𝒰 (𝓝 (h 0)) ∧ Tendsto (fun n => ell (B n) (j n) * (B n).a 0 / M n) 𝒰 (𝓝 (deriv h 0))
  affine : Tendsto M 𝒰 atTop → (∃ A : ℝ, ∀ᶠ n in 𝒰, ‖ell (B n) (j n) * (B n).a 0‖ ≤ A) →
    ∃ t₀ t₁ : ℂ, (t₀ ≠ 0 ∨ t₁ ≠ 0) ∧ ∀ x ∉ S, q x = t₀ + t₁ * x

/-- the marks as an indexed family, and their properties -/
lemma marks_sep (hcl : ∀ n, Closest (B n) (j n)) (hj : ∀ n, ell (B n) (j n) ≠ 0) (n : ℕ) (i k : ZMod (p n)) (h : i ≠ k) :
    (1 : ℝ) ≤ ‖PsiI (B n) (j n) 0 ((B n).b i) - PsiI (B n) (j n) 0 ((B n).b k)‖ :=
  (hcl n).marks (hj n) (mem_range_self i) (mem_range_self k) fun e => h ((B n).inj e)

lemma mark_zero (n : ℕ) : PsiI (B n) (j n) 0 ((B n).b 0) = 0 := by
  have : (B n).b 0 = pt (B n) 0 := by simp [pt]
  rw [this, PsiI_pt]

lemma Stat.exists_nrm (H : Stat 𝒰 B j S η C₀) : ∃ M q, Nrm 𝒰 B j S M q := by
  set lam : ℕ → ℂ := fun n => ell (B n) (j n)
  set m : ℕ → ℝ := fun n => max 1 ‖lam n * (B n).a 0‖
  set ω : ℕ → ℂ := fun n => ((m n : ℝ) : ℂ)⁻¹ with hω
  have hmx : ∀ n, 0 < m n := fun n => lt_max_of_lt_left one_pos
  have hm1 : ∀ n, 1 ≤ m n := fun n => le_max_left _ _
  have hωn : ∀ n, ‖ω n‖ = (m n)⁻¹ := fun n => by
    simp only [hω]; rw [norm_inv, Complex.norm_real, Real.norm_of_nonneg (hmx n).le]
  have hω1 : ∀ n, ‖ω n‖ ≤ 1 := fun n => by rw [hωn]; exact inv_le_one_of_one_le₀ (hm1 n)
  have hcn : ∀ n i, ‖ω n * (lam n * (B n).a i)‖ ≤ 2 * C₀ := by
    intro n i
    rw [norm_mul, hωn, inv_mul_le_iff₀ (hmx n)]
    refine (H.coef n i).trans ?_
    have h2 : 1 + ‖lam n * (B n).a 0‖ ≤ 2 * m n := by linarith [hm1 n, le_max_right 1 ‖lam n * (B n).a 0‖]
    calc _ ≤ C₀ * (2 * m n) := by gcongr; exact H.C_nonneg
      _ = _ := by ring
  have hc0 : ∀ n, 1 ≤ ‖ω n‖ ∨ 1 ≤ ‖ω n * (lam n * (B n).a 0)‖ := by
    intro n
    rcases le_total ‖lam n * (B n).a 0‖ 1 with h | h
    · left; rw [hωn, show m n = 1 from max_eq_left h, inv_one]
    · right; rw [norm_mul, hωn, show m n = ‖lam n * (B n).a 0‖ from max_eq_right h, inv_mul_cancel₀ (by linarith)]
  have hSc : LocConv (𝒰 : Filter ℕ) (fun n => range fun i => PsiI (B n) (j n) 0 ((B n).b i)) S := by
    simp only [range_marks]; exact H.locConv
  obtain ⟨N, q, L⟩ := exists_plim (𝒰 := 𝒰) (e := fun n i => PsiI (B n) (j n) 0 ((B n).b i)) (w := ω)
    (a := fun n i => ω n * (lam n * (B n).a i)) (S := S)
    (σ := 1) (C := 2 * C₀) one_pos (by have := H.C_nonneg; positivity) (fun n => 0) (mark_zero (B := B) (j := j))
    (marks_sep H.closest H.ell_ne) hω1 hcn
    H.partC.closed H.partC.sep hSc
  have e1 : ∀ n x, pfr (fun i => PsiI (B n) (j n) 0 ((B n).b i)) (ω n) (fun i => ω n * (lam n * (B n).a i)) x / N n =
      PP (B n) (j n) x / ((m n * N n : ℝ) : ℂ) := fun n x => by
    have := pfr_mul (fun i => PsiI (B n) (j n) 0 ((B n).b i)) (ω n) 1 (fun i => lam n * (B n).a i) x
    rw [mul_one] at this
    rw [this, PP_eq (H.ell_ne n)]
    simp only [hω, lam]; push_cast; field_simp
  refine ⟨fun n => m n * N n, q, fun n => one_le_mul_of_one_le_of_one_le (hm1 n) (L.one_le n), L.diff, ?_,
    L.germ one_pos (fun n => 0) (mark_zero (B := B) (j := j)) H.partC.zero H.partC.sep ⟨1, one_pos, Eventually.of_forall hc0⟩,
    L.growth, ?_, ?_⟩
  · have := L.conv
    simp only [e1] at this
    exact this
  · obtain ⟨h, h1, h2, h3, h4⟩ := L.pole 0 H.partC.zero (fun _ => 0) (by simp only [mark_zero]; exact tendsto_const_nhds)
    have hb : ball (0 : ℂ) (1 / 4) ∈ 𝓝 0 := ball_mem_nhds _ (by norm_num)
    refine ⟨h, h1.analyticAt hb, ?_, h3.congr fun n => ?_, h4.congr fun n => ?_⟩
    · filter_upwards [mem_nhdsWithin_of_mem_nhds hb, self_mem_nhdsWithin] with x hx hx'
      simpa using h2 x hx hx'
    · simp only [hω]; push_cast; field_simp
    · simp only [hω, lam]; push_cast; field_simp
  · rintro hM ⟨A, hA⟩
    refine L.affine ?_
    have h1 : ∀ᶠ n in 𝒰, m n ≤ max 1 A := hA.mono fun n hn => max_le_max le_rfl hn
    refine tendsto_atTop.2 fun K => ?_
    filter_upwards [h1, hM.eventually_ge_atTop (max 1 A * max K 0)] with n h2 h3
    have hpos : 0 < max 1 A := lt_max_of_lt_left one_pos
    have h4 : m n * N n ≤ max 1 A * N n := by
      have := L.one_le n; gcongr
    exact (le_max_left K 0).trans (le_of_mul_le_mul_left (h3.trans h4) hpos)

lemma log_mult_le {μ : ℂ} (h : μ ≠ 0) : Real.log ‖μ‖ ≤ ‖μ - 1‖ := by
  have h1 := Real.log_le_sub_one_of_pos (norm_pos_iff.2 h)
  have h2 := norm_sub_norm_le μ 1
  rw [norm_one] at h2; linarith

/-- a set at positive distance from `S` contains no marks, eventually -/
lemma Stat.far (H : Stat 𝒰 B j S η C₀) {V : Set ℂ} {r d : ℝ} (hd : 0 < d) (hVr : V ⊆ closedBall 0 r)
    (hVS : ∀ x ∈ V, ∀ s ∈ S, d ≤ ‖x - s‖) : ∀ᶠ n in 𝒰, ∀ x ∈ V, ∀ z ∈ marks (B n) (j n) 0, d / 2 ≤ ‖x - z‖ := by
  filter_upwards [H.locConv (r + d) (d / 2) (by positivity)] with n hn x hx z hz
  by_contra hlt
  push Not at hlt
  have h1 : ‖z‖ ≤ r + d := by
    have := norm_sub_norm_le z x; rw [norm_sub_rev] at this
    have := mem_closedBall_zero_iff.1 (hVr hx); linarith
  obtain ⟨y, hy, hy'⟩ := hn.1 z hz h1
  have h2 := hVS x hx y hy
  have := norm_sub_le_norm_sub_add_norm_sub x z y
  linarith

/-- **(A.11)** for `Ψ(V)`: all differences along the orbit are controlled by one function `G` of small mass. -/
lemma Stat.mass (H : Stat 𝒰 B j S η C₀) {V : Set ℂ} {r d : ℝ} (hV : IsOpen V) (hr : 0 ≤ r) (hd : 0 < d) (hVr : V ⊆ closedBall 0 r)
    (hVS : ∀ x ∈ V, ∀ s ∈ S, d ≤ ‖x - s‖) : ∀ᶠ n in 𝒰, ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G V ∧
      ∫ x in V, G x ≤ cnt S r * (2 * π * ‖(B n).mult - 1‖) ∧ ∀ x ∈ V, 0 ≤ G x ∧ ∀ i k, i ≤ k → k ≤ p n →
        ‖AA (B n) (Psi (B n) (j n) 0) k x - AA (B n) (Psi (B n) (j n) 0) i x‖ + ‖AA (B n) (Psi (B n) (j n) 0) i x‖ -
          ‖AA (B n) (Psi (B n) (j n) 0) k x‖ ≤ G x := by
  filter_upwards [H.overlap hr, H.good (r + 1) (d / 4) (by positivity), H.far hd hVr hVS] with n h1 g h3
  have hj := H.ell_ne n
  obtain ⟨G, g1, g2, g3⟩ := chain_defect (B n) (H.m0 n) (H.m1 n) (H.stat n) (m := p n) hV (Φ := Psi (B n) (j n) 0)
    (differentiable_Psi (B n) 0).differentiableOn (by
      intro x hx y hy h
      have h : (f (c n))^[p n] (Psi (B n) (j n) 0 x) = (f (c n))^[p n] (Psi (B n) (j n) 0 y) := h
      rw [← Psi_GG _ (H.m0 n) hj, ← Psi_GG _ (H.m0 n) hj] at h
      have h' := congrArg (PsiI (B n) (j n) 0) h
      rw [PsiI_Psi _ (H.m0 n) hj, PsiI_Psi _ (H.m0 n) hj] at h'
      have hs : ∀ z ∈ V, z ∈ ball (0 : ℂ) (r + 1) := fun z hz => by
        have := mem_closedBall_zero_iff.1 (hVr hz); rw [mem_ball_zero_iff]; linarith
      exact g.inj (hs x hx) (hs y hy) h')
    (by
      intro x hx h
      rw [← Psi_GG _ (H.m0 n) hj] at h
      have h4 := h3 x hx (GG (B n) (j n) x) ⟨_, h, by rw [PsiI_Psi _ (H.m0 n) hj]⟩
      have h5 := g.G_near x (by have := mem_closedBall_zero_iff.1 (hVr hx); linarith)
      rw [norm_sub_rev] at h5; linarith)
    (ν := cnt S r) (fun z => by
      refine le_trans (Finset.sum_le_sum fun k _ => ?_) (h1 z)
      exact indicator_le_indicator_of_subset (image_mono hVr) (fun _ => zero_le_one) z)
  refine ⟨G, g1, g2.trans ?_, g3⟩
  have := log_mult_le (H.m0 n)
  gcongr

end nrm

end MLC.Ident
