/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Arcs
public import MLC.Collars.Filling

@[expose] public section

/-! # Collars, Multipliers

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ}

/-! ## The collars at one real multiplier -/

/-- `i` and `j` belong to the same vertex -/
def Same (Z : Cyc C Λ) (i j : ℤ) : Prop := ∃ m : ℤ, (Z.n : ℤ) ∣ j - (i + m * Z.h)

lemma Same.refl (i : ℤ) : Z.Same i i := ⟨0, by simp⟩

lemma Same.symm {i j : ℤ} (h : Z.Same i j) : Z.Same j i := by
  obtain ⟨m, hm⟩ := h
  exact ⟨-m, by rw [show i - (j + -m * Z.h) = -(j - (i + m * Z.h)) by ring, dvd_neg]; exact hm⟩

lemma Same.trans {i j l : ℤ} (h : Z.Same i j) (h' : Z.Same j l) : Z.Same i l := by
  obtain ⟨m, hm⟩ := h
  obtain ⟨m', hm'⟩ := h'
  exact ⟨m + m', by have := dvd_add hm hm'; rwa [show j - (i + m * Z.h) + (l - (j + m' * Z.h)) = l - (i + (m + m') * Z.h) by ring] at this⟩

lemma Same.shift (i m : ℤ) : Z.Same i (i + m * Z.h) := ⟨m, by simp⟩

/-- the closed curve `Γ_R`, `R = e^λ`, at the vertex of `w_i` (`curve_eq_arcs` gives the paper's description) -/
def curve (Z : Cyc C Λ) (i : ℤ) (s : ℂ) (lam : ℝ) : Set ℂ := {z | ∃ ω : ℂ, ω.im = lam ∧ z = Z.par i s ω}

/-- the closed inside of `Γ_R` -/
def inside (Z : Cyc C Λ) (i : ℤ) (s : ℂ) (lam : ℝ) : Set ℂ := fill (Z.curve i s lam)

/-- `Γ_R` is the union of the `k` arcs of level `λ` at the vertex, each in the chart of its edge -/
lemma curve_eq_arcs (hs : s.re < Λ) (i : ℤ) (lam : ℝ) : Z.curve i s lam =
    ⋃ m ∈ Finset.range Z.k, (fun χ : ℝ => Z.w (i + (m : ℤ) * Z.h) s + Z.δ (i + (m : ℤ) * Z.h) s * Z.arc (i + (m : ℤ) * Z.h) s (χ + lam * I)) ''
      Icc 0 (2 * π) := by
  have hpi : 0 < 2 * π := by positivity
  have hk : (0 : ℤ) < Z.k := by have := Z.two_le; omega
  have key : ∀ (m : ℤ) (χ : ℝ), χ ∈ Icc 0 (2 * π) → Z.par (i + m * Z.h) s (χ + lam * I) =
      Z.w (i + m * Z.h) s + Z.δ (i + m * Z.h) s * Z.arc (i + m * Z.h) s (χ + lam * I) := fun m χ h => by
    have := par_piece (Z := Z) hs (i + m * Z.h) 0 (ω := χ + lam * I) (by simpa using h.1) (by simpa using h.2)
    simpa using this
  ext z
  simp only [mem_iUnion, exists_prop, Finset.mem_range]
  constructor
  · rintro ⟨ω, hω, rfl⟩
    obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
    have e1 := Int.emod_nonneg m hk.ne'
    have e2 := Int.emod_lt_of_pos m hk
    have e3 : (Z.n : ℤ) ∣ (i + m * Z.h) - (i + m % Z.k * Z.h) := by
      have h1 : (i + m * (Z.h : ℤ)) - (i + m % Z.k * Z.h) = m / Z.k * (Z.k * Z.h) := by
        have := Int.emod_add_mul_ediv m Z.k; linear_combination -(Z.h : ℤ) * this
      rw [h1]; exact Dvd.dvd.mul_left Z.kh _
    refine ⟨(m % Z.k).toNat, by omega, ω₁.re, hre, ?_⟩
    have e4 : ((ω₁.re : ℝ) : ℂ) + lam * I = ω₁ := by
      apply Complex.ext
      · simp
      · rw [him, hω]; simp
    rw [Int.toNat_of_nonneg e1]
    simp only
    rw [← key _ _ hre, e4, par_shift, par_congr e3]
  · rintro ⟨m, -, χ, hχ, rfl⟩
    refine ⟨χ + lam * I + 2 * π * (m : ℤ), by simp, ?_⟩
    simp only
    rw [par_shift, key _ _ hχ]

lemma curve_same {i j : ℤ} (h : Z.Same i j) (s : ℂ) (lam : ℝ) : Z.curve j s lam = Z.curve i s lam := by
  obtain ⟨m, hm⟩ := h
  ext z
  constructor
  · rintro ⟨ω, hω, rfl⟩
    exact ⟨ω + 2 * π * m, by simpa using hω, by rw [par_shift, par_congr hm]⟩
  · rintro ⟨ω, hω, rfl⟩
    refine ⟨ω - 2 * π * m, by simpa using hω, ?_⟩
    rw [par_congr hm, ← par_shift, sub_add_cancel]

lemma inside_same {i j : ℤ} (h : Z.Same i j) (s : ℂ) (lam : ℝ) : Z.inside j s lam = Z.inside i s lam := by
  rw [inside, inside, curve_same h]

/-- What Sections 15 and 17.2 give at one real multiplier `μ = 1 - κ` for the levels in `[a, b]`; `c` is a level between. -/
structure Good (Z : Cyc C Λ) (s : ℂ) (a c b : ℝ) : Prop where
  hs : s.re < Λ
  a_pos : 0 < a
  ac : a < c
  cb : c ≤ b
  real : ∃ κ : ℝ, 0 < κ ∧ κ < 1 ∧ 2 * κ ≤ c - a ∧ exp s = -κ
  inj : ∀ (i j : ℤ) (ω ω' : ℂ), ω.im ∈ Icc a b → ω'.im ∈ Icc a b → Z.par i s ω = Z.par j s ω' →
    ∃ m : ℤ, (Z.n : ℤ) ∣ j - (i + m * Z.h) ∧ ω = ω' + 2 * π * m
  inv : ∀ (i : ℤ) (ω : ℂ), ω.im ∈ Icc a b → ∀ ε > 0, ∃ d > 0, ∀ v : ℂ, ‖v‖ < d →
    ∃ ω', ‖ω' - ω‖ < ε ∧ Z.par i s ω' = Z.par i s ω + v
  cont : ∀ i, ContinuousOn (Z.par i s) {ω | ω.im ∈ Icc a b}
  mid : ∀ (i : ℤ) (lam : ℝ), lam ∈ Icc a b → ∀ ε > 0, ∃ τ > 0, ∀ t : ℝ, |t| ≤ τ → ∃ ω',
    Z.par i s ω' = Z.par i s (π + lam * I) + Z.δ i s * (t * I) ∧ |ω'.im - lam| < ε ∧ (0 < t → lam < ω'.im) ∧
      (t < 0 → ω'.im < lam)
  side : ∀ (i : ℤ) (lam : ℝ), lam ∈ Icc a b → ∀ᶠ τ : ℝ in 𝓝 0,
    0 ≤ ((Z.chart i s (Z.par i s (π + τ + lam * I)) - Z.chart i s (Z.par i s (π + lam * I))).re - τ / 100) * τ
  step : ∀ (i : ℤ) (ω : ℂ), ω.im ∈ Icc a b → ∀ t : ℝ, |t| ≤ 1 → ∃ ω', Z.par i s ω' = Z.par i s ω
    + t * ((f (Z.c s))^[Z.n] (Z.par i s ω) - Z.par i s ω) ∧ ‖ω' - ω - I * exp s * t‖ ≤ 1 / 2 * ‖exp s * t‖
  low : ∀ i : ℤ, ∃ S : Set ℂ, IsPreconnected S ∧ Z.w i s ∈ S ∧ (∃ ω', Z.par i s ω' ∈ S ∧ a ≤ ω'.im ∧ ω'.im < c) ∧
    ∀ (j : ℤ) (ω : ℂ), ω.im ∈ Icc c b → Z.par j s ω ∉ S

lemma D₀_mid (lam : ℝ) : D₀ (π + lam * I) = ((2 * π * (1 - Real.exp (-lam)) : ℝ) : ℂ) := by
  rw [D₀, show I * (π + lam * I) = π * I + (-lam : ℝ) by push_cast; linear_combination (lam : ℂ) * I_sq, exp_add, exp_pi_mul_I,
    ← ofReal_exp]
  push_cast; ring

set_option maxHeartbeats 1000000 in
/-- **The collars exist for large `k` and `J`**, with cutoffs that do not depend on the component. -/
theorem good_eventually (hC : 0 < C) (hS : Schottky) {a c b : ℝ} (ha : 0 < a) (hac : a < c) (hcb : c ≤ b) :
    ∀ᶠ x in lim C Λ, (∃ κ : ℝ, 0 < κ ∧ exp x.2.1 = -κ) → Good x.1 x.2.1 a c b := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hq1 : Real.exp (-a) < 1 := by rw [Real.exp_lt_one_iff]; linarith
  set β := 2 * π * (1 - Real.exp (-a))
  have hβ : 0 < β := by have : 0 < 1 - Real.exp (-a) := by linarith
                        positivity
  have hca : 0 < c - a := by linarith
  -- a level between `a` and `c`
  set l₁ := (a + c) / 2
  have hl₁ : a < l₁ ∧ l₁ < c := ⟨by simp only [l₁]; linarith, by simp only [l₁]; linarith⟩
  have hη : 0 < Real.exp c - Real.exp l₁ := by linarith [Real.exp_lt_exp.2 hl₁.2]
  set t₁ := Real.log (1 + Real.exp l₁) / (2 * π)
  have ht₁ : 0 ≤ t₁ := div_nonneg (Real.log_nonneg (by linarith [Real.exp_pos l₁])) (by positivity)
  have hXl : X₀ (l₁ * I) = t₁ * I := by
    have e : I * (l₁ * I) = ((-l₁ : ℝ) : ℂ) := by push_cast; linear_combination (l₁ : ℂ) * I_sq
    have e2 : Real.log (1 + Real.exp l₁) = l₁ + Real.log (1 + Real.exp (-l₁)) := by
      have : 1 + Real.exp l₁ = Real.exp l₁ * (1 + Real.exp (-l₁)) := by rw [mul_add, ← Real.exp_add]; simp [add_comm]
      rw [this, Real.log_mul (Real.exp_pos _).ne' (by positivity), Real.log_exp]
    rw [X₀, e, ← ofReal_exp, ← ofReal_one, ← ofReal_add, ← ofReal_log (by positivity)]
    simp only [t₁]; rw [e2]; push_cast; ring
  obtain ⟨d, hd, H1⟩ := par_inv (C := C) (Λ := Λ) hC hS (a := a) (b := b) (ε := min 1 (β / 2)) ha (by positivity)
  obtain ⟨ρ, hρ, Hρ⟩ := X₀_approx (a := a) (ε := 1 / 100) ha (by norm_num)
  have ev := ((((((H1.and (par_inj (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha)).and
    (par_close (C := C) (Λ := Λ) hC hS (b := b) (ε := min (1 / 100) (min d ((c - a) / (8 * (4 * π + 1))))) ha (by positivity) 2)).and
    (par_step (C := C) (Λ := Λ) hC hS (a := a) (b := b) (ε := 1 / 2) ha (by norm_num))).and
    (par_below (C := C) (Λ := Λ) hC hS (a := a) (b := b) (A := t₁) ha hη)).and (lim_s Λ)).and
    (lim_s (Real.log (min (1 / 2) ((c - a) / 2)))))
  filter_upwards [all_index ev] with x hx hreal
  obtain ⟨Z, s, i₀⟩ := x
  simp only at hx hreal ⊢
  obtain ⟨κ, hκ, hκe⟩ := hreal
  have hs : s.re < Λ := (hx 0).1.2
  have hκs : κ < min (1 / 2) ((c - a) / 2) := by
    have h1 := (hx 0).2
    have h2 : 0 < min (1 / 2) ((c - a) / 2) := by positivity
    have h3 : ‖exp s‖ = κ := by rw [hκe, norm_neg, norm_real, Real.norm_of_nonneg hκ.le]
    rw [← h3, norm_exp, ← Real.exp_log h2]; exact Real.exp_lt_exp.2 h1
  have hinv : ∀ (i : ℤ) (ω : ℂ), ω.im ∈ Icc a b → ∀ ε > 0, ∃ d > 0, ∀ v : ℂ, ‖v‖ < d →
      ∃ ω', ‖ω' - ω‖ < ε ∧ Z.par i s ω' = Z.par i s ω + v := by
    intro i ω hω ε hε
    obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
    rw [← him] at hω
    have h0 := norm_pos_iff.2 (δ_ne (Z := Z) hs (i + m * Z.h))
    refine ⟨‖Z.δ (i + m * Z.h) s‖ * min d (ε / (4 * π + 2)), by positivity, fun v hv => ?_⟩
    have hu : ‖v / Z.δ (i + m * Z.h) s‖ < min d (ε / (4 * π + 2)) := by rw [norm_div, div_lt_iff₀ h0, mul_comm]; exact hv
    obtain ⟨ω', h1, h2⟩ := (hx (i + m * Z.h)).1.1.1.1.1.1 ω₁ hre hω _ (hu.le.trans (min_le_left _ _))
    rw [mul_div_cancel₀ _ (δ_ne hs _)] at h1
    refine ⟨ω' + 2 * π * m, ?_, by rw [par_shift, par_shift, h1]⟩
    have h3 := norm_add_le (ω' - ω₁ - D₀ ω₁ * (v / Z.δ (i + m * Z.h) s)) (D₀ ω₁ * (v / Z.δ (i + m * Z.h) s))
    rw [sub_add_cancel, norm_mul] at h3
    rw [add_sub_add_right_eq_sub]
    have h4 := norm_D₀_le (ha.trans_le hω.1)
    set u := v / Z.δ (i + m * Z.h) s
    have h5 : min 1 (β / 2) * ‖u‖ ≤ 1 * ‖u‖ := by gcongr; exact min_le_left _ _
    have h6 : ‖D₀ ω₁‖ * ‖u‖ ≤ 4 * π * ‖u‖ := by gcongr
    have h7 : (4 * π + 1) * ‖u‖ ≤ (4 * π + 1) * (ε / (4 * π + 2)) := by gcongr; exact (hu.trans_le (min_le_right _ _)).le
    have h8 : (4 * π + 1) * (ε / (4 * π + 2)) < ε := by
      rw [mul_div_assoc', div_lt_iff₀ (by positivity)]; linarith only [hε]
    linarith
  refine ⟨hs, ha, hac, hcb, ⟨κ, hκ, by linarith [hκs.trans_le (min_le_left _ _)],
    by linarith [hκs.trans_le (min_le_right _ _)], hκe⟩, ?_, hinv, ?_, ?_, ?_, ?_, ?_⟩
  · -- injectivity
    intro i j ω ω' h h' he
    obtain ⟨m₁, ω₁, rfl, hre, him⟩ := re_red ω
    obtain ⟨m₂, ω₂, rfl, hre', him'⟩ := re_red ω'
    rw [par_shift, par_shift] at he
    rw [← him] at h; rw [← him'] at h'
    obtain ⟨m, hm, he'⟩ := (hx (i + m₁ * Z.h)).1.1.1.1.1.2 _ _ _ hre hre' h h' he
    refine ⟨m₁ + m - m₂, ?_, by rw [he']; push_cast; ring⟩
    rwa [show j - (i + (m₁ + m - m₂) * (Z.h : ℤ)) = j + m₂ * Z.h - (i + m₁ * Z.h + m * Z.h) by ring]
  · -- continuity
    intro i ω hω
    obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
    have hω1 : ω₁.im ∈ Icc a b := by rw [him]; exact hω
    have hc := (hx (i + m * Z.h)).1.1.1.1.2
    rw [Metric.continuousWithinAt_iff]
    intro ε hε
    have h0 := norm_pos_iff.2 (δ_ne (Z := Z) hs (i + m * Z.h))
    set L := 1 / (1 - Real.exp (-a))
    have hL : 0 < L := one_div_pos.2 (by linarith)
    refine ⟨min 1 (ε / (‖Z.δ (i + m * Z.h) s‖ * (L + 1) + 1)), by positivity, fun ω' hω' hd' => ?_⟩
    rw [dist_eq_norm_sub] at hd' ⊢
    have e1 : ω' = (ω' - 2 * π * m) + 2 * π * m := by ring
    set ω₂ := ω' - 2 * π * m
    have hω2 : ω₂.im ∈ Icc a b := by simp only [ω₂]; simpa using hω'
    rw [e1, add_sub_add_right_eq_sub] at hd'
    rw [e1, par_shift, par_shift]
    have r1 : |ω₁.re| ≤ 2 * π * (2 : ℕ) := by rw [abs_of_nonneg hre.1]; push_cast; linarith [hre.2]
    have r2 : |ω₂.re| ≤ 2 * π * (2 : ℕ) := by
      have e2 := (abs_re_le_norm (ω₂ - ω₁)).trans (hd'.le.trans (min_le_left _ _))
      rw [sub_re, abs_le] at e2
      rw [abs_le]; push_cast; constructor <;> linarith [hre.1, hre.2]
    have e3 := hc.2 ω₂ ω₁ r2 r1 hω2 hω1
    have e4 := X₀_lip ha hω2.1 hω1.1
    set q := fun ω => Z.chart (i + m * Z.h) s (Z.par (i + m * Z.h) s ω)
    have e5 : Z.par (i + m * Z.h) s ω₂ - Z.par (i + m * Z.h) s ω₁ = Z.δ (i + m * Z.h) s * (q ω₂ - q ω₁) := by
      have g1 := of_chart (Z := Z) hs (i + m * Z.h) (Z.par (i + m * Z.h) s ω₂)
      have g2 := of_chart (Z := Z) hs (i + m * Z.h) (Z.par (i + m * Z.h) s ω₁)
      simp only [q]; linear_combination g2 - g1
    have e6 : ‖q ω₂ - q ω₁‖ ≤ (L + 1) * ‖ω₂ - ω₁‖ := by
      have := norm_add_le ((q ω₂ - X₀ ω₂) - (q ω₁ - X₀ ω₁)) (X₀ ω₂ - X₀ ω₁)
      rw [show (q ω₂ - X₀ ω₂) - (q ω₁ - X₀ ω₁) + (X₀ ω₂ - X₀ ω₁) = q ω₂ - q ω₁ by ring] at this
      have e7 : min (1 / 100) (min d ((c - a) / (8 * (4 * π + 1)))) * ‖ω₂ - ω₁‖ ≤ 1 * ‖ω₂ - ω₁‖ := by
        gcongr; exact (min_le_left _ _).trans (by norm_num)
      linarith
    rw [e5, norm_mul]
    have e8 := hd'.trans_le (min_le_right _ _)
    rw [lt_div_iff₀ (by positivity)] at e8
    calc _ ≤ ‖Z.δ (i + m * Z.h) s‖ * ((L + 1) * ‖ω₂ - ω₁‖) := by gcongr
      _ ≤ ‖ω₂ - ω₁‖ * (‖Z.δ (i + m * Z.h) s‖ * (L + 1) + 1) := by linarith only [norm_nonneg (ω₂ - ω₁)]
      _ < ε := e8
  · -- the vertical line through the middle
    intro i lam hlam ε hε
    refine ⟨min d (ε / (4 * π + 2)), by positivity, fun t ht => ?_⟩
    have him : (π + lam * I : ℂ).im = lam := by simp
    have hre : (π + lam * I : ℂ).re = π := by simp
    obtain ⟨ω', h1, h2⟩ := (hx i).1.1.1.1.1.1 (π + lam * I) (by rw [hre]; constructor <;> linarith) (by rwa [him]) (t * I)
      (by rw [norm_mul, norm_I, mul_one, norm_real]; exact ht.trans (min_le_left _ _))
    have h3 := (abs_im_le_norm _).trans h2
    rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_eq_abs, D₀_mid, sub_im, sub_im, him, im_ofReal_mul,
      show ((t : ℂ) * I).im = t by simp] at h3
    have hb : β ≤ 2 * π * (1 - Real.exp (-lam)) := by
      simp only [β]; gcongr; linarith [hlam.1]
    have hb2 : 2 * π * (1 - Real.exp (-lam)) ≤ 2 * π := by nlinarith only [hpi3, Real.exp_pos (-lam)]
    have h4 : min 1 (β / 2) * |t| ≤ β / 2 * |t| := by gcongr; exact min_le_right _ _
    have h4' : min 1 (β / 2) * |t| ≤ 1 * |t| := by gcongr; exact min_le_left _ _
    have h5 := abs_le.1 (h3.trans h4)
    refine ⟨ω', h1, ?_, fun ht0 => ?_, fun ht0 => ?_⟩
    · have h6 := abs_le.1 (h3.trans h4')
      have h7 := ht.trans (min_le_right _ _)
      rw [le_div_iff₀ (by positivity)] at h7
      have h8 : |2 * π * (1 - Real.exp (-lam)) * t| ≤ 2 * π * |t| := by
        rw [abs_mul, abs_of_nonneg (hβ.le.trans hb)]; gcongr
      have h9 := abs_le.1 h8
      rw [abs_lt]
      rcases (abs_nonneg t).eq_or_lt with h0 | h0
      · rw [← h0] at h6 h9; constructor <;> linarith [h6.1, h6.2, h9.1, h9.2]
      · constructor <;> linarith only [h7, h9, h0, h6.1, h6]
    · rw [abs_of_pos ht0] at h5; nlinarith only [hβ, hb, h5, ht0]
    · rw [abs_of_neg ht0] at h5; nlinarith only [hβ, hb, h5, ht0]
  · -- the direction of the arc at the middle
    intro i lam hlam
    have hc := (hx i).1.1.1.1.2
    filter_upwards [Metric.ball_mem_nhds (0 : ℝ) (show 0 < min ρ 1 by positivity)] with τ hτ
    rw [mem_ball_zero_iff, Real.norm_eq_abs] at hτ
    set ω : ℂ := π + lam * I
    have hω' : (π + τ + lam * I : ℂ) = ω + τ := by simp only [ω]; ring
    have him : ω.im = lam := by simp [ω]
    have hre : ω.re = π := by simp [ω]
    have hτ2 := abs_le.1 (hτ.le.trans (min_le_right _ _))
    have e1 := hc.2 (ω + τ) ω (by rw [add_re, hre, ofReal_re, abs_le]; push_cast; constructor <;> linarith [hτ2.1, hτ2.2])
      (by rw [hre, abs_of_pos hpi]; push_cast; linarith) (by rw [add_im, him, ofReal_im, add_zero]; exact hlam) (by rwa [him])
    have e2 := Hρ ω (ω + τ) ω (by rw [him]; exact hlam.1)
      (by rw [add_sub_cancel_left, norm_real, Real.norm_eq_abs]; exact hτ.le.trans (min_le_left _ _)) (by simpa using hρ.le)
    rw [add_sub_cancel_left, norm_real, Real.norm_eq_abs] at e1 e2
    rw [hω']
    set q := fun ω => Z.chart i s (Z.par i s ω)
    have e3 := norm_add_le ((q (ω + τ) - X₀ (ω + τ)) - (q ω - X₀ ω)) (X₀ (ω + τ) - X₀ ω - 1 / D₀ ω * τ)
    rw [show (q (ω + τ) - X₀ (ω + τ)) - (q ω - X₀ ω) + (X₀ (ω + τ) - X₀ ω - 1 / D₀ ω * τ) = q (ω + τ) - q ω - 1 / D₀ ω * τ by ring] at e3
    have e4 := (abs_re_le_norm _).trans e3
    have hD : (1 / D₀ ω * τ : ℂ) = ((1 / (2 * π * (1 - Real.exp (-lam))) * τ : ℝ) : ℂ) := by
      simp only [ω]; rw [D₀_mid]; push_cast; ring
    rw [hD, sub_re, ofReal_re] at e4
    rw [hD] at e2
    have e5 : min (1 / 100) (min d ((c - a) / (8 * (4 * π + 1)))) * |τ| ≤ 1 / 100 * |τ| := by gcongr; exact min_le_left _ _
    have hD2 : 1 / 10 ≤ 1 / (2 * π * (1 - Real.exp (-lam))) := by
      have g1 : β ≤ 2 * π * (1 - Real.exp (-lam)) := by simp only [β]; gcongr; linarith [hlam.1]
      have g2 : 2 * π * (1 - Real.exp (-lam)) ≤ 10 := by nlinarith only [hq1, hβ, Real.exp_pos (-lam),
          Real.pi_lt_d2]
      exact one_div_le_one_div_of_le (hβ.trans_le g1) g2
    have e6 := abs_le.1 (e4.trans (show _ ≤ 1 / 50 * |τ| by simp only [q]; linarith))
    change 0 ≤ ((q (ω + τ) - q ω).re - τ / 100) * τ
    rcases le_total 0 τ with h | h
    · rw [abs_of_nonneg h] at e6
      refine mul_nonneg ?_ h
      have := mul_le_mul_of_nonneg_right hD2 h
      linarith [e6.1]
    · rw [abs_of_nonpos h] at e6
      refine mul_nonneg_of_nonpos_of_nonpos ?_ h
      have := mul_le_mul_of_nonpos_right hD2 h
      linarith [e6.2]
  · -- one turn
    intro i ω hω t ht
    obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
    rw [← him] at hω
    obtain ⟨ω', h1, h2⟩ := (hx (i + m * Z.h)).1.1.1.2 ω₁ hre hω t (by rwa [norm_real])
    exact ⟨ω' + 2 * π * m, by rw [par_shift, par_shift, h1], by rwa [add_sub_add_right_eq_sub]⟩
  · -- the points of the cycle
    intro i
    have hlI : (l₁ * I : ℂ).im = l₁ := by simp
    have hlR : (l₁ * I : ℂ).re = 0 := by simp
    have hc := (hx i).1.1.1.1.2.1 (l₁ * I) (by rw [hlR]; simp; positivity) (by rw [hlI]; exact ⟨hl₁.1.le, by linarith⟩)
    rw [hXl, norm_sub_rev] at hc
    obtain ⟨ω', h1, h2⟩ := (hx i).1.1.1.1.1.1 (l₁ * I) (by rw [hlR]; exact ⟨le_rfl, by positivity⟩)
      (by rw [hlI]; exact ⟨hl₁.1.le, by linarith⟩) _ (hc.trans ((min_le_right _ _).trans (min_le_left _ _)))
    set q := Z.chart i s (Z.par i s (l₁ * I))
    set u := (t₁ * I : ℂ) - q
    have h3 : Z.par i s ω' = Z.w i s + Z.δ i s * (t₁ * I) := by
      have := of_chart (Z := Z) hs i (Z.par i s (l₁ * I))
      rw [h1]; simp only [u]; linear_combination -this
    have h4 : |ω'.im - l₁| < (c - a) / 2 := by
      have g1 := norm_add_le (ω' - l₁ * I - D₀ (l₁ * I) * u) (D₀ (l₁ * I) * u)
      rw [sub_add_cancel, norm_mul] at g1
      have g2 := abs_im_le_norm (ω' - l₁ * I)
      rw [sub_im, hlI] at g2
      have g3 : min 1 (β / 2) * ‖u‖ ≤ 1 * ‖u‖ := by gcongr; exact min_le_left _ _
      have g4 : ‖D₀ (l₁ * I)‖ * ‖u‖ ≤ 4 * π * ‖u‖ := by gcongr; exact norm_D₀_le (by rw [hlI]; linarith)
      have g5 := hc.trans ((min_le_right _ _).trans (min_le_right _ _))
      rw [le_div_iff₀ (by positivity)] at g5
      have : 0 < c - a := by linarith
      linarith only [h2, g1, g2, g3, g4, g5, this]
    have h4' := abs_lt.1 h4
    refine ⟨(fun t : ℝ => Z.w i s + Z.δ i s * (t * I)) '' Icc 0 t₁, isPreconnected_Icc.image _ (by fun_prop),
      ⟨0, ⟨le_rfl, ht₁⟩, by simp⟩, ⟨ω', ⟨t₁, ⟨ht₁, le_rfl⟩, h3.symm⟩, by simp only [l₁] at h4'; linarith [h4'.1],
        by simp only [l₁] at h4'; linarith [h4'.2]⟩, ?_⟩
    rintro j ω hω ⟨t, ht, he⟩
    refine (hx i).1.1.2 j ω (t * I) ⟨by linarith [hω.1], hω.2⟩ (by
      rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.1]; exact ht.2) ?_ he
    have e1 : E (t * I) = ((1 - Real.exp (2 * π * t) : ℝ) : ℂ) := by
      rw [E, show -(2 * π * I * (t * I)) = ((2 * π * t : ℝ) : ℂ) by push_cast; linear_combination -(2 * π * t : ℂ) * I_sq]; push_cast; rfl
    have e2 : Real.exp (2 * π * t) ≤ 1 + Real.exp l₁ := by
      rw [← Real.exp_log (show 0 < 1 + Real.exp l₁ by positivity)]
      refine Real.exp_le_exp.2 ?_
      have := ht.2; simp only [t₁] at this; rw [le_div_iff₀ (by positivity)] at this; linarith
    have e3 : 1 ≤ Real.exp (2 * π * t) := Real.one_le_exp (mul_nonneg (by positivity) ht.1)
    rw [e1, norm_real, Real.norm_of_nonpos (by linarith)]
    linarith [Real.exp_le_exp.2 hω.1]

end Cyc
end MLC.Near
