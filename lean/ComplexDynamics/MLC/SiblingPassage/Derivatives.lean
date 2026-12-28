/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Orbits

@[expose] public section

/-! # SiblingPassage, Derivatives

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part K3 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma On.mono {R : Rec} {η η' ρ : ℝ} {v τ : ℂ} (h : On R η ρ v τ) (hη : η ≤ η') (hρ : 0 ≤ ρ) : On R η' ρ v τ :=
  ⟨h.T, h.lo, h.hi, h.tau.trans (by gcongr), h.G⟩

/-- The conclusion of Lemma 20.3 at one record. -/
def C203 (R : Rec) (ε C : ℝ) : Prop := ∀ (ρ : ℝ) (v τ : ℂ), On R (1 / 1000) ρ v τ →
  ∀ y : ℕ, ρ / 2 ≤ y → (y : ℝ) ≤ ε * R.q →
    (Est R.comp y v (1 / 400) ∧ ‖(y : ℂ) * v‖ ≤ cw) ∧ ∀ r ∈ Icc (0 : ℝ) 1,
      R.G v 0 < (2 : ℝ) ^ (-(R.n * (R.q - y + r))) ∧
      ‖pos R.comp y v (R.w v (R.q - y + r))‖ ≤ 1 / 600 ∧
      ‖R.comp.A y v (R.w v (R.q - y + r)) - τ‖ ≤ C * ls R.q

/-! ## The limits of the scaled derivatives -/

lemma kap_exp {σ : ℝ} {a : ℂ} (hσ : 0 < σ) (h1 : ‖a‖ < 2 * π) (h2 : σ * ‖a‖ < 2 * π) :
    kap a * exp (2 * π * I * posW σ a) = (σ * hq (-σ * a))⁻¹ := by
  have h3 : ‖-σ * a‖ < 2 * π := by
    rwa [norm_mul, norm_neg, Complex.norm_real, Real.norm_of_nonneg hσ.le]
  have h4 := Passage.hq_ne h1
  have h5 := Passage.hq_ne h3
  have h6 : (σ : ℂ) ≠ 0 := by exact_mod_cast hσ.ne'
  have e1 : 2 * π * I * posW σ a = -(π * I) + -(Real.log σ + ell (-σ * a) - ell a) := by
    rw [posW]; have := tpi_ne; field_simp; ring
  have e2 : exp (Real.log σ + ell (-σ * a) - ell a) = σ * hq (-σ * a) / hq a := by
    rw [Complex.exp_sub, Complex.exp_add, Passage.exp_ell h3, Passage.exp_ell h1, ← Complex.ofReal_exp,
      Real.exp_log hσ]
  rw [e1, Complex.exp_add, Complex.exp_neg (Real.log σ + ell (-σ * a) - ell a), e2, Complex.exp_neg,
    Complex.exp_pi_mul_I, kap]
  field_simp

/-- The two limits at `w(s-1-Λ)` and on the critical orbit differ, `s ≤ s_*`. -/
lemma lim_ne_A {a : ℂ} (h1 : ‖a‖ < 2 * π) :
    (((3 / 4 : ℝ) : ℂ) * hq (-((3 / 4 : ℝ) : ℂ) * a))⁻¹ ≠ kap ((1 / 4 : ℝ) * a) / (1 / 4 : ℝ) := by
  intro h
  have hn := norm_nonneg a
  have h2 : hq (-((3 / 4 : ℝ) : ℂ) * a) ≠ 0 := Passage.hq_ne (by
    rw [norm_mul, norm_neg, Complex.norm_real]; norm_num; linarith)
  have h3 : hq (((1 / 4 : ℝ) : ℂ) * a) ≠ 0 := Passage.hq_ne (by
    rw [norm_mul, Complex.norm_real]; norm_num; linarith)
  rw [kap] at h
  have h4 : hq (((1 / 4 : ℝ) : ℂ) * a) = -3 * hq (-((3 / 4 : ℝ) : ℂ) * a) := by
    revert h h2 h3
    generalize hq (-((3 / 4 : ℝ) : ℂ) * a) = x
    generalize hq (((1 / 4 : ℝ) : ℂ) * a) = y
    intro h h2 h3
    push_cast at h
    field_simp at h
    linear_combination h
  have h5 := Passage.hq_mul (((1 / 4 : ℝ) : ℂ) * a)
  have h6 := Passage.hq_mul (-((3 / 4 : ℝ) : ℂ) * a)
  have h7 : exp (((1 / 4 : ℝ) : ℂ) * a) = exp (-((3 / 4 : ℝ) : ℂ) * a) := by
    rw [h4] at h5
    push_cast at h5 h6 ⊢
    linear_combination -h5 + h6
  have h8 : exp a = 1 := by
    have : a = ((1 / 4 : ℝ) : ℂ) * a - -((3 / 4 : ℝ) : ℂ) * a := by push_cast; ring
    rw [this, Complex.exp_sub, h7, div_self (Complex.exp_ne_zero _)]
  have h9 := Passage.hq_mul a
  rw [h8, sub_self] at h9
  have h10 := (mul_eq_zero.1 h9).resolve_right (Passage.hq_ne h1)
  rw [h10] at h4
  simp only [mul_zero, Passage.hq_zero] at h4
  norm_num at h4

