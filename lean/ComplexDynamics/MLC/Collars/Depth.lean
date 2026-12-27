/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Collars.Real
public import MLC.Collars.Vertical
public import Mathlib.Analysis.SpecialFunctions.Log.Base

@[expose] public section

/-! # Collars, Depth

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Near
namespace Cyc
variable {C Λ : ℝ} {Z : Cyc C Λ} {s : ℂ} {a c b : ℝ}

/-- the collars for large `k` and `J` -/
theorem collars_real (hC : 0 < C) (hS : Schottky) (ha : 0 < a) (hac : a < c) (hcb : c ≤ b) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ A : Vert Z, Collars A (sJ J) a c b := by
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff (collars_eventually (C := C) (Λ := Λ) hC hS ha hac hcb)
  exact ⟨N, J₀, h1, fun Z hk J hJ A => H Z hk J hJ 0 ⟨_, kap_pos (by linarith), exp_sJ (by linarith)⟩ A⟩

theorem good_real (hC : 0 < C) (hS : Schottky) (ha : 0 < a) (hac : a < c) (hcb : c ≤ b) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → Good Z (sJ J) a c b := by
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff (good_eventually (C := C) (Λ := Λ) hC hS ha hac hcb)
  exact ⟨N, J₀, h1, fun Z hk J hJ => H Z hk J hJ 0 ⟨_, kap_pos (by linarith), exp_sJ (by linarith)⟩⟩

/-- **Lemma 17.2(b)**, with the place in the collar: a turn takes the parameter `ω = χ + iλ` to `ω - i/J` up to `ε/J`. -/
theorem lemma_17_2_b' (hC : 0 < C) (hS : Schottky) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ (i : ℤ) (ω : ℂ), ω.im ∈ Icc a b →
      ∀ t ∈ Icc (0 : ℝ) 1, ∃ ω', Z.par i (sJ J) ω' = Z.par i (sJ J) ω + t * (Z.ret1 J (Z.par i (sJ J) ω) - Z.par i (sJ J) ω) ∧
        ‖ω' - (ω - (t / J : ℝ) * I)‖ ≤ ε * (t / J) := by
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff (par_step (C := C) (Λ := Λ) hC hS (a := a) (b := b) (ε := ε / 2) ha (by positivity))
  refine ⟨N, max J₀ (2 / ε), h1.trans (le_max_left _ _), fun Z hk J hJ i ω hω t ht => ?_⟩
  have hJ1 : 1 ≤ J := h1.trans ((le_max_left _ _).trans hJ)
  have hJ0 : 0 < J := by linarith
  obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
  rw [← him] at hω
  obtain ⟨ω', h2, h3⟩ := H Z hk J ((le_max_left _ _).trans hJ) (i + m * Z.h) ω₁ hre hω t (by
    rw [norm_real, Real.norm_of_nonneg ht.1]; exact ht.2)
  simp only at h2 h3
  refine ⟨ω' + 2 * π * m, by rw [par_shift, par_shift, h2, ret1], ?_⟩
  set κ := 1 - Real.exp (-1 / J)
  have hκ : 0 < κ := kap_pos hJ0
  obtain ⟨b1, b2⟩ := kap_bounds hJ1
  rw [exp_sJ hJ0] at h3
  have e1 : ‖-(κ : ℂ) * t‖ = κ * t := by
    rw [norm_mul, norm_neg, norm_real, norm_real, Real.norm_of_nonneg hκ.le, Real.norm_of_nonneg ht.1]
  rw [e1] at h3
  have e2 : ω' + 2 * π * m - (ω₁ + 2 * π * m - (t / J : ℝ) * I) = (ω' - ω₁ - I * -(κ : ℂ) * t) + ((t * (1 / J - κ) : ℝ) : ℂ) * I := by
    push_cast; ring
  have e3 : ‖((t * (1 / J - κ) : ℝ) : ℂ) * I‖ ≤ t * (1 / J ^ 2) := by
    rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg (mul_nonneg ht.1 (by linarith))]
    exact mul_le_mul_of_nonneg_left (by linarith) ht.1
  have e4 : 1 / J ^ 2 ≤ ε / 2 * (1 / J) := by
    have := (le_max_right _ _).trans hJ
    rw [div_le_iff₀ hε] at this
    rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
  rw [e2]
  refine (norm_add_le _ _).trans ?_
  have e5 : ε / 2 * (κ * t) ≤ ε / 2 * (1 / J * t) := by have := ht.1; gcongr
  have e6 : t * (1 / J ^ 2) ≤ t * (ε / 2 * (1 / J)) := by have := ht.1; gcongr
  have e7 : ε * (t / J) = ε / 2 * (1 / J * t) + t * (ε / 2 * (1 / J)) := by ring
  linarith

