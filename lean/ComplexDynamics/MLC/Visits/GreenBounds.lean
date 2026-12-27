/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Annuli

@[expose] public section

/-! # Visits, Green Bounds

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

/-! ## Lemma 16.4 -/

/-- The height of the critical point from a bound on one iterate. -/
lemma green_bound {c : ℂ} (hc : ‖c‖ ≤ 3) {R : ℝ} (hR : 3 ≤ R) {N : ℕ} (hN : ‖(f c)^[N] 0‖ ≤ R) {g : ℝ}
    (hg : Crossing.IsGreen c g) : g ≤ Real.log (4 * R / 3) * (2 : ℝ) ^ (-(N : ℝ)) := by
  have h1 : (1 : ℝ) ≤ 4 * R / 3 := by linarith
  have hlow : ∀ m : ℕ, R ≤ 3 / 4 * (4 * R / 3) ^ 2 ^ m := fun m => by
    have := le_self_pow₀ h1 (pow_ne_zero m two_ne_zero)
    linarith
  have hb : ∀ m : ℕ, ‖(f c)^[m + N] 0‖ ≤ 3 / 4 * (4 * R / 3) ^ 2 ^ m := by
    intro m
    induction m with
    | zero => rw [zero_add, pow_zero, pow_one]; linarith
    | succ m ih =>
      rw [Nat.succ_add, Function.iterate_succ_apply', f]
      refine (norm_add_le _ _).trans ?_
      rw [norm_pow]
      have h2 := hlow m
      have h3 : ‖(f c)^[m + N] 0‖ ^ 2 ≤ (3 / 4 * (4 * R / 3) ^ 2 ^ m) ^ 2 := by gcongr
      rw [pow_succ 2 m, pow_mul]
      nlinarith
  refine le_of_tendsto (hg.comp (tendsto_add_atTop_nat N)) (Eventually.of_forall fun m => ?_)
  simp only [Function.comp_apply]
  have h2 : max 1 ‖(f c)^[m + N] 0‖ ≤ (4 * R / 3) ^ 2 ^ m := by
    refine max_le (one_le_pow₀ h1) ((hb m).trans ?_)
    have : 0 < (4 * R / 3) ^ 2 ^ m := by positivity
    linarith
  have h3 := Real.log_le_log (by positivity) h2
  rw [Real.log_pow] at h3
  push_cast at h3
  rw [div_le_iff₀ (by positivity), Real.rpow_neg two_pos.le, Real.rpow_natCast, pow_add]
  refine h3.trans (le_of_eq ?_)
  field_simp

lemma maxp {G : ℂ → ℂ} {A δ : ℝ} (hA : 0 < A) (hd : ∀ v : ℂ, ‖v‖ ≤ A → DifferentiableAt ℂ G v)
    (hb : ∀ v : ℂ, ‖v‖ = A → ‖G v‖ ≤ δ) {v : ℂ} (hv : ‖v‖ ≤ A) : ‖G v‖ ≤ δ := by
  refine Complex.norm_le_of_forall_mem_frontier_norm_le (f := G) (U := ball 0 A) isBounded_ball
    (DifferentiableOn.diffContOnCl ?_) (fun a ha => ?_) ?_
  · rw [closure_ball _ hA.ne']
    exact fun a ha => (hd a (by simpa using ha)).differentiableWithinAt
  · rw [frontier_ball _ hA.ne', mem_sphere_zero_iff_norm] at ha; exact hb a ha
  · rw [closure_ball _ hA.ne', mem_closedBall_zero_iff]; exact hv

section
variable {C Λ : ℝ}

/-- a periodic point lies in `|z| ≤ 5` -/
lemma w_le (Z : Sat C Λ) {s : ℂ} (hs : s.re < Λ) (i : ℤ) : ‖Z.w i s‖ ≤ 5 := by
  have hc : ‖Z.c s‖ ≤ 3 := by
    rw [Z.c_eq s hs]
    refine Z.c_le _ ?_
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_exp]; exact Real.exp_lt_exp.2 hs
  by_contra! h
  have h1 := MLC.escape (c := Z.c s) (z := Z.w i s) (r := 4) (by norm_num) (by linarith) (by linarith) Z.n
  rw [Cyc.iter_w hs, Z.per] at h1
  have h2 : (4 : ℝ) ≤ 4 ^ Z.n := le_self_pow₀ (by norm_num) Z.n_pos.ne'
  nlinarith

/-- the absolute radius in the variable `v` -/
noncomputable def rad (Λ : ℝ) : ℝ := min 1 (Real.exp Λ / 4)

lemma rad_pos : 0 < rad Λ := by unfold rad; positivity

lemma exp_mem {v : ℂ} (hv : ‖v‖ < rad Λ) : exp v ∈ ball (1 : ℂ) (Real.exp Λ) := by
  have h1 := norm_exp_sub_one_le (hv.le.trans (min_le_left _ _))
  have h2 := hv.trans_le (min_le_right _ _)
  rw [mem_ball_iff_norm]; linarith [Real.exp_pos Λ]

lemma br_lt {s : ℂ} (hs : ‖exp s‖ < rad Λ) : (br s).re < Λ := by
  have h1 := exp_mem hs
  rw [mem_ball_iff_norm, ← exp_br ((hs.trans_le (min_le_left _ _)).trans one_lt_two_pi), norm_exp] at h1
  exact Real.exp_lt_exp.1 h1

lemma c_br (Z : Sat C Λ) {s : ℂ} (hs : ‖exp s‖ < rad Λ) : Z.c (br s) = Z.ψ (exp (exp s)) := by
  rw [Z.c_eq _ (br_lt hs), one_add_exp_br ((hs.trans_le (min_le_left _ _)).trans one_lt_two_pi)]

/-- the visit `u_{j,i}` as a function of `v`, at `c = ψ_H(e^v)` -/
noncomputable def uu (Z : Sat C Λ) (j i : ℕ) (v : ℂ) : ℂ := (f (Z.ψ (exp v)))^[j * Z.n + i] 0

lemma iter_an (Z : Sat C Λ) (m : ℕ) :
    AnalyticOnNhd ℂ (fun p : ℂ × ℂ => (f (Z.ψ (exp p.1)))^[m] p.2) (ball 0 (rad Λ) ×ˢ univ) := by
  induction m with
  | zero => exact analyticOnNhd_snd
  | succ m ih =>
    intro p hp
    have hp1 : ‖p.1‖ < rad Λ := by simpa using hp.1
    have h1 : AnalyticAt ℂ Z.ψ (exp p.1) := Z.ψ_diff.analyticAt (isOpen_ball.mem_nhds (exp_mem hp1))
    have h2 : AnalyticAt ℂ (fun p : ℂ × ℂ => exp p.1) p := analyticAt_fst.cexp
    have h3 : AnalyticAt ℂ (fun p : ℂ × ℂ => Z.ψ (exp p.1)) p := AnalyticAt.comp (g := Z.ψ) h1 h2
    have h4 := ((ih p hp).pow 2).add h3
    refine h4.congr (Eventually.of_forall fun q => ?_)
    simp only [Function.iterate_succ_apply']; rfl

lemma iter_an_comp (Z : Sat C Λ) (m : ℕ) {b : ℂ → ℂ} {v : ℂ} (hv : ‖v‖ < rad Λ) (hb : AnalyticAt ℂ b v) :
    AnalyticAt ℂ (fun v => (f (Z.ψ (exp v)))^[m] (b v)) v :=
  AnalyticAt.comp (g := fun p : ℂ × ℂ => (f (Z.ψ (exp p.1)))^[m] p.2) (f := fun v => (v, b v))
    (iter_an Z m (v, b v) ⟨by simpa using hv, mem_univ _⟩) (analyticAt_id.prod hb)

lemma uu_an (Z : Sat C Λ) (j i : ℕ) {v : ℂ} (hv : ‖v‖ < rad Λ) : AnalyticAt ℂ (uu Z j i) v :=
  iter_an_comp Z _ hv analyticAt_const

/-- `|v| ≤ 2π/J` is small -/
lemma small_v {r : ℝ} (hr : 0 < r) : ∃ J₀ : ℕ, 1 ≤ J₀ ∧ ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ ≤ 2 * π → ‖v‖ < r := by
  obtain ⟨J₀, hJ₀⟩ := exists_nat_gt (2 * π / r)
  refine ⟨J₀ + 1, by omega, fun J hJ v hv => ?_⟩
  have h1 : (J₀ : ℝ) < J := by exact_mod_cast hJ
  have h2 := hJ₀.trans h1
  rw [div_lt_iff₀ hr] at h2
  rw [norm_mul, Complex.norm_natCast] at hv
  have : (0 : ℝ) < J := (Nat.cast_nonneg _).trans_lt h1
  by_contra! h; nlinarith

/-- the logarithm of `v` on the circle or annulus -/
lemma log_mem {J : ℕ} (hJ : 0 < J) {a₀ A : ℝ} (ha₀ : 0 < a₀) {v : ℂ} (h1 : a₀ ≤ ‖J * v‖) (h2 : ‖J * v‖ ≤ A) :
    v ≠ 0 ∧ exp (Complex.log v) = v ∧ Complex.log v + Real.log J ∈ ann a₀ A := by
  have hv : v ≠ 0 := by rintro rfl; simp at h1; linarith
  exact ⟨hv, exp_log hv, by rw [Passage.log_natMul hJ hv]; exact log_mem_ann ha₀ h1 h2⟩

/-- **Lemma 16.4** of [Jas26b]: coarse bounds through the root. `C_ε` depends on `ε` only (and on `C`, `Λ`). -/
theorem lemma_16_4 (hC : 0 < C) (hS : Schottky) {ε : ℝ} (hε : 0 < ε) (hε' : ε < 2 * π) :
    ∃ k₀ J₀ : ℕ, ∃ Cε : ℝ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ v : ℂ, ‖J * v‖ ≤ 2 * π - ε →
      InjOn (fun l : ℕ => (f (Z.ψ (exp v)))^[l] 0) (Iic (J * Z.n)) ∧
        ∀ g, Crossing.IsGreen (Z.ψ (exp v)) g → g ≤ Cε * (2 : ℝ) ^ (-(J * Z.n : ℝ)) := by
  set A := 2 * π - ε with hA
  have hA0 : 0 < A := by linarith
  have hA2 : A < 2 * π := by linarith
  set a₀ := Real.exp Λ / 4 with ha₀
  have ha₀0 : 0 < a₀ := by positivity
  obtain ⟨k₁, J₁, h1⟩ := distinct_annulus (C := C) (Λ := Λ) hC hS (ann_compact a₀ A) (ann_cover hA0 hA2)
  obtain ⟨k₂, J₂, h2⟩ := prop_16_3 (C := C) (Λ := Λ) hC hS (ann_compact A A) (ann_cover hA0 hA2) one_pos le_rfl one_pos
  obtain ⟨B, hB⟩ := ((ann_compact A A).image_of_continuousOn
    (Passage.X_contOn.mono (ann_cover hA0 hA2))).isBounded.exists_norm_le
  obtain ⟨J₃, hJ₃, h3⟩ := small_v (rad_pos (Λ := Λ))
  set R := 5 + 10 * (|B| + 1) with hR
  have hR3 : 3 ≤ R := by have := abs_nonneg B; linarith
  refine ⟨max k₁ k₂, max J₁ (max J₂ J₃), Real.log (4 * R / 3), fun Z hk J hJ v hv => ⟨?_, fun g hg => ?_⟩⟩
  all_goals
    simp only [max_le_iff] at hk hJ
    have hJ1 : 1 ≤ J := hJ₃.trans hJ.2.2
    have hvr : ∀ v : ℂ, ‖J * v‖ ≤ A → ‖v‖ < rad Λ := fun v hv => h3 J hJ.2.2 v (hv.trans hA2.le)
  · rcases le_total ‖J * v‖ a₀ with h | h
    · refine (Z.cor_4_2a J hJ1 _ ?_).1
      have h4 := norm_exp_sub_one_le ((hvr v hv).le.trans (min_le_left _ _))
      rw [norm_mul, Complex.norm_natCast] at h
      have := mul_le_mul_of_nonneg_left h4 (Nat.cast_nonneg (α := ℝ) J)
      linarith [Real.exp_pos Λ]
    · obtain ⟨hv0, h4, h5⟩ := log_mem hJ1 ha₀0 h hv
      have h6 := h1 Z hk.1 J hJ.1 _ h5
      rw [add_sub_cancel_right, c_br Z (by rw [h4]; exact hvr v hv), h4] at h6
      exact h6
  · -- the height
    have hcirc : ∀ v : ℂ, ‖J * v‖ = A → ‖uu Z J 0 v‖ ≤ R := by
      intro v hv
      obtain ⟨hv0, h4, h5⟩ := log_mem hJ1 hA0 hv.ge hv.le
      have h6 := h2 Z hk.2 J hJ.2.1 _ h5 J (by simp) le_rfl 0 (Nat.zero_le _)
      have h7 := (hB _ (mem_image_of_mem X h5)).trans (le_abs_self B)
      have hr : ‖exp (Complex.log v)‖ < rad Λ := by rw [h4]; exact hvr v hv.le
      have hs := br_lt hr
      set s := br (Complex.log v)
      have h8 : ‖vis Z.toCyc J 0 s‖ ≤ |B| + 1 := by
        have := norm_add_le (vis Z.toCyc J 0 s - X (Complex.log v + Real.log J)) (X (Complex.log v + Real.log J))
        rw [sub_add_cancel] at this; linarith
      have hδ := Cyc.δ_ne (Z := Z.toCyc) hs ((0 : ℕ) : ℤ)
      have h9 : uu Z J 0 v = Z.w ((0 : ℕ) : ℤ) s + Z.δ ((0 : ℕ) : ℤ) s * vis Z.toCyc J 0 s := by
        rw [vis, mul_div_cancel₀ _ hδ, add_sub_cancel, c_br Z hr, h4]; rfl
      have h10 : ‖Z.δ ((0 : ℕ) : ℤ) s‖ ≤ 10 := (norm_sub_le _ _).trans (by linarith [w_le Z hs (((0 : ℕ) : ℤ) + Z.h), w_le Z hs ((0 : ℕ) : ℤ)])
      rw [h9]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]
      have := mul_le_mul h10 h8 (norm_nonneg _) (by norm_num)
      linarith [w_le Z hs ((0 : ℕ) : ℤ)]
    have hJr : (0 : ℝ) < J := by exact_mod_cast hJ1
    have hn : ∀ v : ℂ, ‖(J : ℂ) * v‖ = J * ‖v‖ := fun v => by rw [norm_mul, Complex.norm_natCast]
    have h4 : ‖uu Z J 0 v‖ ≤ R := by
      refine maxp (A := A / J) (by positivity) (fun v hv => ?_) (fun v hv => ?_) ?_
      · rw [le_div_iff₀ hJr] at hv
        exact (uu_an Z J 0 (hvr v (by rw [hn]; linarith))).differentiableAt
      · refine hcirc v ?_
        rw [hn, hv, mul_div_cancel₀ _ hJr.ne']
      · rw [le_div_iff₀ hJr]; rw [hn] at hv; linarith
    have h5 := green_bound (Z.c_le _ (exp_mem (hvr v hv))) hR3 (N := J * Z.n) h4 hg
    push_cast at h5
    exact h5

end

end MLC.Visits
