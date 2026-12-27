/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Records

@[expose] public section

/-! # SiblingPassage, Estimates

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part C -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp ell g kap hq cover X tpi_ne)
open MLC.Chains (UU ll JJ)

/-! ## The estimates of Section 16 along sequences -/

/-- The right side of (16.3): `X(mv) - X(Jv) = -(1/(2πi)) log((1 - e^{mv})/(1 - e^{Jv}))`, `σ = m/J`, `a = Jv`. -/
noncomputable def posU (σ : ℝ) (a : ℂ) : ℂ := -(1 / (2 * π * I) * (Real.log σ + ell (σ * a) - ell a))

lemma ell_cont {φ : ℝ × ℂ → ℂ} {t : ℝ × ℂ} (hφ : ContinuousAt φ t) (h : ‖φ t‖ < 2 * π) :
    ContinuousAt (fun t => ell (φ t)) t :=
  ContinuousAt.comp (g := ell) (f := φ)
    (Passage.ell_diff.continuousOn.continuousAt (isOpen_ball.mem_nhds (by simpa using h))) hφ

lemma log_cont {t : ℝ × ℂ} (h0 : 0 < t.1) : ContinuousAt (fun t : ℝ × ℂ => (Real.log t.1 : ℂ)) t :=
  Complex.continuous_ofReal.continuousAt.comp (f := fun t : ℝ × ℂ => Real.log t.1) (continuousAt_fst.log h0.ne')

lemma posW_cont {t : ℝ × ℂ} (h0 : 0 < t.1) (h1 : ‖t.2‖ < 2 * π) (h2 : t.1 * ‖t.2‖ < 2 * π) :
    ContinuousAt (fun t : ℝ × ℂ => posW t.1 t.2) t := by
  have e1 : ContinuousAt (fun t : ℝ × ℂ => ell (-t.1 * t.2)) t := ell_cont (by fun_prop) (by
    rwa [norm_mul, norm_neg, Complex.norm_real, Real.norm_of_nonneg h0.le])
  have e2 : ContinuousAt (fun t : ℝ × ℂ => ell t.2) t := ell_cont continuousAt_snd h1
  unfold posW
  exact continuousAt_const.sub (continuousAt_const.mul (((log_cont h0).add e1).sub e2))

lemma posU_cont {t : ℝ × ℂ} (h0 : 0 < t.1) (h1 : ‖t.2‖ < 2 * π) (h2 : t.1 * ‖t.2‖ < 2 * π) :
    ContinuousAt (fun t : ℝ × ℂ => posU t.1 t.2) t := by
  have e1 : ContinuousAt (fun t : ℝ × ℂ => ell (t.1 * t.2)) t := ell_cont (by fun_prop) (by
    rwa [norm_mul, Complex.norm_real, Real.norm_of_nonneg h0.le])
  have e2 : ContinuousAt (fun t : ℝ × ℂ => ell t.2) t := ell_cont continuousAt_snd h1
  unfold posU
  exact (continuousAt_const.mul (((log_cont h0).add e1).sub e2)).neg

lemma posU_one (a : ℂ) : posU 1 a = 0 := by simp [posU]

/-- The compact set of pairs used in every application of (17.2) and (16.3). -/
def Kc (σ₀ σ₁ M : ℝ) : Set (ℝ × ℂ) := {t | t.1 ∈ Icc σ₀ σ₁ ∧ ‖t.2‖ ≤ M ∧ t.1 * ‖t.2‖ ≤ M}

lemma Kc_compact (σ₀ σ₁ M : ℝ) : IsCompact (Kc σ₀ σ₁ M) := by
  refine ((isCompact_Icc (a := σ₀) (b := σ₁)).prod (isCompact_closedBall (0 : ℂ) M)).of_isClosed_subset ?_ ?_
  · have h1 : IsClosed {t : ℝ × ℂ | t.1 ∈ Icc σ₀ σ₁} := isClosed_Icc.preimage continuous_fst
    have h2 : IsClosed {t : ℝ × ℂ | ‖t.2‖ ≤ M} := isClosed_le (by fun_prop) (by fun_prop)
    have h3 : IsClosed {t : ℝ × ℂ | t.1 * ‖t.2‖ ≤ M} := isClosed_le (by fun_prop) (by fun_prop)
    exact h1.inter (h2.inter h3)
  · rintro ⟨a, b⟩ ⟨h1, h2, h3⟩; exact ⟨h1, by simpa using h2⟩

lemma Kc_sub {σ₀ σ₁ M : ℝ} (h0 : 0 < σ₀) (hM : M < 2 * π) :
    Kc σ₀ σ₁ M ⊆ {t | 0 < t.1 ∧ ‖t.2‖ * max 1 t.1 < 2 * π} := by
  rintro ⟨a, b⟩ ⟨h1, h2, h3⟩
  refine ⟨h0.trans_le h1.1, ?_⟩
  simp only at h2 h3 ⊢
  rcases le_total 1 a with h | h
  · rw [max_eq_right h]; linarith
  · rw [max_eq_left h]; linarith

/-- `posW` and `posU` are bounded on such a set -/
lemma pos_bdd {σ₀ σ₁ M : ℝ} (h0 : 0 < σ₀) (hM : M < 2 * π) :
    ∃ C : ℝ, 0 < C ∧ ∀ t ∈ Kc σ₀ σ₁ M, ‖posW t.1 t.2‖ ≤ C ∧ ‖posU t.1 t.2‖ ≤ C := by
  have h1 : ∀ t ∈ Kc σ₀ σ₁ M, 0 < t.1 ∧ ‖t.2‖ < 2 * π ∧ t.1 * ‖t.2‖ < 2 * π := fun t ht =>
    ⟨h0.trans_le ht.1.1, ht.2.1.trans_lt hM, ht.2.2.trans_lt hM⟩
  obtain ⟨C, hC⟩ := (Kc_compact σ₀ σ₁ M).exists_bound_of_continuousOn (f := fun t => posW t.1 t.2)
    fun t ht => (posW_cont (h1 t ht).1 (h1 t ht).2.1 (h1 t ht).2.2).continuousWithinAt
  obtain ⟨C', hC'⟩ := (Kc_compact σ₀ σ₁ M).exists_bound_of_continuousOn (f := fun t => posU t.1 t.2)
    fun t ht => (posU_cont (h1 t ht).1 (h1 t ht).2.1 (h1 t ht).2.2).continuousWithinAt
  refine ⟨max 1 (max C C'), by positivity, fun t ht => ⟨(hC t ht).trans ?_, (hC' t ht).trans ?_⟩⟩
  · exact (le_max_left _ _).trans (le_max_right _ _)
  · exact (le_max_right _ _).trans (le_max_right _ _)

lemma g_bdd {M : ℝ} (hM : M < 2 * π) (R : ℝ) : ∃ C : ℝ, 0 < C ∧ ∀ a x : ℂ, ‖a‖ ≤ M → ‖x‖ ≤ R →
    ‖g a x‖ ≤ C ∧ ‖kap a * exp (2 * π * I * x)‖ ≤ C := by
  have hk : ContinuousOn (fun t : ℂ × ℂ => kap t.1) (closedBall 0 M ×ˢ closedBall 0 R) :=
    (Passage.kap_diffOn.continuousOn.mono (closedBall_subset_ball hM)).comp continuousOn_fst fun t ht => ht.1
  have hK := (isCompact_closedBall (0 : ℂ) M).prod (isCompact_closedBall (0 : ℂ) R)
  obtain ⟨C, hC⟩ := hK.exists_bound_of_continuousOn (f := fun t : ℂ × ℂ => g t.1 t.2) (by
    unfold g
    exact ((hk.mul (by fun_prop)).sub continuousOn_fst).div_const _)
  obtain ⟨C', hC'⟩ := hK.exists_bound_of_continuousOn (f := fun t : ℂ × ℂ => kap t.1 * exp (2 * π * I * t.2))
    (hk.mul (by fun_prop))
  refine ⟨max 1 (max C C'), by positivity, fun a x ha hx => ⟨?_, ?_⟩⟩
  · exact (hC (a, x) ⟨by simpa using ha, by simpa using hx⟩).trans ((le_max_left _ _).trans (le_max_right _ _))
  · exact (hC' (a, x) ⟨by simpa using ha, by simpa using hx⟩).trans ((le_max_right _ _).trans (le_max_right _ _))

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

lemma Lg.k_top (hL : Lg S L) (H : Fam S r) : Tendsto (fun i => (S i).k) L atTop :=
  tendsto_atTop_mono (fun i => (Nat.le_self_pow two_ne_zero _).trans (H.kq i)) hL.q_top

variable (H : Fam S r) (hk : Tendsto (fun i => (S i).k) L atTop)
include H hk

lemma seq_e {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) {J : ι → ℕ} {v : ι → ℂ} (hJ : Tendsto J L atTop)
    (hv : ∀ᶠ i in L, ‖(J i : ℂ) * v i‖ ≤ 2 * π - ε) :
    ∀ᶠ i in L, ‖v i‖ < r ∧ (S i).comp.e (J i) (v i) ≠ 0 := by
  obtain ⟨k₀, J₀, -, h⟩ := Passage.prop_16_5a H.pass hε hε' 0 one_pos
  filter_upwards [hk.eventually_ge_atTop k₀, hJ.eventually_ge_atTop J₀, hv] with i h1 h2 h3
  exact ⟨(h i h1 _ h2 _ h3).1, (h i h1 _ h2 _ h3).2.1⟩

omit H hk in
lemma D_deriv {c : Comp} {j : ℕ} {v : ℂ} (hd : Differentiable ℂ (c.F v)) (he : c.e j v ≠ 0) (x : ℂ) :
    HasDerivAt (c.D j v) (deriv (c.F v) (c.ch j v x) - 1) x := by
  have h1 := c.ch_deriv j v x
  have h2 := (((hd _).hasDerivAt.comp x h1).sub h1).div_const (c.e j v)
  refine h2.congr_deriv ?_
  field_simp

/-- (20.6): the derivative in (16.2), by Cauchy's estimate (Proposition 16.5(c)) -/
lemma seq_dF {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) {J : ι → ℕ} {v x : ι → ℂ} {R : ℝ} (hJ : Tendsto J L atTop)
    (hv : ∀ᶠ i in L, ‖(J i : ℂ) * v i‖ ≤ 2 * π - ε) (hx : ∀ᶠ i in L, ‖x i‖ ≤ R) :
    Tendsto (fun i => J i * (deriv ((S i).comp.F (v i)) ((S i).comp.ch (J i) (v i) (x i)) - 1)
      - kap (J i * v i) * exp (2 * π * I * x i)) L (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨k₀, J₀, -, h⟩ := Passage.prop_16_5a H.pass hε hε' (R + 1) (half_pos hδ)
  filter_upwards [hk.eventually_ge_atTop k₀, hJ.eventually_ge_atTop J₀, hv, hx] with i h1 h2 h3 h4
  obtain ⟨h5, h6, h7⟩ := h i h1 _ h2 _ h3
  have hd := Passage.F_diff H.pass i h5
  have hg : ∀ y, HasDerivAt (g (J i * v i)) (kap (J i * v i) * exp (2 * π * I * y)) y := fun y => by
    have h8 := ((((hasDerivAt_id y).const_mul (2 * π * I : ℂ)).cexp.const_mul (kap (J i * v i))).sub_const
      (J i * v i : ℂ)).div_const (2 * π * I)
    refine h8.congr_deriv ?_
    have := tpi_ne
    simp only [id, mul_one]; field_simp
  have hφ : ∀ y, HasDerivAt (fun y => J i * (S i).comp.D (J i) (v i) y - g (J i * v i) y)
      (J i * (deriv ((S i).comp.F (v i)) ((S i).comp.ch (J i) (v i) y) - 1)
        - kap (J i * v i) * exp (2 * π * I * y)) y := fun y =>
    ((D_deriv hd h6 y).const_mul _).fun_sub (hg y)
  have hφd : Differentiable ℂ (fun y => J i * (S i).comp.D (J i) (v i) y - g (J i * v i) y) :=
    fun y => (hφ y).differentiableAt
  have := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (c := x i) (R := 1) (C := δ / 2) one_pos
    hφd.diffContOnCl
    (fun y hy => h7 y (by
      have h8 : ‖y - x i‖ = 1 := by simpa [dist_eq_norm] using hy
      have := norm_le_norm_add_norm_sub' y (x i)
      linarith))
  rw [(hφ _).deriv, div_one] at this
  rw [dist_zero_right]; linarith

end

end MLC.SibP
