/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.CoveringMap
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Tactic

/-!
# Winding numbers of periodic functions

A function `u : ℝ → ℂ` without zeros and with period one has the winding number `n` around `0` if
it has a continuous logarithm `L` with `L (x + 1) = L x + 2 π i n`. The winding number is unique
(`Winds.unique`), it is the same for all functions of a continuous family (`exists_winds`), and it
is odd if `u (x + 1 / 2) = - u x` (`Winds.odd`). If the function runs around the boundary of a
rectangle, it is the sum of the changes of the logarithms along the sides
(`Winds.rectangle`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Complex

namespace TopologyByExample.OpenProblems.Resolved.PlaneExterior

/-- The function `u` has a continuous logarithm which changes by `2 π i n` over a period. -/
@[expose] public def Winds (u : ℝ → ℂ) (n : ℤ) : Prop :=
  ∃ L : ℝ → ℂ, Continuous L ∧ (∀ x, exp (L x) = u x) ∧ ∀ x, L (x + 1) = L x + n * (2 * Real.pi * I)

/-- A continuous function without zeros on the plane has a continuous logarithm. -/
public theorem exists_log {H : ℝ × ℝ → ℂ} (hH : Continuous H) (h0 : ∀ p, H p ≠ 0) :
    ∃ L : ℝ × ℝ → ℂ, Continuous L ∧ ∀ p, exp (L p) = H p := by
  obtain ⟨L, ⟨-, hL⟩, -⟩ := isCoveringMap_exp.existsUnique_continuousMap_lifts
    (⟨fun p ↦ ⟨H p, h0 p⟩, hH.subtype_mk _⟩ : C(ℝ × ℝ, {z : ℂ // z ≠ 0})) (0, 0) (log (H (0, 0)))
    (Subtype.ext (exp_log (h0 _)))
  exact ⟨L, L.continuous, fun p ↦ congrArg Subtype.val (congrFun hL p)⟩

/-- Two continuous logarithms of a function differ by a constant. -/
public theorem log_unique {A : Type*} [TopologicalSpace A] {S : Set A} (hS : IsPreconnected S)
    {L M : A → ℂ} (hL : ContinuousOn L S) (hM : ContinuousOn M S)
    (h : ∀ x ∈ S, exp (L x) = exp (M x)) {x y : A} (hx : x ∈ S) (hy : y ∈ S) :
    L x - M x = L y - M y := by
  have hpi : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  -- the difference divided by `2 π i` has integer values
  let q (x : A) : ℝ := ((L x - M x) / (2 * Real.pi * I)).re
  have hq (x) (hx : x ∈ S) : ∃ n : ℤ, L x - M x = n * (2 * Real.pi * I) ∧ q x = n := by
    obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 (h x hx)
    refine ⟨n, by rw [hn]; ring, ?_⟩
    simp only [q]
    rw [hn, add_sub_cancel_left, mul_div_cancel_right₀ _ hpi, intCast_re]
  have hqc : ContinuousOn q S := continuous_re.comp_continuousOn
    ((hL.sub hM).div_const _)
  have hsub {x y : A} (hx : x ∈ S) (hy : y ∈ S) : ¬ q x < q y := by
    intro h
    obtain ⟨n, -, hn⟩ := hq x hx
    obtain ⟨m, -, hm⟩ := hq y hy
    rw [hn, hm, Int.cast_lt] at h
    have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
    obtain ⟨z, hz, hz'⟩ := (hS.image q hqc).ordConnected.out ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
      (show (n + 1 / 2 : ℝ) ∈ Icc (q x) (q y) from ⟨by rw [hn]; linarith, by rw [hm]; linarith⟩)
    obtain ⟨k, -, hk⟩ := hq z hz
    rw [hk] at hz'
    have h1 : (2 * k : ℝ) = 2 * n + 1 := by linarith
    have h2 : 2 * k = 2 * n + 1 := by exact_mod_cast h1
    omega
  obtain ⟨n, hn, hn'⟩ := hq x hx
  obtain ⟨m, hm, hm'⟩ := hq y hy
  have h1 := le_antisymm (not_lt.1 (hsub hy hx)) (not_lt.1 (hsub hx hy))
  rw [hn', hm'] at h1
  rw [hn, hm, Int.cast_injective h1]

public theorem Winds.unique {u : ℝ → ℂ} {n m : ℤ} (h : Winds u n) (h' : Winds u m) : n = m := by
  obtain ⟨L, hL, hLu, hLn⟩ := h
  obtain ⟨M, hM, hMu, hMm⟩ := h'
  have h1 := log_unique isPreconnected_univ hL.continuousOn hM.continuousOn
    (fun x _ ↦ (hLu x).trans (hMu x).symm) (mem_univ 0) (mem_univ (0 + 1))
  rw [hLn, hMm] at h1
  have h2 : (n : ℂ) * (2 * Real.pi * I) = m * (2 * Real.pi * I) := by linear_combination -h1
  exact_mod_cast mul_right_cancel₀ two_pi_I_ne_zero h2

/-- The functions of a continuous family have the same winding number. -/
public theorem exists_winds {H : ℝ × ℝ → ℂ} (hH : Continuous H) (h0 : ∀ p, H p ≠ 0)
    (hper : ∀ x t, H (x + 1, t) = H (x, t)) : ∃ n : ℤ, ∀ t, Winds (fun x ↦ H (x, t)) n := by
  obtain ⟨L, hL, hLH⟩ := exists_log hH h0
  have hexp : exp (L (0 + 1, 0)) = exp (L (0, 0)) := by rw [hLH, hLH, hper]
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 hexp
  refine ⟨n, fun t ↦ ⟨fun x ↦ L (x, t), by fun_prop, fun x ↦ hLH _, fun x ↦ ?_⟩⟩
  have h1 := log_unique (L := fun p : ℝ × ℝ ↦ L (p.1 + 1, p.2)) (M := L) isPreconnected_univ
    (by fun_prop) hL.continuousOn (fun p _ ↦ by rw [hLH, hLH, hper]) (mem_univ (x, t))
    (mem_univ (0, 0))
  dsimp only at h1
  rw [hn] at h1
  linear_combination h1

/-- The winding number is odd if the function changes its sign after half a period. -/
public theorem Winds.odd {u : ℝ → ℂ} {n : ℤ} (h : Winds u n) (hu : ∀ x, u (x + 1 / 2) = -u x) :
    n ≠ 0 := by
  obtain ⟨L, hL, hLu, hLn⟩ := h
  have hexp (x) : exp (L (x + 1 / 2)) = exp (L x + Real.pi * I) := by
    rw [exp_add, exp_pi_mul_I, hLu, hLu, hu]; ring
  obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 (hexp 0)
  have h1 := log_unique (L := fun x : ℝ ↦ L (x + 1 / 2)) (M := fun x ↦ L x + Real.pi * I)
    isPreconnected_univ (by fun_prop) (by fun_prop) (fun x _ ↦ hexp x) (mem_univ (0 + 1 / 2))
    (mem_univ 0)
  have h2 := hLn 0
  rw [show (0 : ℝ) + 1 = 0 + 1 / 2 + 1 / 2 by norm_num] at h2
  have h3 : (n : ℂ) * (2 * Real.pi * I) = (2 * k + 1 : ℤ) * (2 * Real.pi * I) := by
    push_cast
    linear_combination -h2 + h1 + 2 * hk
  have h4 : n = 2 * k + 1 := by exact_mod_cast mul_right_cancel₀ two_pi_I_ne_zero h3
  omega

/-! ### The boundary of a square -/

/-- The first coordinate of a loop around the boundary of the square `[-1, 1]²`. -/
@[expose] public noncomputable def side (x : ℝ) : ℝ :=
  max (-1) (min 1 (√2 * Real.cos (2 * Real.pi * x)))

public theorem continuous_side : Continuous side := by unfold side; fun_prop

public theorem abs_side_le (x : ℝ) : |side x| ≤ 1 :=
  abs_le.2 ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

public theorem side_add_half (x : ℝ) : side (x + 1 / 2) = -side x := by
  unfold side
  rw [show 2 * Real.pi * (x + 1 / 2) = 2 * Real.pi * x + Real.pi by ring, Real.cos_add_pi]
  rw [show √2 * -Real.cos (2 * Real.pi * x) = -(√2 * Real.cos (2 * Real.pi * x)) by ring]
  generalize √2 * Real.cos (2 * Real.pi * x) = y
  rcases le_total y 1 with h | h
  · rcases le_total (-1) y with h' | h'
    · rw [min_eq_right h, max_eq_right h', min_eq_right (by linarith), max_eq_right (by linarith)]
    · rw [min_eq_right h, max_eq_left h', min_eq_left (by linarith), max_eq_right (by norm_num)]
      norm_num
  · rw [min_eq_left h, max_eq_right (show (-1 : ℝ) ≤ 1 by norm_num),
      min_eq_right (show -y ≤ 1 by linarith), max_eq_left (show -y ≤ -1 by linarith)]

public theorem side_add_one (x : ℝ) : side (x + 1) = side x := by
  rw [show x + 1 = x + 1 / 2 + 1 / 2 by ring, side_add_half, side_add_half, neg_neg]

public theorem side_eq_one {x : ℝ} (hx : x ∈ Icc (-1 / 8 : ℝ) (1 / 8)) : side x = 1 := by
  have hpi := Real.pi_pos
  have h1 : Real.cos (Real.pi / 4) ≤ Real.cos (2 * Real.pi * x) := by
    rw [← Real.cos_abs (2 * Real.pi * x)]
    refine Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith) ?_
    rw [abs_le]
    constructor <;> nlinarith [hx.1, hx.2]
  rw [Real.cos_pi_div_four] at h1
  have h2 : 1 ≤ √2 * Real.cos (2 * Real.pi * x) := by
    have h3 := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    nlinarith [mul_le_mul_of_nonneg_left h1 (Real.sqrt_nonneg 2)]
  unfold side
  rw [min_eq_left h2]
  norm_num

/-- The loop does not pass through the centre. -/
public theorem side_ne_zero (x : ℝ) : ¬ (side x = 0 ∧ side (x - 1 / 4) = 0) := by
  rintro ⟨h1, h2⟩
  have key {y : ℝ} (h : max (-1) (min 1 y) = 0) : y = 0 := by
    rcases le_total 1 y with h' | h'
    · rw [min_eq_left h'] at h; norm_num at h
    · rw [min_eq_right h'] at h
      rcases le_total (-1) y with h'' | h''
      · rwa [max_eq_right h''] at h
      · rw [max_eq_left h''] at h; norm_num at h
  have h3 := key h1
  have h4 := key h2
  rw [show 2 * Real.pi * (x - 1 / 4) = 2 * Real.pi * x - Real.pi / 2 by ring,
    Real.cos_sub_pi_div_two] at h4
  have h5 := Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h6 := Real.sin_sq_add_cos_sq (2 * Real.pi * x)
  have h7 : √2 ≠ 0 := by positivity
  rw [(mul_eq_zero.1 h3).resolve_left h7, (mul_eq_zero.1 h4).resolve_left h7] at h6
  norm_num at h6

/-- The winding number of a function along the boundary of the rectangle `[0, 1] × [r, R]`. -/
public theorem Winds.rectangle {F : ℝ × ℝ → ℂ} (hF : Continuous F) {r R : ℝ}
    (hper : ∀ y, F (0, y) = F (1, y)) (h1 : ∀ y, F (1, y) ≠ 0) {a m n : ℤ}
    (ha : Winds (fun x ↦ F (x, R)) a) (hm : Winds (fun x ↦ F (x, r)) m)
    (hn : Winds (fun x ↦ F (1 / 2 + 1 / 2 * side x,
      (r + R) / 2 + (R - r) / 2 * side (x - 1 / 4))) n) : n = m - a := by
  obtain ⟨La, hLa, hLa', hLa1⟩ := ha
  obtain ⟨Lm, hLm, hLm', hLm1⟩ := hm
  obtain ⟨L, hL, hL', hL1⟩ := hn
  obtain ⟨V', hV', hVF⟩ := exists_log (H := fun p ↦ F (1, p.1)) (by fun_prop) fun p ↦ h1 _
  let V (y : ℝ) : ℂ := V' (y, 0)
  have hV : Continuous V := by fun_prop
  have hs := continuous_side
  -- the values of the loop on the four sides
  have s1 {x : ℝ} (hx : x ∈ Icc (-1 / 8 : ℝ) (1 / 8)) : side x = 1 := side_eq_one hx
  have s2 {x : ℝ} (hx : x ∈ Icc (1 / 8 : ℝ) (3 / 8)) : side (x - 1 / 4) = 1 :=
    side_eq_one ⟨by linarith [hx.1], by linarith [hx.2]⟩
  have s3 {x : ℝ} (hx : x ∈ Icc (3 / 8 : ℝ) (5 / 8)) : side x = -1 := by
    rw [show x = x - 1 / 2 + 1 / 2 by ring, side_add_half,
      side_eq_one ⟨by linarith [hx.1], by linarith [hx.2]⟩]
  have s4 {x : ℝ} (hx : x ∈ Icc (5 / 8 : ℝ) (7 / 8)) : side (x - 1 / 4) = -1 := by
    rw [show x - 1 / 4 = x - 3 / 4 + 1 / 2 by ring, side_add_half,
      side_eq_one ⟨by linarith [hx.1], by linarith [hx.2]⟩]
  have s5 : side (-1 / 8 - 1 / 4) = -1 := by
    have h2 := side_add_half (-1 / 8 - 1 / 4)
    rw [show (-1 / 8 - 1 / 4 + 1 / 2 : ℝ) = 1 / 8 by norm_num, s1 (by norm_num)] at h2
    linarith
  have hθ : Continuous fun x : ℝ ↦ 1 / 2 + 1 / 2 * side x := by fun_prop
  have hρ : Continuous fun x : ℝ ↦ (r + R) / 2 + (R - r) / 2 * side (x - 1 / 4) := by fun_prop
  -- the changes of the logarithm along the sides
  have e1 := log_unique (S := Icc (-1 / 8 : ℝ) (1 / 8)) isPreconnected_Icc hL.continuousOn
    (hV.comp hρ).continuousOn (fun x hx ↦ by
      rw [hL']; dsimp only [comp_apply]; rw [s1 hx]
      simp only [V, hVF]
      norm_num) (x := 1 / 8) (y := -1 / 8) (by norm_num) (by norm_num)
  have e2 := log_unique (S := Icc (1 / 8 : ℝ) (3 / 8)) isPreconnected_Icc hL.continuousOn
    (hLa.comp hθ).continuousOn (fun x hx ↦ by
      rw [hL', comp_apply, hLa']; dsimp only; rw [s2 hx]
      ring_nf) (x := 3 / 8) (y := 1 / 8) (by norm_num) (by norm_num)
  have e3 := log_unique (S := Icc (3 / 8 : ℝ) (5 / 8)) isPreconnected_Icc hL.continuousOn
    (hV.comp hρ).continuousOn (fun x hx ↦ by
      rw [hL']; dsimp only [comp_apply]; rw [s3 hx]
      simp only [V, hVF, ← hper]
      norm_num) (x := 5 / 8) (y := 3 / 8) (by norm_num) (by norm_num)
  have e4 := log_unique (S := Icc (5 / 8 : ℝ) (7 / 8)) isPreconnected_Icc hL.continuousOn
    (hLm.comp hθ).continuousOn (fun x hx ↦ by
      rw [hL', comp_apply, hLm']; dsimp only; rw [s4 hx]
      ring_nf) (x := 7 / 8) (y := 5 / 8) (by norm_num) (by norm_num)
  simp only [comp_apply] at e1 e2 e3 e4
  rw [s2 (x := 1 / 8) (by norm_num), s5] at e1
  rw [s3 (x := 3 / 8) (by norm_num), s1 (x := 1 / 8) (by norm_num)] at e2
  rw [s4 (x := 5 / 8) (by norm_num), s2 (x := 3 / 8) (by norm_num)] at e3
  rw [show side (7 / 8) = 1 by
    rw [show (7 / 8 : ℝ) = -1 / 8 + 1 by norm_num, side_add_one, s1 (by norm_num)],
    s3 (x := 5 / 8) (by norm_num)] at e4
  have h2 := hL1 (-1 / 8)
  have h3 := hLa1 0
  have h4 := hLm1 0
  rw [show (-1 / 8 : ℝ) + 1 = 7 / 8 by norm_num] at h2
  norm_num at h3 h4 e2 e4
  have h5 : (n : ℂ) * (2 * Real.pi * I) = (m - a : ℤ) * (2 * Real.pi * I) := by
    push_cast
    linear_combination -h2 + h4 - h3 + e1 + e2 + e3 + e4
  exact_mod_cast mul_right_cancel₀ two_pi_I_ne_zero h5

end TopologyByExample.OpenProblems.Resolved.PlaneExterior
