/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Estimates

@[expose] public section

/-! # SiblingPassage, Components

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part D -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp ell g kap hq cover X tpi_ne)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Comp} {r : ℝ}

set_option maxHeartbeats 1000000 in
/-- **Proposition 16.5(d), (16.3)** of [Jas26b], with the statement `e_m/e_J → 1` that its proof contains; proved from
(16.1) by the maximum principle. -/
theorem prop_16_5d (H : PassageHyp S r) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) {r' : ℝ} (hr' : 0 < r')
    (hr1 : r' ≤ 1) {δ : ℝ} (hδ : 0 < δ) : ∃ k₀ J₀ : ℕ, ∀ i, k₀ ≤ (S i).k → ∀ m J : ℕ, J₀ ≤ m → J₀ ≤ J →
      r' * J ≤ m → r' * m ≤ J → ∀ v : ℂ, ‖(m : ℂ) * v‖ ≤ 2 * π - ε → ‖(J : ℂ) * v‖ ≤ 2 * π - ε →
      ‖(S i).e m v / (S i).e J v - 1‖ ≤ δ ∧
      ‖((S i).u m v - (S i).u J v) / (S i).e J v - posU (m / J) (J * v)‖ ≤ δ := by
  obtain ⟨k₁, J₁, h1⟩ := H.lemma_16_4 (ε / 2) (by positivity) (by linarith)
  set A : ℝ := 2 * π - ε with hA
  have hA0 : 0 < A := by linarith
  set K : Set ℂ := (fun t : ℝ => (Real.log A : ℂ) + t * I) '' Icc (-π) π with hK
  have hKc : IsCompact K := isCompact_Icc.image (by fun_prop)
  have hKs : K ⊆ cover := by
    rintro _ ⟨t, _, rfl⟩
    have : Real.log A < Real.log (2 * π) := Real.log_lt_log hA0 (by linarith)
    simpa [cover] using this
  set K' : Set ℂ := (fun p : ℂ × ℝ => p.1 + p.2) '' (K ×ˢ Icc (Real.log r') 0) with hK'
  have hK'c : IsCompact K' := (hKc.prod isCompact_Icc).image (by fun_prop)
  have hK's : K' ⊆ cover := by
    rintro _ ⟨⟨σ, t⟩, ⟨hσ, ht⟩, rfl⟩
    have := hKs hσ
    simp only [cover, mem_ofPred_eq, Complex.add_re, Complex.ofReal_re] at this ⊢
    linarith [ht.2]
  obtain ⟨M', hM'⟩ := (hK'c.image_of_continuousOn (Passage.X_contOn.mono hK's)).isBounded.exists_norm_le
  set M := max M' 0 with hMdef
  have hM : ∀ σ ∈ K', ‖X σ‖ ≤ M := fun σ hσ => (hM' _ (mem_image_of_mem X hσ)).trans (le_max_left _ _)
  have hM0 : 0 ≤ M := le_max_right _ _
  set δ₁ := min (1 / 2) (δ / (4 * (1 + M))) with hδ₁
  have hδ₁0 : 0 < δ₁ := by positivity
  have hδ₁1 : δ₁ ≤ 1 / 2 := min_le_left _ _
  have hδ₁2 : 4 * δ₁ * (1 + M) ≤ δ := by
    have := min_le_right (1 / 2) (δ / (4 * (1 + M)))
    rw [← hδ₁, le_div_iff₀ (by positivity)] at this; linarith
  obtain ⟨k₂, J₂, h3⟩ := Passage.e_div_d0 H hKc hKs hr' hr1 hδ₁0
  obtain ⟨J₃, hJ₃⟩ := exists_nat_gt (2 * π / r)
  refine ⟨max k₁ k₂, max J₁ (max J₂ (max J₃ 1)), fun i hi m J hm hJ hmJ hJm => ?_⟩
  simp only [max_le_iff] at hi hm hJ
  obtain ⟨hi1, hi2⟩ := hi
  set Λ := max m J with hΛ
  have hmp : (0 : ℝ) < m := by exact_mod_cast hm.2.2.2
  have hJp : (0 : ℝ) < J := by exact_mod_cast hJ.2.2.2
  have hΛm : (m : ℝ) ≤ Λ := by exact_mod_cast le_max_left _ _
  have hΛJ : (J : ℝ) ≤ Λ := by exact_mod_cast le_max_right _ _
  have hΛp : (0 : ℝ) < Λ := hJp.trans_le hΛJ
  have hrm : r' * Λ ≤ m := by
    rcases max_choice m J with h | h <;> rw [hΛ, h]
    · nlinarith only [hmJ, hJm]
    · exact hmJ
  have hrJ : r' * Λ ≤ J := by
    rcases max_choice m J with h | h <;> rw [hΛ, h]
    · exact hJm
    · nlinarith only [hΛm, hΛp, hrm]
  have hJne : (J : ℂ) ≠ 0 := by exact_mod_cast hJp.ne'
  have hvn : ∀ (a : ℕ) (v : ℂ), ‖(a : ℂ) * v‖ = a * ‖v‖ := fun a v => by rw [norm_mul, Complex.norm_natCast]
  have hgood : ∀ v : ℂ, Λ * ‖v‖ < 2 * π - ε / 2 → ‖v‖ < r ∧ (S i).e J v ≠ 0 := by
    intro v hv
    have h5 := norm_nonneg v
    constructor
    · have h6 : 2 * π / r < Λ := (hJ₃.trans_le (by exact_mod_cast hJ.2.2.1)).trans_le hΛJ
      rw [div_lt_iff₀ H.r_pos] at h6
      by_contra h7
      push Not at h7
      nlinarith only [hε, hv, h6, h7]
    · exact h1 i hi1 J hJ.1 v (by rw [hvn]; nlinarith only [hΛJ, hv, h5])
  -- the circle
  have hcirc : ∀ v : ℂ, Λ * ‖v‖ = A → ‖(S i).e m v / (S i).e J v - 1‖ ≤ δ ∧
      ‖((S i).u m v - (S i).u J v) / (S i).e J v - posU (m / J) (J * v)‖ ≤ δ := by
    intro v hv
    have hv0 : v ≠ 0 := by rintro rfl; simp at hv; linarith
    obtain ⟨hvr, he⟩ := hgood v (by rw [hv]; linarith)
    set s := Complex.log v with hs
    have hes : exp s = v := Complex.exp_log hv0
    have hσK : s + Real.log Λ ∈ K := by
      have h5 : s + Real.log Λ = Complex.log (Λ * v) := Passage.log_natMul (by exact_mod_cast hΛp) hv0
      refine ⟨(Λ * v).arg, ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩, ?_⟩
      rw [h5, Complex.log, hvn, hv]
    have hd0 := H.d0_ne i s (by rw [hes]; exact hvr)
    have hj : ∀ j : ℕ, (0 : ℝ) < j → r' * Λ ≤ j → (j : ℝ) ≤ Λ → s + Real.log j ∈ K' ∧ exp (s + Real.log j) = j * v := by
      intro j h0 h5 h6
      constructor
      · refine ⟨(s + Real.log Λ, Real.log j - Real.log Λ), ⟨hσK, ?_, ?_⟩, by push_cast; ring⟩
        · have := Real.log_le_log (by positivity) h5
          rw [Real.log_mul hr'.ne' hΛp.ne'] at this; linarith
        · have := Real.log_le_log h0 h6; linarith
      · rw [Complex.exp_add, hes, ← Complex.ofReal_exp, Real.exp_log h0]; push_cast; ring
    obtain ⟨m1, m2⟩ := h3 i hi2 Λ (hJ.2.1.trans (le_max_right _ _)) s hσK m hrm (le_max_left _ _)
    obtain ⟨J1, J2⟩ := h3 i hi2 Λ (hJ.2.1.trans (le_max_right _ _)) s hσK J hrJ (le_max_right _ _)
    obtain ⟨m3, m4⟩ := hj m hmp hrm hΛm
    obtain ⟨J3, J4⟩ := hj J hJp hrJ hΛJ
    rw [hes] at m1 m2 J1 J2
    set ρm := (S i).e m v / (S i).d0 s
    set ρJ := (S i).e J v / (S i).d0 s with hρJ
    set xm := ((S i).u m v - (S i).w0 s) / (S i).d0 s with hxm
    set xJ := ((S i).u J v - (S i).w0 s) / (S i).d0 s with hxJ
    have hρ0 : ρJ ≠ 0 := div_ne_zero he hd0
    have hρ1 : 1 / 2 ≤ ‖ρJ‖ := by
      have := norm_le_norm_add_norm_sub' 1 ρJ
      rw [norm_one, norm_sub_rev] at this; linarith
    have hdiv : ∀ z : ℂ, ‖z / ρJ‖ ≤ 2 * ‖z‖ := fun z => by
      rw [norm_div, div_le_iff₀ (by linarith)]; nlinarith only [hρ1, norm_nonneg z]
    constructor
    · have e : (S i).e m v / (S i).e J v - 1 = ((ρm - 1) - (ρJ - 1)) / ρJ := by
        have : (S i).e m v / (S i).e J v = ρm / ρJ := (div_div_div_cancel_right₀ hd0 _ _).symm
        rw [this]; field_simp; ring
      rw [e]
      refine (hdiv _).trans ?_
      have := norm_sub_le (ρm - 1) (ρJ - 1)
      nlinarith only [hM0, hδ₁0, hδ₁2, m1, J1, this]
    · have e1 : posU (m / J) (J * v) = X (s + Real.log m) - X (s + Real.log J) := by
        have h5 : ((m / J : ℝ) : ℂ) * (J * v) = m * v := by push_cast; field_simp
        rw [posU, X, X, m4, J4, h5, Real.log_div hmp.ne' hJp.ne']; push_cast; ring
      have e2 : ((S i).u m v - (S i).u J v) / (S i).e J v - posU (m / J) (J * v)
          = (((xm - X (s + Real.log m)) - (xJ - X (s + Real.log J)))
            + (X (s + Real.log m) - X (s + Real.log J)) * -(ρJ - 1)) / ρJ := by
        have h5 : ((S i).u m v - (S i).u J v) / (S i).e J v = (xm - xJ) / ρJ := by
          rw [hxm, hxJ, hρJ, ← sub_div, div_div_div_cancel_right₀ hd0]; congr 1; ring
        rw [h5, e1]; field_simp; ring
      rw [e2]
      refine (hdiv _).trans ?_
      have h5 := norm_sub_le (xm - X (s + Real.log m)) (xJ - X (s + Real.log J))
      have h6 := norm_sub_le (X (s + Real.log m)) (X (s + Real.log J))
      have h7 : ‖(X (s + Real.log m) - X (s + Real.log J)) * -(ρJ - 1)‖ ≤ (2 * M) * δ₁ := by
        rw [norm_mul, norm_neg]
        exact mul_le_mul (h6.trans (by linarith [hM _ m3, hM _ J3])) J1 (norm_nonneg _) (by positivity)
      have h8 := norm_add_le ((xm - X (s + Real.log m)) - (xJ - X (s + Real.log J)))
        ((X (s + Real.log m) - X (s + Real.log J)) * -(ρJ - 1))
      linarith only [hδ₁2, m2, J2, h5, h7, h8]
  intro v hv hv'
  have hvΛ : Λ * ‖v‖ ≤ A := by
    rw [hvn] at hv hv'
    rcases max_choice m J with h | h <;> rw [hΛ, h] <;> assumption
  -- the maximum principle
  set U := ball (0 : ℂ) (A / Λ) with hU
  have hAΛ : A / Λ ≠ 0 := by positivity
  have hcl : ∀ w ∈ closedBall (0 : ℂ) (A / Λ), Λ * ‖w‖ < 2 * π - ε / 2 := fun w hw => by
    have h5 : ‖w‖ ≤ A / Λ := by simpa using hw
    rw [le_div_iff₀ hΛp] at h5; linarith
  have hv1 : v ∈ closure U := by
    rw [hU, closure_ball _ hAΛ, mem_closedBall_zero_iff, le_div_iff₀ hΛp]; linarith
  have hfr : ∀ w ∈ frontier U, Λ * ‖w‖ = A := fun w hw => by
    rw [hU, frontier_ball _ hAΛ, mem_sphere_zero_iff_norm] at hw
    rw [hw]; field_simp
  have hd1 : DifferentiableOn ℂ (fun w => (S i).e m w / (S i).e J w - 1) (closure U) := by
    rw [hU, closure_ball _ hAΛ]
    intro w hw
    obtain ⟨h5, h6⟩ := hgood w (hcl w hw)
    have hw' : w ∈ ball (0 : ℂ) r := by simpa using h5
    exact (((Passage.e_an H i m w hw').differentiableAt.div (Passage.e_an H i J w hw').differentiableAt h6).sub_const
      1).differentiableWithinAt
  have hd2 : DifferentiableOn ℂ (fun w => ((S i).u m w - (S i).u J w) / (S i).e J w - posU (m / J) (J * w))
      (closure U) := by
    rw [hU, closure_ball _ hAΛ]
    intro w hw
    obtain ⟨h5, h6⟩ := hgood w (hcl w hw)
    have h7 := hcl w hw
    have hw' : w ∈ ball (0 : ℂ) r := by simpa using h5
    have hl : ∀ j : ℕ, (j : ℝ) ≤ Λ → DifferentiableAt ℂ (fun w => ell (j * w)) w := fun j hj => by
      have h8 : (j : ℂ) * w ∈ ball (0 : ℂ) (2 * π) := by
        rw [mem_ball_zero_iff, hvn]; nlinarith only [hε, h7, hj, norm_nonneg w]
      exact DifferentiableAt.comp (g := ell) w (Passage.ell_diff.differentiableAt (isOpen_ball.mem_nhds h8))
        (by fun_prop)
    have h9 : (fun w : ℂ => posU (m / J) (J * w))
        = fun w => -(1 / (2 * π * I) * (Real.log (m / J) + ell (m * w) - ell (J * w))) := by
      funext w
      have h5 : ((m / J : ℝ) : ℂ) * (J * w) = m * w := by push_cast; field_simp
      rw [posU, h5]
    have h10 : DifferentiableAt ℂ (fun w : ℂ => posU (m / J) (J * w)) w := by
      rw [h9]
      exact ((((differentiableAt_const _).add (hl m hΛm)).sub (hl J hΛJ)).const_mul _).neg
    exact ((((Passage.u_an H i m w hw').differentiableAt.sub (Passage.u_an H i J w hw').differentiableAt).div
      (Passage.e_an H i J w hw').differentiableAt h6).sub h10).differentiableWithinAt
  exact ⟨Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hd1.diffContOnCl
      (fun w hw => (hcirc w (hfr w hw)).1) hv1,
    Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball hd2.diffContOnCl
      (fun w hw => (hcirc w (hfr w hw)).2) hv1⟩

end

end MLC.SibP
