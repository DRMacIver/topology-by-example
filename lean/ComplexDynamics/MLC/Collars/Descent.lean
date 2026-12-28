/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Depth
public import MLC.Collars.Scale

@[expose] public section

/-! # Collars, Descent

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
open Cyc (E)
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a b : ℝ}

/-- points close to a point of the collar, in the chart, have parameters close to its parameter -/
lemma par_near (hC : 0 < C) (hS : Schottky) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) : ∃ d > 0, ∀ᶠ x in lim C Λ,
    ∀ ω, ω.re ∈ Icc 0 (2 * π) → ω.im ∈ Icc a b → ∀ z, ‖x.1.chart x.2.2 x.2.1 z - x.1.chart x.2.2 x.2.1 (x.1.par x.2.2 x.2.1 ω)‖ ≤ d →
      ∃ ω', x.1.par x.2.2 x.2.1 ω' = z ∧ ‖ω' - ω‖ ≤ ε := by
  have hpi := Real.pi_pos
  obtain ⟨d, hd, H⟩ := par_inv (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha one_pos
  refine ⟨min d (ε / (4 * π + 1)), by positivity, ?_⟩
  filter_upwards [H, lim_s Λ] with x h1 hs ω hre him z hz
  obtain ⟨ω', h2, h3⟩ := h1 ω hre him _ (hz.trans (min_le_left _ _))
  refine ⟨ω', ?_, ?_⟩
  · rw [h2, mul_sub]
    have e1 := of_chart (Z := x.1) hs x.2.2 z
    have e2 := of_chart (Z := x.1) hs x.2.2 (x.1.par x.2.2 x.2.1 ω)
    linear_combination e1 - e2
  · have h4 := hz.trans (min_le_right _ _)
    rw [le_div_iff₀ (by positivity)] at h4
    set u := x.1.chart x.2.2 x.2.1 z - x.1.chart x.2.2 x.2.1 (x.1.par x.2.2 x.2.1 ω)
    have h5 := norm_add_le (ω' - ω - D₀ ω * u) (D₀ ω * u)
    rw [sub_add_cancel, norm_mul] at h5
    have h6 := norm_D₀_le (ω := ω) (by linarith [him.1])
    nlinarith [norm_nonneg u, mul_le_mul_of_nonneg_right h6 (norm_nonneg u)]

/-- `μ = e^{-r/J}` -/
lemma exp_scale {J : ℝ} (r : ℝ) : exp (-(r : ℂ) / J) = (Real.exp (-1 / (J / r)) : ℂ) := by
  push_cast; congr 1
  rw [div_div_eq_mul_div]; ring

/-- **Lemma 17.3 (change of scale)**. Let `y` be a moving point that lies at `μ = e^{-1/J}` on the panel of the edge `(w_i, w_{i+h})` at
level `λ`. (a) it lies within `ε` of the middle at level `λ`; (b) at `μ = e^{-2/J}` it lies within `ε` of the middle at level `2λ` of
the same edge, in its chart, and it has a level within `ε` of `2λ`. (`J / 2` is the scale of `e^{-2/J}`.) -/
theorem lemma_17_3 (hC : 0 < C) (hS : Schottky) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ y, Mov Z y → ∀ i, ∀ χ ∈ Icc (0 : ℝ) (2 * π),
      ∀ lam ∈ Icc a b, y (Real.exp (-1 / J)) = Z.par i (sJ J) (χ + lam * I) →
        (|χ - π| ≤ ε ∧ ‖Z.chart i (sJ J) (y (Real.exp (-1 / J))) - Z.chart i (sJ J) (Z.par i (sJ J) (π + lam * I))‖ ≤ ε) ∧
        ‖Z.chart i (sJ (J / 2)) (y (Real.exp (-1 / (J / 2)))) - Z.chart i (sJ (J / 2)) (Z.par i (sJ (J / 2)) (π + (2 * lam : ℝ) * I))‖ ≤ ε ∧
        ∃ ω, y (Real.exp (-1 / (J / 2))) = Z.par i (sJ (J / 2)) ω ∧ ‖ω - (π + (2 * lam : ℝ) * I)‖ ≤ ε := by
  have hpi := Real.pi_pos
  obtain ⟨d, hd, Hd⟩ := par_near (C := C) (Λ := Λ) hC hS (a := 2 * a) (b := 2 * b) (ε := ε) (by positivity) hε
  obtain ⟨N₀, J₀, h0, H0⟩ := real_cutoff Hd
  set e := min d ε
  have he : 0 < e := by positivity
  obtain ⟨N₁, J₁, h1, H1⟩ := change_of_scale (C := C) (Λ := Λ) hC hS (a := a) (b := b) (ε := e / 2) ha (by positivity) (α := -1) (by simp)
  obtain ⟨N₂, J₂, h2, H2⟩ := change_of_scale (C := C) (Λ := Λ) hC hS (a := a) (b := b) (ε := e / 2) ha (by positivity) (α := -(2 : ℝ))
    (by simp)
  obtain ⟨N₃, J₃, h3, H3⟩ := real_cutoff (par_close (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha (half_pos he) 1)
  obtain ⟨N₄, J₄, h4, H4⟩ := real_cutoff (par_close (C := C) (Λ := Λ) hC hS (a := 2 * a) (b := 2 * b) (by positivity) (half_pos he) 1)
  refine ⟨max N₀ (max N₁ (max N₂ (max N₃ N₄))), max (2 * J₀) (max J₁ (max J₂ (max J₃ (2 * J₄)))),
    by linarith [le_max_left (2 * J₀) (max J₁ (max J₂ (max J₃ (2 * J₄))))], fun Z hk J hJ y hy i χ hχ lam hl heq => ?_⟩
  simp only [max_le_iff] at hk hJ
  obtain ⟨k0, k1, k2, k3, k4⟩ := hk
  obtain ⟨g0, g1, g2, g3, g4⟩ := hJ
  have hJ0 : 0 < J := by linarith
  have hee : e ≤ ε := min_le_right _ _
  have p1 := H1 Z k1 J g1 y hy i χ hχ lam hl heq
  have p2 := (H2 Z k2 J g2 y hy i χ hχ lam hl heq).2
  have e1 : exp (-1 / (J : ℂ)) = (Real.exp (-1 / J) : ℂ) := by push_cast; rfl
  rw [gA, sA_neg_one hJ0, e1, show (π : ℂ) - I * lam * -1 = π + lam * I by ring] at p1
  rw [gA, sA_scale hJ0 two_pos, exp_scale, show (π : ℂ) - I * lam * -(2 : ℝ) = π + (2 * lam : ℝ) * I by push_cast; ring] at p2
  have hmid : |((π : ℂ) + lam * I).re| ≤ 2 * π * (1 : ℕ) := by simp [abs_of_pos hpi]; linarith
  have hmid2 : |((π : ℂ) + (2 * lam : ℝ) * I).re| ≤ 2 * π * (1 : ℕ) := by simp [abs_of_pos hpi]; linarith
  have hl2 : ((π : ℂ) + (2 * lam : ℝ) * I).im ∈ Icc (2 * a) (2 * b) := by
    have : ((π : ℂ) + (2 * lam : ℝ) * I).im = 2 * lam := by simp
    rw [this]; constructor <;> linarith [hl.1, hl.2]
  have p3 := (H3 Z k3 J g3 i).1 _ hmid (by simpa using hl)
  have p4 := (H4 Z k4 (J / 2) (by linarith) i).1 _ hmid2 hl2
  simp only at p3 p4
  have p5 := norm_sub_le_norm_sub_add_norm_sub (Z.chart i (sJ (J / 2)) (y (Real.exp (-1 / (J / 2))))) (X₀ (π + (2 * lam : ℝ) * I))
    (Z.chart i (sJ (J / 2)) (Z.par i (sJ (J / 2)) (π + (2 * lam : ℝ) * I)))
  rw [norm_sub_rev (X₀ _)] at p5
  have p6 := norm_sub_le_norm_sub_add_norm_sub (Z.chart i (sJ J) (y (Real.exp (-1 / J)))) (X₀ (π + lam * I))
    (Z.chart i (sJ J) (Z.par i (sJ J) (π + lam * I)))
  rw [norm_sub_rev (X₀ _)] at p6
  refine ⟨⟨by linarith [p1.1], by linarith [p1.2]⟩, by linarith, ?_⟩
  obtain ⟨ω, q1, q2⟩ := H0 Z k0 (J / 2) (by linarith) i _ (show ((π : ℂ) + (2 * lam : ℝ) * I).re ∈ Icc 0 (2 * π) by
    have : ((π : ℂ) + (2 * lam : ℝ) * I).re = π := by simp
    rw [this]; constructor <;> linarith) hl2 (y (Real.exp (-1 / (J / 2)))) (by
      have := min_le_left d ε; simp only; linarith)
  exact ⟨ω, q1.symm, q2⟩

/-! ## The descent, Lemma 17.8 -/

/-- the images `F^m(y)` of a moving point, as moving points -/
structure MovSeq (Z : Cyc C Λ) (Y : ℕ → ℂ → ℂ) : Prop where
  mov : ∀ m, Mov Z (Y m)
  step : ∀ m, ∀ s : ℂ, s.re < Λ → ‖1 + exp s‖ < 1 → Y (m + 1) (1 + exp s) = Z.F s (Y m (1 + exp s))

lemma MovSeq.shift {Y : ℕ → ℂ → ℂ} (h : MovSeq Z Y) (m : ℕ) : MovSeq Z fun q => Y (m + q) :=
  ⟨fun q => h.mov (m + q), fun q s hs hs' => h.step (m + q) s hs hs'⟩

lemma one_add_exp_sJ {J : ℝ} (hJ : 0 < J) : 1 + exp (sJ J) = (Real.exp (-1 / J) : ℂ) ∧ ‖1 + exp (sJ J)‖ < 1 := by
  have h1 := one_add_exp_sA hJ (a := -1) (by simp)
  rw [sA_neg_one hJ] at h1
  exact ⟨by rw [h1.1]; push_cast; rfl, h1.2⟩

lemma MovSeq.stepJ {Y : ℕ → ℂ → ℂ} (h : MovSeq Z Y) {J : ℝ} (hJ : 0 < J) (hs : (sJ J).re < Λ) (m : ℕ) :
    Y (m + 1) (Real.exp (-1 / J)) = Z.ret1 J (Y m (Real.exp (-1 / J))) := by
  have := h.step m (sJ J) hs (one_add_exp_sJ hJ).2
  rwa [(one_add_exp_sJ hJ).1] at this

/-- **Lemma 17.8, one halving of the scale**: from the scale `L` to `L/2`, with at most `(λ + 5δ)L/2` turns. -/
theorem halving (hC : 0 < C) (hS : Schottky) {lam δ : ℝ} (hδ : 0 < δ) (hδl : 10 * δ < lam) :
    ∃ (N : ℕ) (J₁ : ℝ), 1 ≤ J₁ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ L, 2 * J₁ ≤ L → ∀ Y, MovSeq Z Y → ∀ i ω,
      ω.im ∈ Icc (lam - δ) (lam + δ) → Y 0 (Real.exp (-1 / L)) = Z.par i (sJ L) ω →
        ∃ m : ℕ, m ≤ (lam + 5 * δ) * (L / 2) ∧ ∃ ω', Y m (Real.exp (-1 / (L / 2))) = Z.par i (sJ (L / 2)) ω' ∧
          ω'.im ∈ Icc (lam - δ) lam := by
  have hpi := Real.pi_pos
  set e := min (1 / 2) (δ / (lam + 4 * δ))
  have hl4 : 0 < lam + 4 * δ := by linarith
  have he : 0 < e := by positivity
  have he1 : e ≤ 1 / 2 := min_le_left _ _
  have he2 : e * (lam + 4 * δ) ≤ δ := by
    have := min_le_right (1 / 2) (δ / (lam + 4 * δ)); rwa [le_div_iff₀ hl4] at this
  obtain ⟨N₁, J₁, h1, H1⟩ := lemma_17_3 (C := C) (Λ := Λ) hC hS (a := lam - δ) (b := lam + δ) (ε := δ) (by linarith) hδ
  obtain ⟨N₂, J₂, h2, H2⟩ := lemma_17_2_b' (C := C) (Λ := Λ) hC hS (a := lam / 2) (b := 3 * lam) (ε := e) (by linarith) he
  obtain ⟨N₃, J₃, h3, H3⟩ := real_cutoff (lim_s (C := C) Λ)
  refine ⟨max N₁ (max N₂ N₃), max J₁ (max J₂ (max J₃ (2 / δ))), h1.trans (le_max_left _ _), fun Z hk L hL Y hY i ω hω heq => ?_⟩
  simp only [max_le_iff] at hk
  have hL' : max J₁ (max J₂ (max J₃ (2 / δ))) ≤ L / 2 := by linarith
  simp only [max_le_iff] at hL'
  obtain ⟨g1, g2, g3, g4⟩ := hL'
  have hL0 : 0 < L / 2 := by linarith
  have hsL := H3 Z hk.2.2 (L / 2) g3 0
  simp only at hsL
  rw [div_le_iff₀ hδ] at g4
  -- the change of scale
  obtain ⟨p, ω₁, rfl, hre, him⟩ := re_red ω
  rw [par_shift] at heq
  have e1 : ω₁ = ω₁.re + ω₁.im * I := (re_add_im ω₁).symm
  rw [e1] at heq
  obtain ⟨-, -, ω₂, q1, q2⟩ := H1 Z hk.1 L (by linarith) (Y 0) (hY.mov 0) _ ω₁.re hre ω₁.im (by rw [him]; exact hω) heq
  have q3 := (abs_im_le_norm _).trans q2
  have q4 : (ω₂ - (π + (2 * ω₁.im : ℝ) * I)).im = ω₂.im - 2 * ω₁.im := by simp
  rw [q4] at q3
  have q5 := abs_le.1 q3
  rw [him] at q5
  -- the turns at the scale `L / 2`
  have turns : ∀ q : ℕ, ∀ (Y : ℕ → ℂ → ℂ), MovSeq Z Y → ∀ ω, Y 0 (Real.exp (-1 / (L / 2))) = Z.par (i + p * Z.h) (sJ (L / 2)) ω →
      lam - δ ≤ ω.im → ω.im ≤ 3 * lam → ω.im ≤ lam + q * ((1 - e) / (L / 2)) →
        ∃ m ≤ q, ∃ ω', Y m (Real.exp (-1 / (L / 2))) = Z.par (i + p * Z.h) (sJ (L / 2)) ω' ∧ ω'.im ∈ Icc (lam - δ) lam := by
    intro q
    induction q with
    | zero => intro Y hY ω h1 h2 h3 h4; exact ⟨0, le_rfl, ω, h1, h2, by simpa using h4⟩
    | succ q ih =>
      intro Y hY ω h1 h2 h3 h4
      by_cases h5 : ω.im ≤ lam
      · exact ⟨0, by omega, ω, h1, h2, h5⟩
      · push Not at h5
        obtain ⟨ω', h6, h7⟩ := H2 Z hk.2.1 (L / 2) g2 (i + p * Z.h) ω ⟨by linarith, h3⟩ 1 ⟨zero_le_one, le_rfl⟩
        rw [← h1, ofReal_one, one_mul, add_sub_cancel, ← hY.stepJ hL0 hsL] at h6
        have h8 := (abs_im_le_norm _).trans h7
        have h9 : (ω' - (ω - (1 / (L / 2) : ℝ) * I)).im = ω'.im - ω.im + 1 / (L / 2) := by
          rw [sub_im, sub_im, im_ofReal_mul, I_im, mul_one]; ring
        rw [h9] at h8
        have h10 := abs_le.1 h8
        have h11 : (1 - e) / (L / 2) = 1 / (L / 2) - e * (1 / (L / 2)) := by ring
        have h12 : 0 < 1 / (L / 2) := by positivity
        have h13 : 1 / (L / 2) + e * (1 / (L / 2)) ≤ δ := by
          have : 1 / (L / 2) ≤ δ / 2 := by rw [div_le_iff₀ hL0]; linarith
          nlinarith
        have h14 : e * (1 / (L / 2)) ≤ 1 / 2 * (1 / (L / 2)) := by gcongr
        obtain ⟨m, hm, ω'', r1, r2⟩ := ih (fun q => Y (1 + q)) (hY.shift 1) ω' (by simpa using h6.symm) (by linarith) (by linarith)
          (by push_cast at h4; linarith)
        exact ⟨1 + m, by omega, ω'', r1, r2⟩
  set q := ⌈(lam + 3 * δ) * (L / 2) / (1 - e)⌉₊
  have hq1 : (lam + 3 * δ) * (L / 2) / (1 - e) ≤ q := Nat.le_ceil _
  have hpos : 0 ≤ (lam + 3 * δ) * (L / 2) / (1 - e) := div_nonneg (mul_nonneg (by linarith) hL0.le) (by linarith)
  have hq2 : (q : ℝ) < (lam + 3 * δ) * (L / 2) / (1 - e) + 1 := Nat.ceil_lt_add_one hpos
  have hq3 : (q : ℝ) ≤ (lam + 5 * δ) * (L / 2) := by
    have r1 : (lam + 3 * δ) * (L / 2) / (1 - e) ≤ (lam + 4 * δ) * (L / 2) := by
      rw [div_le_iff₀ (by linarith)]
      have : lam + 3 * δ ≤ (lam + 4 * δ) * (1 - e) := by linarith
      nlinarith
    linarith
  obtain ⟨m, hm, ω', r1, r2⟩ := turns q Y hY ω₂ q1 (by linarith [hω.1]) (by linarith [hω.2]) (by
    rw [div_le_iff₀ (by linarith)] at hq1
    have : (lam + 3 * δ) ≤ q * ((1 - e) / (L / 2)) := by rw [← mul_div_assoc, le_div_iff₀ hL0]; exact hq1
    linarith [hω.2])
  refine ⟨m, le_trans (by exact_mod_cast hm) hq3, ω' + 2 * π * p, by rw [par_shift]; exact r1, by simpa using r2⟩

/-- **Lemma 17.8 (descent)**. The levels are reset at every halving, so the errors do not add up, and the total number of turns is at most
`(λ + 5δ)L`. The cutoffs `N`, `J₁` depend on `λ` and `δ` only, not on the component or on the number of halvings. -/
theorem lemma_17_8 (hC : 0 < C) (hS : Schottky) {lam δ : ℝ} (hδ : 0 < δ) (hδl : 10 * δ < lam) :
    ∃ (N : ℕ) (J₁ : ℝ), 1 ≤ J₁ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J₀, J₁ ≤ J₀ → ∀ L, J₀ ≤ L → ∀ Y, MovSeq Z Y → ∀ i ω,
      ω.im ∈ Icc (lam - δ) (lam + δ) → Y 0 (Real.exp (-1 / L)) = Z.par i (sJ L) ω →
        ∃ L' ∈ Ico J₀ (2 * J₀), ∃ m : ℕ, m ≤ (lam + 5 * δ) * L ∧ ∃ ω', Y m (Real.exp (-1 / L')) = Z.par i (sJ L') ω' ∧
          ω'.im ∈ Icc (lam - δ) (lam + δ) := by
  obtain ⟨N, J₁, h1, H⟩ := halving (C := C) (Λ := Λ) hC hS hδ hδl
  refine ⟨N, J₁, h1, fun Z hk J₀ hJ₀ => ?_⟩
  have hJ0 : 0 < J₀ := by linarith
  have main : ∀ p : ℕ, ∀ L, J₀ ≤ L → L < 2 ^ p * (2 * J₀) → ∀ Y, MovSeq Z Y → ∀ i ω,
      ω.im ∈ Icc (lam - δ) (lam + δ) → Y 0 (Real.exp (-1 / L)) = Z.par i (sJ L) ω →
        ∃ L' ∈ Ico J₀ (2 * J₀), ∃ m : ℕ, m ≤ (lam + 5 * δ) * L ∧ ∃ ω', Y m (Real.exp (-1 / L')) = Z.par i (sJ L') ω' ∧
          ω'.im ∈ Icc (lam - δ) (lam + δ) := by
    intro p
    induction p with
    | zero =>
      intro L hL hL2 Y hY i ω hω heq
      exact ⟨L, ⟨hL, by simpa using hL2⟩, 0, by push_cast; exact mul_nonneg (by linarith) (by linarith), ω, heq, hω⟩
    | succ p ih =>
      intro L hL hL2 Y hY i ω hω heq
      by_cases hs : L < 2 * J₀
      · exact ⟨L, ⟨hL, hs⟩, 0, by push_cast; exact mul_nonneg (by linarith) (by linarith), ω, heq, hω⟩
      · push Not at hs
        obtain ⟨m, hm, ω', h2, h3⟩ := H Z hk L (by linarith) Y hY i ω hω heq
        obtain ⟨L', hL', m', hm', ω'', h4, h5⟩ := ih (L / 2) (by linarith) (by rw [pow_succ] at hL2; linarith) _ (hY.shift m) i ω'
          ⟨h3.1, by linarith [h3.2]⟩ (by simpa using h2)
        exact ⟨L', hL', m + m', by push_cast; linarith, ω'', h4, h5⟩
  intro L hL
  obtain ⟨p, hp⟩ := pow_unbounded_of_one_lt (L / (2 * J₀)) (one_lt_two (α := ℝ))
  rw [div_lt_iff₀ (by positivity)] at hp
  exact main p L hL hp

end Cyc
end MLC.Near