/-- The two limits differ, `s > s_*`. -/
lemma lim_ne_B {a : ℂ} (h1 : ‖a‖ ≤ 1) :
    kap ((3 / 2 : ℝ) * a) ≠ (3 / 2 : ℝ) * (kap ((1 / 2 : ℝ) * a) / (1 / 2 : ℝ)) := by
  intro h
  have hπ := Real.pi_gt_three
  have h2 : hq (((3 / 2 : ℝ) : ℂ) * a) ≠ 0 := Passage.hq_ne (by
    rw [norm_mul, Complex.norm_real]; norm_num; linarith)
  have h3 : hq (((1 / 2 : ℝ) : ℂ) * a) ≠ 0 := Passage.hq_ne (by
    rw [norm_mul, Complex.norm_real]; norm_num; linarith)
  rw [kap, kap] at h
  have h4 : hq (((1 / 2 : ℝ) : ℂ) * a) = 3 * hq (((3 / 2 : ℝ) : ℂ) * a) := by
    revert h h2 h3
    generalize hq (((3 / 2 : ℝ) : ℂ) * a) = x
    generalize hq (((1 / 2 : ℝ) : ℂ) * a) = y
    intro h h2 h3
    push_cast at h
    field_simp at h
    linear_combination -h
  have h5 := Passage.hq_mul (((1 / 2 : ℝ) : ℂ) * a)
  have h6 := Passage.hq_mul (((3 / 2 : ℝ) : ℂ) * a)
  have h7 : exp (((3 / 2 : ℝ) : ℂ) * a) = exp (((1 / 2 : ℝ) : ℂ) * a) := by
    rw [h4] at h5
    push_cast at h5 h6 ⊢
    linear_combination h5 - h6
  have h8 : exp a = 1 := by
    have : a = ((3 / 2 : ℝ) : ℂ) * a - ((1 / 2 : ℝ) : ℂ) * a := by push_cast; ring
    rw [this, Complex.exp_sub, h7, div_self (Complex.exp_ne_zero _)]
  have h9 := Passage.hq_mul a
  rw [h8, sub_self] at h9
  have h10 := (mul_eq_zero.1 h9).resolve_right (Passage.hq_ne (by linarith))
  rw [h10] at h4
  simp only [mul_zero, Passage.hq_zero] at h4
  norm_num at h4

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- `s|v| ≤ π(1+β)` for `s ≤ βq` -/
lemma On.sv (H : Fam S r) (hL : Lg S L) {β : ℝ} (h0 : 0 < β) (h1 : β < 1) : ∀ᶠ i in L, ∀ (η ρ : ℝ) (v τ : ℂ), η ≤ 1 →
    On (S i) η ρ v τ → ∀ s : ℝ, s ≤ β * (S i).q → s * ‖v‖ ≤ π * (1 + β) := by
  filter_upwards [On.basic H hL, hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show 0 < (1 - β) / 2 by linarith),
    hL.q_top.eventually_gt_atTop 0] with i a1 a2 a3 η ρ v τ hη hOn s hs
  obtain ⟨-, -, b3, -⟩ := a1 η ρ v τ hη hOn
  rw [Real.rpow_one] at a2
  have a4 : (0 : ℝ) < (S i).q := by exact_mod_cast a3
  have b4 := (hOn.T.bound (by nlinarith) a3).2.1
  have hv := norm_nonneg v
  have b5 : (1 + β) / 2 * (S i).q * ‖v‖ ≤ 2 * π := le_trans (by gcongr; linarith) b4
  have b6 : (S i).q * ‖v‖ * (1 + β) ≤ 4 * π := by linarith
  have b7 : s * ‖v‖ ≤ β * ((S i).q * ‖v‖) := by calc _ ≤ β * (S i).q * ‖v‖ := by gcongr
                                                   _ = _ := by ring
  have b8 : 0 ≤ (S i).q * ‖v‖ := by positivity
  by_contra h
  push Not at h
  nlinarith [Real.pi_pos, sq_nonneg (1 - β), mul_nonneg h0.le b8]