/-- **Lemma 17.2(b)**. For `z` of level `λ ∈ [a, b]` the point `z + t(F(z) - z)` has level `λ - t(1 + o(1))/J`. -/
theorem lemma_17_2_b (hC : 0 < C) (hS : Schottky) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ (i : ℤ), ∀ lam ∈ Icc a b,
      ∀ z ∈ Z.curve i (sJ J) lam, ∀ t ∈ Icc (0 : ℝ) 1, ∃ lam', |lam' - (lam - t / J)| ≤ ε * (t / J) ∧
        z + t * (Z.ret1 J z - z) ∈ Z.curve i (sJ J) lam' := by
  obtain ⟨N, J₀, h1, H⟩ := lemma_17_2_b' (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha hε
  refine ⟨N, J₀, h1, fun Z hk J hJ i lam hl z hz t ht => ?_⟩
  obtain ⟨ω, hω, rfl⟩ := hz
  obtain ⟨ω', h2, h3⟩ := H Z hk J hJ i ω (by rwa [hω]) t ht
  refine ⟨ω'.im, ?_, ω', rfl, h2.symm⟩
  have h4 := (abs_im_le_norm _).trans h3
  have : (ω' - (ω - (t / J : ℝ) * I)).im = ω'.im - (lam - t / J) := by
    rw [sub_im, sub_im, im_ofReal_mul, I_im, mul_one, hω]
  rwa [this] at h4

/-- **Lemma 17.2(c)**: `F(Δ̄_λ) ⊂ Δ̄_{λ'}` with `λ' = λ - (1 + ε)/J`. -/
theorem lemma_17_2_c (hC : 0 < C) (hS : Schottky) {ε : ℝ} (ha : 0 < a) (hε : 0 < ε) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ∀ (i : ℤ), ∀ lam ∈ Icc a b,
      Z.ret1 J '' Z.inside i (sJ J) lam ⊆ Z.inside i (sJ J) (lam - (1 + ε) / J) := by
  rcases lt_or_ge b a with hba | hab
  · exact ⟨0, 1, le_rfl, fun Z _ J _ i lam hl => absurd (hl.1.trans hl.2) (not_le.2 hba)⟩
  obtain ⟨N₁, J₁, h1, H1⟩ := lemma_17_2_b (C := C) (Λ := Λ) hC hS (a := a) (b := b) ha hε
  obtain ⟨N₂, J₂, h2, H2⟩ := good_real (C := C) (Λ := Λ) hC hS (a := a / 4) (c := a / 2) (b := b + a) (by linarith) (by linarith) (by linarith)
  refine ⟨max N₁ N₂, max J₁ (max J₂ (2 * (1 + ε) / a)), h1.trans (le_max_left _ _), fun Z hk J hJ i lam hl => ?_⟩
  have g1 := (le_max_left _ _).trans hJ
  have g2 := (le_max_left _ _).trans ((le_max_right _ _).trans hJ)
  have g3 := (le_max_right _ _).trans ((le_max_right _ _).trans hJ)
  have hJ0 : 0 < J := by linarith
  rw [div_le_iff₀ ha] at g3
  have G := H2 Z ((le_max_right _ _).trans hk) J g2
  have g4 : (1 + ε) / J ≤ a / 2 := by rw [div_le_div_iff₀ hJ0 (by norm_num)]; linarith
  have g5 : 0 < (1 + ε) / J := by positivity
  set l := lam - (1 + ε) / J
  have hl1 : l ∈ Icc (a / 2) (b + a) := ⟨by simp only [l]; linarith [hl.1], by simp only [l]; linarith [hl.2]⟩
  have hcurve : Z.ret1 J '' Z.curve i (sJ J) lam ⊆ Z.inside i (sJ J) l := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨lam', h3, h4⟩ := H1 Z ((le_max_left _ _).trans hk) J g1 i lam hl z hz 1 ⟨zero_le_one, le_rfl⟩
    rw [ofReal_one, one_mul, add_sub_cancel] at h4
    have h5 := abs_le.1 h3
    have h6 : 0 < 1 / J := by positivity
    have e : (1 + ε) / J = 1 / J + ε * (1 / J) := by ring
    rcases (show l ≤ lam' by simp only [l]; linarith [h5.1]).eq_or_lt with h | h
    · rw [h]; exact subset_fill _ h4
    · refine (G.higher i hl1 h ?_).1 h4
      have : ε * (1 / J) ≤ a / 2 := by linarith
      linarith [h5.2, hl.2]
  have hF : Differentiable ℂ (Z.ret1 J) := fun z => (hasDerivAt_iterate Z.n _ z).differentiableAt
  refine (fill_map hF ?_ (G.isCompact_curve i ⟨by linarith [hl.1], by linarith [hl.2]⟩)).trans (fill_mono hcurve)
  rintro ⟨w, hw⟩
  have hs := G.hs
  refine Z.ne 0 Z.h (sJ J) hs (by simpa using Z.not_dvd_h) ?_
  have e1 : Z.ret1 J (Z.w 0 (sJ J)) = Z.w 0 (sJ J) := by rw [ret1, iter_w hs, Z.per]
  have e2 : Z.ret1 J (Z.w Z.h (sJ J)) = Z.w Z.h (sJ J) := by rw [ret1, iter_w hs, Z.per]
  rw [← e1, ← e2, hw, hw]

/-! ## The depth test -/

/-- `g = G_c(z)`, the escape potential (Green function) of `f_c`; the depth of `z` is `-log₂ g`. -/
def HasGreen (c z : ℂ) (g : ℝ) : Prop := Tendsto (fun m : ℕ => Real.log (max 1 ‖(f c)^[m] z‖) / 2 ^ m) atTop (𝓝 g)

lemma HasGreen.unique {c z : ℂ} {g g' : ℝ} (h : HasGreen c z g) (h' : HasGreen c z g') : g = g' := tendsto_nhds_unique h h'

lemma HasGreen.nonneg {c z : ℂ} {g : ℝ} (h : HasGreen c z g) : 0 ≤ g :=
  ge_of_tendsto' h fun m => div_nonneg (Real.log_nonneg (le_max_left _ _)) (by positivity)

lemma HasGreen.iterate {c z : ℂ} {g : ℝ} (h : HasGreen c z g) (l : ℕ) : HasGreen c ((f c)^[l] z) (2 ^ l * g) := by
  have h1 := ((tendsto_add_atTop_iff_nat l).2 h).const_mul ((2 : ℝ) ^ l)
  refine h1.congr fun m => ?_
  rw [← Function.iterate_add_apply, pow_add]; field_simp

/-- points with a bounded orbit have potential `0` -/
lemma HasGreen.eq_zero {c z : ℂ} {g : ℝ} (h : HasGreen c z g) (hb : Bornology.IsBounded (range fun m : ℕ => (f c)^[m] z)) : g = 0 := by
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.1 hb
  refine tendsto_nhds_unique h (squeeze_zero (g := fun m : ℕ => Real.log (max 1 R) * (1 / 2) ^ m) (fun m =>
    div_nonneg (Real.log_nonneg (le_max_left _ _)) (by positivity)) (fun m => ?_) ?_)
  · rw [one_div, inv_pow, ← div_eq_mul_inv]
    gcongr
    exact hR _ ⟨m, rfl⟩
  · simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_mul (Real.log (max 1 R))

/-- an upper bound of the potential on disks, for `|c| ≤ 2` -/
lemma HasGreen.le {c z : ℂ} {g B : ℝ} (h : HasGreen c z g) (hc : ‖c‖ ≤ 2) (hB : 2 ≤ B) (hz : ‖z‖ ≤ B) : g ≤ Real.log (2 * B) := by
  have h1 : ∀ m : ℕ, ‖(f c)^[m] z‖ ≤ (2 * B) ^ 2 ^ m / 2 := fun m => by
    induction m with
    | zero => simpa using hz
    | succ m ih =>
      rw [Function.iterate_succ_apply', f]
      have h2 : 1 ≤ 2 ^ m := Nat.one_le_two_pow
      have h3 : (2 * B) ≤ (2 * B) ^ 2 ^ m := le_self_pow₀ (by linarith) (by omega)
      set X := (2 * B) ^ 2 ^ m
      have h4 : (2 * B) ^ 2 ^ (m + 1) = X ^ 2 := by simp only [X]; rw [← pow_mul, pow_succ]
      rw [h4]
      have h5 := norm_add_le ((f c)^[m] z ^ 2) c
      rw [norm_pow] at h5
      have h6 : ‖(f c)^[m] z‖ ^ 2 ≤ (X / 2) ^ 2 := by gcongr
      nlinarith
  refine le_of_tendsto' h fun m => ?_
  rw [div_le_iff₀ (by positivity)]
  have h2 : max 1 ‖(f c)^[m] z‖ ≤ (2 * B) ^ 2 ^ m := by
    refine max_le (one_le_pow₀ (by linarith)) ((h1 m).trans ?_)
    have : 0 ≤ (2 * B) ^ 2 ^ m := by positivity
    linarith
  calc _ ≤ Real.log ((2 * B) ^ 2 ^ m) := Real.log_le_log (by positivity) h2
    _ = _ := by rw [Real.log_pow]; push_cast; ring

/-- the points of the cycle are in `D̄(0, 2)` for `c ∈ M` -/
lemma norm_w_le (hs : s.re < Λ) (hc : ‖Z.c s‖ ≤ 2) (i : ℤ) : ‖Z.w i s‖ ≤ 2 := by
  by_contra h
  push Not at h
  have h1 := MLC.escape (c := Z.c s) (z := Z.w i s) (r := ‖Z.w i s‖ - 1) (by linarith) (by linarith) (by linarith) Z.n
  rw [iter_w hs, Z.per] at h1
  have h2 : 1 < (‖Z.w i s‖ - 1) ^ Z.n := one_lt_pow₀ (by linarith) Z.n_pos.ne'
  nlinarith

/-- **Lemma 17.1(a)**, last claim: `Γ_R ⊂ D(0, C_I)` -/
theorem curve_bounded (hC : 0 < C) (hS : Schottky) (ha : 0 < a) : ∃ R : ℝ, 2 ≤ R ∧ ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧
    ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ‖Z.c (sJ J)‖ ≤ 2 → ∀ (i : ℤ), ∀ lam ∈ Icc a b,
      Z.inside i (sJ J) lam ⊆ closedBall 0 R := by
  obtain ⟨K, hK, HK⟩ := X₀_bound (a := a) (b := b) (B := 2 * π) ha (by positivity)
  obtain ⟨N, J₀, h1, H⟩ := real_cutoff ((par_close (C := C) (Λ := Λ) hC hS (b := b) ha one_pos 1).and (lim_s Λ))
  refine ⟨2 + 4 * (K + 1), by linarith, N, J₀, h1, fun Z hk J hJ hc i lam hl => fill_ball ?_⟩
  rintro _ ⟨ω, hω, rfl⟩
  obtain ⟨m, ω₁, rfl, hre, him⟩ := re_red ω
  rw [par_shift, mem_closedBall_zero_iff]
  set j := i + m * (Z.h : ℤ)
  have hs := (H Z hk J hJ j).2
  simp only at hs
  have hω1 : ω₁.im ∈ Icc a b := by rw [him, hω]; exact hl
  have hr : |ω₁.re| ≤ 2 * π := by rw [abs_of_nonneg hre.1]; exact hre.2
  have h2 := (H Z hk J hJ j).1.1 ω₁ (by simpa using hr) hω1
  simp only at h2
  have h3 := HK ω₁ hω1.1 hω1.2 hr
  have h4 : ‖Z.chart j (sJ J) (Z.par j (sJ J) ω₁)‖ ≤ K + 1 := by
    have := norm_add_le (Z.chart j (sJ J) (Z.par j (sJ J) ω₁) - X₀ ω₁) (X₀ ω₁)
    rw [sub_add_cancel] at this; linarith
  have h5 : ‖Z.δ j (sJ J)‖ ≤ 4 := by
    have := norm_sub_le (Z.w (j + Z.h) (sJ J)) (Z.w j (sJ J))
    have e1 := norm_w_le hs hc j
    have e2 := norm_w_le hs hc (j + Z.h)
    rw [δ]; linarith
  rw [← of_chart hs j (Z.par j (sJ J) ω₁)]
  refine (norm_add_le _ _).trans (add_le_add (norm_w_le hs hc j) ?_)
  rw [norm_mul]; gcongr

/-- **Lemma 17.2(d), the depth test**: every point of `Δ̄_λ` has depth at least `n(λ - ε)J`, that is, `G_c ≤ 2^{-n(λ-ε)J}`. The
cutoffs do not depend on the component, on its period `n`, or on the point. -/
theorem lemma_17_2_d (hC : 0 < C) (hS : Schottky) {lam ε : ℝ} (hl : 0 < lam) (hε : 0 < ε) :
    ∃ (N : ℕ) (J₀ : ℝ), 1 ≤ J₀ ∧ ∀ (Z : Cyc C Λ), N ≤ Z.k → ∀ J, J₀ ≤ J → ‖Z.c (sJ J)‖ ≤ 2 → ∀ (i : ℤ),
      ∀ z ∈ Z.inside i (sJ J) lam, ∀ g, HasGreen (Z.c (sJ J)) z g → g ≤ 2 ^ (-(Z.n * ((lam - ε) * J))) := by
  -- it is enough to treat small `ε`
  wlog hεl : ε < lam generalizing ε
  · obtain ⟨N, J₀, h1, H⟩ := this (ε := lam / 2) (by positivity) (by linarith)
    refine ⟨N, J₀, h1, fun Z hk J hJ hc i z hz g hg => (H Z hk J hJ hc i z hz g hg).trans ?_⟩
    refine Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_
    have hJ0 : 0 ≤ J := by linarith
    have : (Z.n : ℝ) * ((lam - ε) * J) ≤ Z.n * ((lam - lam / 2) * J) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (by linarith) hJ0) (by positivity)
    linarith
  set e := ε / (4 * (1 + lam))
  have he : 0 < e := by positivity
  have hee : e * (1 + lam) = ε / 4 := by simp only [e]; field_simp
  have hee' : e ≤ ε / 4 := by nlinarith
  obtain ⟨N₁, J₁, h1, H1⟩ := lemma_17_2_c (C := C) (Λ := Λ) hC hS (a := ε / 4) (b := lam) (ε := e) (by positivity) he
  obtain ⟨R, hR2, N₂, J₂, h2, H2⟩ := curve_bounded (C := C) (Λ := Λ) hC hS (a := ε / 4) (b := lam) (by positivity)
  set Q := Real.log (2 * R)
  have hQ : 0 < Q := Real.log_pos (by linarith)
  set q := Real.logb 2 Q
  refine ⟨max N₁ N₂, max J₁ (max J₂ (4 * (|q| + 1) / ε)), h1.trans (le_max_left _ _), fun Z hk J hJ hc i z hz g hg => ?_⟩
  have g1 := (le_max_left _ _).trans hJ
  have g2 := (le_max_left _ _).trans ((le_max_right _ _).trans hJ)
  have g3 := (le_max_right _ _).trans ((le_max_right _ _).trans hJ)
  have hJ0 : 0 < J := by linarith
  rw [div_le_iff₀ hε] at g3
  have hn : (1 : ℝ) ≤ Z.n := by exact_mod_cast Z.n_pos
  -- the number of turns
  set m₀ := ⌊(lam - ε / 4) * J / (1 + e)⌋₊
  have hpos : 0 ≤ (lam - ε / 4) * J / (1 + e) := div_nonneg (mul_nonneg (by linarith) hJ0.le) (by linarith)
  have hm1 : (m₀ : ℝ) * (1 + e) ≤ (lam - ε / 4) * J := by
    have := Nat.floor_le hpos; rwa [le_div_iff₀ (by linarith)] at this
  have hm2 : (lam - ε / 4) * J < (m₀ + 1) * (1 + e) := by
    have := Nat.lt_floor_add_one ((lam - ε / 4) * J / (1 + e)); rwa [div_lt_iff₀ (by linarith)] at this
  have key : ∀ m : ℕ, m ≤ m₀ → (Z.ret1 J)^[m] z ∈ Z.inside i (sJ J) (lam - m * ((1 + e) / J)) := by
    intro m
    induction m with
    | zero => intro _; simpa using hz
    | succ m ih =>
      intro hm
      rw [Function.iterate_succ_apply']
      have h3 : lam - m * ((1 + e) / J) ∈ Icc (ε / 4) lam := by
        have h4 : (m : ℝ) * ((1 + e) / J) ≤ lam - ε / 4 := by
          rw [mul_div_assoc', div_le_iff₀ hJ0]
          refine le_trans ?_ hm1
          have : (m : ℝ) ≤ m₀ := by exact_mod_cast (by omega : m ≤ m₀)
          gcongr
        have : 0 ≤ (m : ℝ) * ((1 + e) / J) := by positivity
        constructor <;> linarith
      have h5 := H1 Z ((le_max_left _ _).trans hk) J g1 i _ h3 (mem_image_of_mem _ (ih (by omega)))
      have e1 : lam - ((m + 1 : ℕ) : ℝ) * ((1 + e) / J) = lam - m * ((1 + e) / J) - (1 + e) / J := by push_cast; ring
      rwa [e1]
  have h4 : ‖(Z.ret1 J)^[m₀] z‖ ≤ R := by
    have h5 : lam - m₀ * ((1 + e) / J) ∈ Icc (ε / 4) lam := by
      have h4 : (m₀ : ℝ) * ((1 + e) / J) ≤ lam - ε / 4 := by rw [mul_div_assoc', div_le_iff₀ hJ0]; exact hm1
      have : 0 ≤ (m₀ : ℝ) * ((1 + e) / J) := by positivity
      constructor <;> linarith
    exact mem_closedBall_zero_iff.1 (H2 Z ((le_max_right _ _).trans hk) J g2 hc i _ h5 (key m₀ le_rfl))
  have e2 : (Z.ret1 J)^[m₀] z = (f (Z.c (sJ J)))^[Z.n * m₀] z := by rw [Function.iterate_mul]; rfl
  rw [e2] at h4
  have h5 := (hg.iterate (Z.n * m₀)).le hc hR2 h4
  -- `g ≤ Q 2^{-n m₀}`
  have h6 : (2 : ℝ) ^ (Z.n * m₀) * g ≤ 2 ^ q := by
    rw [Real.rpow_logb (by norm_num) (by norm_num) hQ]; exact h5
  have h7 : g ≤ 2 ^ (q - Z.n * m₀) := by
    rw [Real.rpow_sub (by norm_num), le_div_iff₀ (by positivity), show ((Z.n : ℝ) * m₀) = ((Z.n * m₀ : ℕ) : ℝ) by push_cast; ring,
      Real.rpow_natCast, mul_comm]; exact h6
  refine h7.trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) ?_)
  -- the count
  have h8 : (lam - ε) * J + |q| ≤ m₀ := by
    have h9 : (lam - ε) * J + |q| ≤ (lam - ε / 4) * J - e * lam * J - 1 := by
      have : e * lam * J ≤ ε / 4 * J := by gcongr; nlinarith
      linarith [abs_nonneg q]
    have h10 : (m₀ : ℝ) * e ≤ e * lam * J := by
      have : (m₀ : ℝ) ≤ lam * J := by nlinarith
      nlinarith
    nlinarith [hee', hm2, h10]
  have h9 : |q| ≤ Z.n * |q| := le_mul_of_one_le_left (abs_nonneg _) hn
  have h10 : (Z.n : ℝ) * ((lam - ε) * J + |q|) ≤ Z.n * m₀ := by gcongr
  linarith [le_abs_self q]

end Cyc
end MLC.Near