lemma On.lv (H : Fam S r) (hL : Lg S L) {η ρ : ι → ℝ} {v τ : ι → ℂ} (hη : ∀ᶠ i in L, η i ≤ 1)
    (h : ∀ᶠ i in L, On (S i) (η i) (ρ i) (v i) (τ i)) : Tendsto (fun i => (ll (S i).q : ℝ) * ‖v i‖) L (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro δ hδ
  filter_upwards [On.basic H hL, h, hη, hL.rpow_small (show (1 / 10 : ℝ) < 1 by norm_num)
    (show 0 < δ / (8 * π) by have := Real.pi_pos; positivity), hL.qr.eventually_gt_atTop 0] with i a1 a2 a3 a4 a5
  obtain ⟨-, -, -, -, b5, -⟩ := a1 _ _ _ _ a3 a2
  rw [Real.rpow_one] at a4
  have h1 : (ll (S i).q : ℝ) ≤ ((S i).q : ℝ) ^ (1 / 10 : ℝ) := Nat.floor_le (by positivity)
  rw [dist_zero_right, Real.norm_of_nonneg (by positivity)]
  have hπ := Real.pi_pos
  calc _ ≤ δ / (8 * π) * (S i).q * ‖v i‖ := mul_le_mul_of_nonneg_right (h1.trans a4) (norm_nonneg _)
    _ = δ / (8 * π) * ((S i).q * ‖v i‖) := by ring
    _ ≤ δ / (8 * π) * (4 * π) := by gcongr
    _ = δ / 2 := by field_simp; ring
    _ < δ := by linarith

/-- The positions in the chart at `m = ⌊s'⌋`, for `l_* ≤ s' ≤ (1 - ε/2) q`: (17.2) applies at the scale `m` to all
`w(t)` with `s'/2 ≤ t ≤ 2s'`, `t ≤ (1 - ε/4) q`. -/
lemma pkgA (H : Fam S r) (hL : Lg S L) {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1) {η ρ s' : ι → ℝ} {v τ : ι → ℂ}
    (hη : ∀ᶠ i in L, η i ≤ 1) (hOn : ∀ᶠ i in L, On (S i) (η i) (ρ i) (v i) (τ i))
    (hs : ∀ᶠ i in L, (ls (S i).q : ℝ) ≤ s' i ∧ s' i ≤ (1 - ε / 2) * (S i).q) :
    Tendsto (fun i => ⌊s' i⌋₊) L atTop ∧ (∀ᶠ i in L, ‖((⌊s' i⌋₊ : ℕ) : ℂ) * v i‖ ≤ π * (2 - ε / 4)) ∧
    ∀ t : ι → ℝ, (∀ᶠ i in L, s' i / 2 ≤ t i ∧ t i ≤ 2 * s' i ∧ t i ≤ (1 - ε / 4) * (S i).q) →
      (∀ᶠ i in L, (t i / (⌊s' i⌋₊ : ℕ), ((⌊s' i⌋₊ : ℕ) : ℂ) * v i) ∈ Kc (1 / 2) 3 (π * (2 - ε / 4))) ∧
      (∀ᶠ i in L, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * t i))) ∧
      Tendsto (fun i => pos (S i).comp ⌊s' i⌋₊ (v i) ((S i).w (v i) (t i))
        - posW (t i / (⌊s' i⌋₊ : ℕ)) ((⌊s' i⌋₊ : ℕ) * v i)) L (𝓝 0) := by
  have hls : ∀ᶠ i in L, ls (S i).q ≤ ⌊s' i⌋₊ := hs.mono fun i h => Nat.le_floor h.1
  have hmt : Tendsto (fun i => ⌊s' i⌋₊) L atTop := tendsto_atTop_mono' L hls hL.ls_top
  have hsv := On.sv H hL (β := 1 - ε / 4) (by linarith) (by linarith)
  have e1 : 1 + (1 - ε / 4) = 2 - ε / 4 := by ring
  have hmle : ∀ᶠ i in L, ((⌊s' i⌋₊ : ℕ) : ℝ) ≤ s' i := hs.mono fun i h =>
    Nat.floor_le ((Nat.cast_nonneg _).trans h.1)
  have hmv : ∀ᶠ i in L, ‖((⌊s' i⌋₊ : ℕ) : ℂ) * v i‖ ≤ π * (2 - ε / 4) := by
    filter_upwards [hsv, hOn, hs, hη, hmle, hL.qr.eventually_gt_atTop 0] with i a1 a2 a3 a4 a5 a6
    rw [norm_mul, Complex.norm_natCast, ← e1]
    exact a1 _ _ _ _ a4 a2 _ (a5.trans (a3.2.trans (by nlinarith)))
  refine ⟨hmt, hmv, fun t ht => ?_⟩
  have hK : ∀ᶠ i in L, (t i / (⌊s' i⌋₊ : ℕ), ((⌊s' i⌋₊ : ℕ) : ℂ) * v i) ∈ Kc (1 / 2) 3 (π * (2 - ε / 4)) := by
    filter_upwards [hsv, hOn, hη, hmle, ht, hmv, hmt.eventually_ge_atTop 2] with i a1 a2 a3 a4 a5 a6 a7
    have b1 : (2 : ℝ) ≤ (⌊s' i⌋₊ : ℕ) := by exact_mod_cast a7
    have b2 := Nat.lt_floor_add_one (s' i)
    have b3 : (0 : ℝ) < (⌊s' i⌋₊ : ℕ) := by linarith
    refine ⟨⟨by rw [le_div_iff₀ b3]; linarith, by rw [div_le_iff₀ b3]; linarith⟩, a6, ?_⟩
    have := a1 _ _ _ _ a3 a2 _ a5.2.2
    simp only [norm_mul, Complex.norm_natCast]
    rw [e1] at this
    refine le_trans (le_of_eq ?_) this
    field_simp
  obtain ⟨b1, b2⟩ := seq_172 H (hL.k_top H) (by norm_num) (show π * (2 - ε / 4) < 2 * π by nlinarith [Real.pi_pos])
    (J := fun i => ⌊s' i⌋₊) (hL.U_ls hls) (hmt.eventually_gt_atTop 0) hK
  exact ⟨hK, b1, b2⟩

/-- The positions in the chart at `m = ⌈q - s'⌉`, for `(1 - ε/2) q < s' ≤ q - ρ`: (20.3) applies to all points
`w(q - y + r)` with `m/2 ≤ y ≤ 2m`. -/
lemma pkgB (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C)
    {η ρ s' : ι → ℝ} {v τ : ι → ℂ} (hη : ∀ᶠ i in L, η i ≤ 1 / 1000)
    (hOn : ∀ᶠ i in L, On (S i) (η i) (ρ i) (v i) (τ i))
    (hs : ∀ᶠ i in L, (1 - ε / 2) * (S i).q < s' i ∧ s' i ≤ (S i).q - ρ i) :
    Tendsto (fun i => ⌈(S i).q - s' i⌉₊) L atTop ∧
    (∀ᶠ i in L, ‖((⌈(S i).q - s' i⌉₊ : ℕ) : ℂ) * v i‖ ≤ 1 / 100) ∧
    ∀ y : ι → ℕ, ∀ x : ι → ℝ, (∀ᶠ i in L, x i ∈ Icc (0 : ℝ) 1 ∧ ρ i / 2 ≤ y i ∧ (y i : ℝ) ≤ ε * (S i).q ∧
        1 / 3 * ((⌈(S i).q - s' i⌉₊ : ℕ) : ℝ) ≤ y i ∧ (y i : ℝ) ≤ 3 * (⌈(S i).q - s' i⌉₊ : ℕ)) →
      Tendsto y L atTop ∧ (∀ᶠ i in L, ‖(y i : ℂ) * v i‖ ≤ 1 / 10) ∧
      (∀ᶠ i in L, ((y i : ℝ) / (⌈(S i).q - s' i⌉₊ : ℕ), ((⌈(S i).q - s' i⌉₊ : ℕ) : ℂ) * v i) ∈ Kc (1 / 3) 3 1) ∧
      (∀ᶠ i in L, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * ((S i).q - y i + x i)))) ∧
      (∀ᶠ i in L, ‖pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))‖ ≤ 1 / 600 ∧
        ‖pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))‖
          ≤ (η i * ρ i + C * ls (S i).q) / (π * y i)) ∧
      Tendsto (fun i => (S i).comp.e (y i) (v i) / (S i).comp.e ⌈(S i).q - s' i⌉₊ (v i)) L (𝓝 1) ∧
      Tendsto (fun i => pos (S i).comp ⌈(S i).q - s' i⌉₊ (v i) ((S i).w (v i) ((S i).q - y i + x i))
        - posU (y i / (⌈(S i).q - s' i⌉₊ : ℕ)) ((⌈(S i).q - s' i⌉₊ : ℕ) * v i)
        - (S i).comp.e (y i) (v i) / (S i).comp.e ⌈(S i).q - s' i⌉₊ (v i)
          * pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))) L (𝓝 0) := by
  set m : ι → ℕ := fun i => ⌈(S i).q - s' i⌉₊ with hm
  have hη1 : ∀ᶠ i in L, η i ≤ 1 := hη.mono fun i h => h.trans (by norm_num)
  have hk := hL.k_top H
  have hbas := On.basic H hL
  have hρm : ∀ᶠ i in L, ρ i ≤ m i := hs.mono fun i h => (by linarith [h.2] : ρ i ≤ (S i).q - s' i).trans (Nat.le_ceil _)
  have hρt : Tendsto ρ L atTop := tendsto_atTop_mono' L (hOn.mono fun i h => h.lo) (hL.rpow_top (by norm_num))
  have hmt : Tendsto m L atTop := by
    rw [← tendsto_natCast_atTop_iff (R := ℝ)]; exact tendsto_atTop_mono' L hρm hρt
  have hmle : ∀ᶠ i in L, (m i : ℝ) ≤ ε * (S i).q := by
    filter_upwards [hs, hbas, hOn, hη1, (hL.qr.const_mul_atTop h0).eventually_ge_atTop 2] with i a1 a2 a3 a4 a5
    have b1 := (a2 _ _ _ _ a4 a3).1
    have := Nat.ceil_lt_add_one (show 0 ≤ (S i).q - s' i by linarith [a1.2])
    simp only [hm]; linarith [a1.1]
  have hyv : ∀ᶠ i in L, ∀ y : ℕ, ∀ K : ℝ, (y : ℝ) ≤ K * (S i).q → ‖(y : ℂ) * v i‖ ≤ K * (4 * π) := by
    filter_upwards [hbas, hOn, hη1, hL.qr.eventually_gt_atTop 0] with i a2 a3 a4 a5 y K h
    have b1 := (a2 _ _ _ _ a4 a3).2.2.2.2.1
    have hK : 0 ≤ K := by
      by_contra h2; push Not at h2; nlinarith [Nat.cast_nonneg (α := ℝ) y]
    rw [norm_mul, Complex.norm_natCast]
    calc _ ≤ K * (S i).q * ‖v i‖ := by gcongr
      _ = K * ((S i).q * ‖v i‖) := by ring
      _ ≤ _ := by gcongr
  have hmv : ∀ᶠ i in L, ‖(m i : ℂ) * v i‖ ≤ 1 / 100 * (4 * (π / 4)) ∧ ‖(m i : ℂ) * v i‖ ≤ 1 / 100 := by
    filter_upwards [hyv, hmle, hL.rpow_small (show (0:ℝ) < 1 by norm_num) (show 0 < (1:ℝ) / 4000 by norm_num), hs,
      hbas, hOn, hη1, hL.qr.eventually_gt_atTop 0] with i a1 a2 a3 a4 a5 a6 a7 a8
    have b1 := (a5 _ _ _ _ a7 a6).1
    rw [Real.rpow_zero, Real.rpow_one] at a3
    have b2 := Nat.ceil_lt_add_one (show 0 ≤ (S i).q - s' i by linarith [a4.2])
    have b3 : (m i : ℝ) ≤ 3 / 4000 * (S i).q := by
      simp only [hm]; nlinarith [a4.1]
    have := a1 _ _ b3
    constructor <;> nlinarith [Real.pi_lt_d2, Real.pi_pos]
  refine ⟨hmt, hmv.mono fun i h => h.2, fun y x hyx => ?_⟩
  have hyt : Tendsto y L atTop := by
    rw [← tendsto_natCast_atTop_iff (R := ℝ)]
    exact tendsto_atTop_mono' L (hyx.mono fun i h => h.2.1) (hρt.atTop_div_const two_pos)
  have hyv' : ∀ᶠ i in L, ‖(y i : ℂ) * v i‖ ≤ 1 / 10 := by
    filter_upwards [hyv, hyx] with i a1 a2
    refine (a1 _ _ a2.2.2.1).trans ?_
    nlinarith [Real.pi_lt_d2, Real.pi_pos]
  have hK : ∀ᶠ i in L, ((y i : ℝ) / m i, (m i : ℂ) * v i) ∈ Kc (1 / 3) 3 1 := by
    filter_upwards [hmv, hyv', hyx, hmt.eventually_gt_atTop 0] with i a1 a2 a3 a4
    have b1 : (0 : ℝ) < m i := by exact_mod_cast a4
    refine ⟨⟨by rw [le_div_iff₀ b1]; exact a3.2.2.2.1, by rw [div_le_iff₀ b1]; exact a3.2.2.2.2⟩, by
      simp only; linarith [a1.2], ?_⟩
    simp only [norm_mul, Complex.norm_natCast] at a2 ⊢
    rw [show (y i : ℝ) / m i * (m i * ‖v i‖) = y i * ‖v i‖ by field_simp]; linarith
  have hOn' : ∀ᶠ i in L, On (S i) (1 / 1000) (ρ i) (v i) (τ i) := by
    filter_upwards [hOn, hη, hbas] with i a1 a2 a3
    exact a1.mono a2 (a3 _ _ _ _ (a2.trans (by norm_num)) a1).1.le
  have hpi : (1 : ℝ) < π := by linarith [Real.pi_gt_three]
  have hpos : ∀ᶠ i in L, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * ((S i).q - y i + x i))) ∧
      ‖pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))‖ ≤ 1 / 600 ∧
        ‖pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))‖
          ≤ (η i * ρ i + C * ls (S i).q) / (π * y i) := by
    filter_upwards [h203, hOn', hyx, hOn, hyt.eventually_gt_atTop 0] with i a1 a2 a3 a4 a5
    obtain ⟨⟨b1, b2⟩, b3⟩ := a1 _ _ _ a2 (y i) a3.2.1 a3.2.2.1
    obtain ⟨b4, b5, b6⟩ := b3 (x i) a3.1
    refine ⟨b4, b5, ?_⟩
    refine pos_of_A b1 (by exact_mod_cast a5) (b2.trans (by linarith [Passage.cw_pos]))
      (by rw [mem_ball_zero_iff]; linarith) ?_
    have := norm_le_norm_add_norm_sub' ((S i).comp.A (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))) (τ i)
    linarith [a4.tau]
  obtain ⟨c1, c2⟩ := seq_change H hk (ε := 1) one_pos (by linarith) hyt hmt (r' := 1 / 3) (by norm_num) (by norm_num)
    (hyx.mono fun i h => h.2.2.2.1) (hyx.mono fun i h => by linarith [h.2.2.2.2])
    (hyv'.mono fun i h => h.trans (by linarith)) (hmv.mono fun i h => h.2.trans (by linarith))
  refine ⟨hyt, hyv', hK, hpos.mono fun i h => h.1, hpos.mono fun i h => h.2, c1, c2.congr' ?_⟩
  filter_upwards [seq_e H hk (ε := 1) one_pos (by linarith) hyt (hyv'.mono fun i h => h.trans (by linarith))]
    with i a1
  rw [pos_change (J := m i) a1.2]; ring

end

end MLC.SibP
