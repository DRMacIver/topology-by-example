/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Defs
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# A weakly chainable uniquely arcwise connected continuum: tools for the map onto `X`

Auxiliary functions for the continuous surjection from Sobolewski's chainable booklet onto the
agents' model `X` of his continuum (M. Sobolewski, *A weakly chainable uniquely arcwise connected
continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86, read in full). The
paper maps its booklet onto its continuum by a quotient map; here the continuum is the agents'
own concrete model in `ℝ⁴` with bridges, and the map onto it re-parametrises small windows of the
pages so that they run out along a bridge (or over the 5-od) and back. This file provides:

* the *stall* `stall c η`, a piecewise linear reparametrisation of `ℝ` that is the identity off
  `[c - η, c + η]` and constant `c` on `[c - η/3, c + η/3]`, and the *tent* `tent c η`, which is
  `0` off `(c - η/3, c + η/3)` and takes every value of `[0, 1]` there;
* `liftA g`, which transports a compactly supported function `g` of the page parameter `s` to a
  continuous function of the first coordinate `a = α s` (vanishing outside `(0, 2)`);
* elementary estimates: `α` is strictly increasing and `1`-Lipschitz, `ψ (α s) ≤ 2 / (1 + |s|)`,
  and the facts about `acc` needed for continuity (injectivity, isolation of the pages `≠ ±1`);
* a closed path `tour` through the 5-od, starting and ending at `Q`, with image the 5-od.

All of this is the agents' own construction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj

/-! ### The stall and the tent -/

/-- The stall around `0` of half-width `η`: identity off `[-η, η]`, zero on `[-η/3, η/3]`. -/
noncomputable def stallF (η u : ℝ) : ℝ :=
  max 0 (min u ((3 * u - η) / 2)) + min 0 (max u ((3 * u + η) / 2))

/-- The stall around `c` of half-width `η`. -/
noncomputable def stall (c η s : ℝ) : ℝ := c + stallF η (s - c)

/-- The tent around `c` of half-width `η / 3` and height `1`. -/
noncomputable def tent (c η s : ℝ) : ℝ := max 0 (1 - 3 * |s - c| / η)

/-- The stall is continuous. -/
theorem continuous_stall (c η : ℝ) : Continuous (stall c η) := by
  unfold stall stallF; fun_prop

/-- The tent is continuous. -/
theorem continuous_tent (c η : ℝ) : Continuous (tent c η) := by
  unfold tent; fun_prop

/-- Off `[c - η, c + η]` the stall is the identity. -/
theorem stall_of_le {c η s : ℝ} (hη : 0 ≤ η) (h : η ≤ |s - c|) : stall c η s = s := by
  unfold stall stallF
  rcases le_total 0 (s - c) with hu | hu
  · rw [abs_of_nonneg hu] at h
    rw [min_eq_left (by linarith), max_eq_right hu, max_eq_right (by linarith),
      min_eq_left (by linarith)]
    ring
  · rw [abs_of_nonpos hu] at h
    rw [min_eq_right (by linarith), max_eq_left (by linarith), max_eq_left (by linarith),
      min_eq_right hu]
    ring

/-- On `[c - η/3, c + η/3]` the stall is constant `c`. -/
theorem stall_of_abs_le {c η s : ℝ} (h : |s - c| ≤ η / 3) : stall c η s = c := by
  unfold stall stallF
  have h1 := abs_le.1 h
  rw [min_eq_right (by linarith), max_eq_left (by linarith), max_eq_right (by linarith),
    min_eq_left (by linarith)]
  ring

/-- The stall moves points towards `c`. -/
theorem abs_stall_sub_le (c η s : ℝ) : |stall c η s - c| ≤ |s - c| := by
  unfold stall stallF
  rw [add_sub_cancel_left]
  set u := s - c
  rcases le_total 0 u with hu | hu
  · have h2 : min 0 (max u ((3 * u + η) / 2)) = 0 :=
      min_eq_left (le_trans hu (le_max_left _ _))
    rw [h2, add_zero, abs_of_nonneg hu, abs_le]
    exact ⟨by linarith [le_max_left 0 (min u ((3 * u - η) / 2))],
      max_le hu (min_le_left _ _)⟩
  · have h2 : max 0 (min u ((3 * u - η) / 2)) = 0 :=
      max_eq_left (le_trans (min_le_left _ _) hu)
    rw [h2, zero_add, abs_of_nonpos hu, abs_le]
    exact ⟨by linarith [le_min hu (le_max_left u ((3 * u + η) / 2))],
      by linarith [min_le_left 0 (max u ((3 * u + η) / 2))]⟩

/-- Every value is taken by the stall at a point outside the middle third of the window, and
either at the value itself or inside the window. -/
theorem stall_surj {η : ℝ} (hη : 0 < η) (c s' : ℝ) :
    ∃ s, stall c η s = s' ∧ η / 3 ≤ |s - c| ∧ (s = s' ∨ |s - c| ≤ η) := by
  by_cases h : η ≤ |s' - c|
  · exact ⟨s', stall_of_le hη.le h, by linarith, Or.inl rfl⟩
  rw [not_le] at h
  have h' := abs_lt.1 h
  rcases le_total 0 (s' - c) with hu | hu
  · refine ⟨c + (2 * (s' - c) + η) / 3, ?_, ?_, Or.inr ?_⟩
    · unfold stall stallF
      rw [add_sub_cancel_left, min_eq_right (by linarith), max_eq_right (by linarith),
        max_eq_right (by linarith), min_eq_left (by linarith)]
      ring
    · rw [add_sub_cancel_left, abs_of_nonneg (by linarith)]; linarith
    · rw [add_sub_cancel_left, abs_of_nonneg (by linarith)]; linarith
  · refine ⟨c + (2 * (s' - c) - η) / 3, ?_, ?_, Or.inr ?_⟩
    · unfold stall stallF
      rw [add_sub_cancel_left, min_eq_right (by linarith), max_eq_left (by linarith),
        max_eq_right (by linarith), min_eq_right (by linarith)]
      ring
    · rw [add_sub_cancel_left, abs_of_nonpos (by linarith)]; linarith
    · rw [add_sub_cancel_left, abs_of_nonpos (by linarith)]; linarith

/-- The tent is nonnegative. -/
theorem tent_nonneg (c η s : ℝ) : 0 ≤ tent c η s := le_max_left _ _

/-- The tent is at most `1`. -/
theorem tent_le_one {c η s : ℝ} (hη : 0 ≤ η) : tent c η s ≤ 1 :=
  max_le zero_le_one (by linarith [div_nonneg (mul_nonneg zero_le_three (abs_nonneg (s - c))) hη])

/-- The tent vanishes off the middle third of the window. -/
theorem tent_of_le {c η s : ℝ} (hη : 0 < η) (h : η / 3 ≤ |s - c|) : tent c η s = 0 := by
  refine max_eq_left ?_
  rw [sub_nonpos, le_div_iff₀ hη]
  linarith

/-- The tent takes the value `β ∈ [0, 1]` at `c + (1 - β) η / 3`. -/
theorem tent_eq {c η β : ℝ} (hη : 0 < η) (hβ : β ∈ Icc (0 : ℝ) 1) :
    tent c η (c + (1 - β) * η / 3) = β ∧ |c + (1 - β) * η / 3 - c| ≤ η / 3 := by
  obtain ⟨hβ0, hβ1⟩ := hβ
  have h : |c + (1 - β) * η / 3 - c| = (1 - β) * η / 3 := by
    rw [add_sub_cancel_left, abs_of_nonneg (by nlinarith)]
  refine ⟨?_, by rw [h]; nlinarith⟩
  rw [tent, h, show 3 * ((1 - β) * η / 3) / η = 1 - β by field_simp, sub_sub_cancel,
    max_eq_right hβ0]

/-! ### Estimates on the page parametrisation -/

/-- `α` is strictly increasing. -/
theorem alpha_strictMono : StrictMono alpha := by
  intro s t hst
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs, alpha_of_nonneg (hs.trans hst.le)]
    have := one_div_lt_one_div_of_lt (by linarith : (0 : ℝ) < 1 + s) (by linarith : 1 + s < 1 + t)
    linarith
  · rcases le_total t 0 with ht | ht
    · rw [alpha_of_nonpos hs, alpha_of_nonpos ht]
      exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
    · rw [alpha_of_nonpos hs, alpha_of_nonneg ht]
      rcases eq_or_lt_of_le hs with rfl | hs'
      · have : 0 < t := hst
        have := one_div_lt_one_div_of_lt (by linarith : (0 : ℝ) < 1) (by linarith : 1 < 1 + t)
        norm_num at this ⊢; linarith
      · have h1 : 1 / (1 - s) < 1 := by rw [div_lt_one (by linarith)]; linarith
        have h2 : 1 / (1 + t) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
        linarith

private theorem alpha_lip_aux {s t : ℝ} (hs : 0 ≤ s) (ht : t ≤ 0) :
    |alpha s - alpha t| ≤ |s - t| := by
  rw [alpha_of_nonneg hs, alpha_of_nonpos ht]
  have h1 : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h2 : 1 / (1 - t) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  have h3 : 1 - 1 / (1 + s) ≤ s := by
    have : 1 - 1 / (1 + s) = s / (1 + s) := by
      have : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
      field_simp; ring
    rw [this]; exact div_le_self hs (by linarith)
  have h4 : 1 - 1 / (1 - t) ≤ -t := by
    have : 1 - 1 / (1 - t) = -t / (1 - t) := by
      have : (1 - t) ≠ 0 := (by linarith : (0 : ℝ) < 1 - t).ne'
      field_simp; ring
    rw [this]; exact div_le_self (by linarith) (by linarith)
  rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]
  linarith

/-- `α` is `1`-Lipschitz. -/
theorem abs_alpha_sub_le (s t : ℝ) : |alpha s - alpha t| ≤ |s - t| := by
  rcases le_total 0 s with hs | hs <;> rcases le_total 0 t with ht | ht
  · rw [alpha_of_nonneg hs, alpha_of_nonneg ht]
    have h1 : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
    have h2 : (1 + t) ≠ 0 := (by linarith : (0 : ℝ) < 1 + t).ne'
    have e : 2 - 1 / (1 + s) - (2 - 1 / (1 + t)) = (s - t) / ((1 + s) * (1 + t)) := by
      field_simp; ring
    rw [e, abs_div, abs_of_pos (show (0 : ℝ) < (1 + s) * (1 + t) by nlinarith)]
    exact div_le_self (abs_nonneg _) (by nlinarith)
  · exact alpha_lip_aux hs ht
  · rw [abs_sub_comm, abs_sub_comm s]; exact alpha_lip_aux ht hs
  · rw [alpha_of_nonpos hs, alpha_of_nonpos ht]
    have h1 : (1 - s) ≠ 0 := (by linarith : (0 : ℝ) < 1 - s).ne'
    have h2 : (1 - t) ≠ 0 := (by linarith : (0 : ℝ) < 1 - t).ne'
    have e : 1 / (1 - s) - 1 / (1 - t) = (s - t) / ((1 - s) * (1 - t)) := by
      field_simp; ring
    rw [e, abs_div, abs_of_pos (show (0 : ℝ) < (1 - s) * (1 - t) by nlinarith)]
    exact div_le_self (abs_nonneg _) (by nlinarith)

/-- The width factor along a page decays like `2 / (1 + |s|)`. -/
theorem psi_alpha_le (s : ℝ) : psi (alpha s) ≤ 2 / (1 + |s|) := by
  rcases le_total 0 s with hs | hs
  · rw [alpha_of_nonneg hs, abs_of_nonneg hs, psi]
    have h : 2 - (2 - 1 / (1 + s)) = 1 / (1 + s) := by ring
    rw [h, le_div_iff₀ (by linarith)]
    have h1 : 0 < 1 / (1 + s) := one_div_pos.2 (by linarith)
    have h2 : 1 / (1 + s) * (1 + s) = 1 := by
      have : (1 + s) ≠ 0 := (by linarith : (0 : ℝ) < 1 + s).ne'
      field_simp
    nlinarith
  · rw [alpha_of_nonpos hs, abs_of_nonpos hs, psi, ← sub_eq_add_neg]
    have h1 : 0 < 1 / (1 - s) := one_div_pos.2 (by linarith)
    have h2 : 1 / (1 - s) * (1 - s) = 1 := by
      have : (1 - s) ≠ 0 := (by linarith : (0 : ℝ) < 1 - s).ne'
      field_simp
    rw [le_div_iff₀ (by linarith)]
    nlinarith

/-- On `(0, 2)`, `sInv` is continuous. -/
theorem continuousOn_sInv : ContinuousOn sInv (Ioo 0 2) := by
  unfold sInv
  refine ContinuousOn.div (by fun_prop) (by fun_prop) fun a ha ↦ ?_
  have : |a - 1| < 1 := abs_sub_lt_iff.2 ⟨by linarith [ha.2], by linarith [ha.1]⟩
  linarith

/-! ### Transport to the first coordinate -/

/-- A function of the page parameter `s`, read as a function of the first coordinate `a = α s`
and extended by `0` outside `(0, 2)`. -/
noncomputable def liftA (g : ℝ → E4) (a : ℝ) : E4 :=
  if a ∈ Ioo (0 : ℝ) 2 then g (sInv a) else 0

/-- `liftA` of a continuous function vanishing for `|s| ≥ R` is continuous. -/
theorem continuous_liftA {g : ℝ → E4} (hg : Continuous g) (R : ℝ)
    (hR : ∀ s, R ≤ |s| → g s = 0) : Continuous (liftA g) := by
  rw [continuous_iff_continuousAt]
  intro a
  by_cases ha : a ∈ Ioo (0 : ℝ) 2
  · have hU : Ioo (0 : ℝ) 2 ∈ 𝓝 a := isOpen_Ioo.mem_nhds ha
    have heq : (fun a ↦ g (sInv a)) =ᶠ[𝓝 a] liftA g := by
      filter_upwards [hU] with b hb
      simp [liftA, hb]
    exact ContinuousAt.congr
      (hg.continuousAt.comp ((continuousOn_sInv a ha).continuousAt hU)) heq
  · have hR' : ∀ b, b ∉ Icc (alpha (-|R|)) (alpha |R|) → liftA g b = 0 := by
      intro b hb
      unfold liftA
      split_ifs with hb'
      · refine hR _ ?_
        have hb2 := alpha_sInv hb'
        simp only [mem_Icc, not_and_or, not_le] at hb
        rcases hb with hb | hb
        · rw [← hb2] at hb
          have := alpha_strictMono.lt_iff_lt.1 hb
          rw [abs_of_neg (by linarith [abs_nonneg R])]; linarith [le_abs_self R]
        · rw [← hb2] at hb
          have := alpha_strictMono.lt_iff_lt.1 hb
          rw [abs_of_pos (by linarith [abs_nonneg R])]; linarith [le_abs_self R]
      · rfl
    have hout : a ∉ Icc (alpha (-|R|)) (alpha |R|) := by
      intro h
      exact ha ⟨lt_of_lt_of_le (alpha_pos _) h.1, lt_of_le_of_lt h.2 (alpha_lt_two _)⟩
    have hev : liftA g =ᶠ[𝓝 a] fun _ ↦ 0 := by
      filter_upwards [isClosed_Icc.isOpen_compl.mem_nhds hout] with b hb
      exact hR' b hb
    exact continuousAt_const.congr hev.symm

/-- `liftA` is bounded by a bound of the function. -/
theorem norm_liftA_le {g : ℝ → E4} {r : ℝ} (hr : 0 ≤ r) (hg : ∀ s, ‖g s‖ ≤ r) (a : ℝ) :
    ‖liftA g a‖ ≤ r := by
  unfold liftA; split_ifs
  · exact hg _
  · simpa using hr

/-- `liftA` of `0`. -/
theorem liftA_zero (a : ℝ) : liftA (fun _ ↦ 0) a = 0 := by
  unfold liftA; split_ifs <;> rfl

/-! ### The accordion indices -/

/-- The accordion indices, in closed form. -/
theorem acc_eq (k : ℕ) : acc k =
    if Even k then 1 + 1 / (((k / 2 : ℕ) : ℝ) + 1) else -1 - 1 / (((k / 2 : ℕ) : ℝ) + 1) := rfl

private theorem inv_pos' (k : ℕ) : 0 < 1 / (((k / 2 : ℕ) : ℝ) + 1) := by positivity

private theorem inv_le_one' (k : ℕ) : 1 / (((k / 2 : ℕ) : ℝ) + 1) ≤ 1 := by
  rw [div_le_one (by positivity)]; linarith [(Nat.cast_nonneg (k / 2) : (0 : ℝ) ≤ _)]

/-- The absolute value of an accordion index. -/
theorem abs_acc (k : ℕ) : |acc k| = 1 + 1 / (((k / 2 : ℕ) : ℝ) + 1) := by
  have := inv_pos' k
  rw [acc_eq]; split_ifs
  · exact abs_of_pos (by linarith)
  · rw [abs_of_neg (by linarith)]; ring

/-- Accordion indices lie in `[-2, 2]`. -/
theorem abs_acc_le_two (k : ℕ) : |acc k| ≤ 2 := by
  rw [abs_acc]; linarith [inv_le_one' k]

/-- No accordion index is `1`. -/
theorem acc_ne_one (k : ℕ) : acc k ≠ 1 := fun h ↦ by
  have := abs_acc k; rw [h, abs_one] at this; linarith [inv_pos' k]

/-- No accordion index is `-1`. -/
theorem acc_ne_neg_one (k : ℕ) : acc k ≠ -1 := fun h ↦ by
  have := abs_acc k; rw [h, abs_neg, abs_one] at this; linarith [inv_pos' k]

/-- The first accordion index is `2`. -/
theorem acc_zero : acc 0 = 2 := by norm_num [acc]

/-- The sign of an accordion index is its parity. -/
theorem acc_pos_iff (k : ℕ) : 0 < acc k ↔ Even k := by
  have := inv_pos' k
  rw [acc_eq]; split_ifs with h
  · exact ⟨fun _ ↦ h, fun _ ↦ by linarith⟩
  · exact ⟨fun h' ↦ by linarith, fun h' ↦ (h h').elim⟩

/-- The accordion indexing is injective. -/
theorem acc_injective : Function.Injective acc := by
  intro i j h
  have hp : Even i ↔ Even j := by rw [← acc_pos_iff, ← acc_pos_iff, h]
  have ha := abs_acc i
  rw [h, abs_acc] at ha
  have h2 : ((i / 2 : ℕ) : ℝ) = ((j / 2 : ℕ) : ℝ) := by
    have h3 : 1 / (((j / 2 : ℕ) : ℝ) + 1) = 1 / (((i / 2 : ℕ) : ℝ) + 1) := by linarith
    rw [div_eq_div_iff (by positivity) (by positivity)] at h3
    linarith
  have h4 : i / 2 = j / 2 := by exact_mod_cast h2
  rcases Nat.even_or_odd i with hi | hi
  · have hj := hp.1 hi
    rw [Nat.even_iff] at hi hj; omega
  · have hj : Odd j := Nat.not_even_iff_odd.1 fun hj ↦ (Nat.not_even_iff_odd.2 hi) (hp.2 hj)
    rw [Nat.odd_iff] at hi hj; omega

private theorem gap (x y : ℕ) (hxy : x ≠ y) :
    1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ |1 / ((x : ℝ) + 1) - 1 / ((y : ℝ) + 1)| := by
  have hy0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
  have hx0 : (0 : ℝ) ≤ x := Nat.cast_nonneg x
  have e : 1 / ((y : ℝ) + 1) - 1 / ((y : ℝ) + 2) = 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) := by
    field_simp; ring
  rcases Nat.lt_or_gt_of_ne hxy with h | h
  · have h' : (x : ℝ) + 1 ≤ y := by exact_mod_cast h
    have h1 : 1 / (y : ℝ) ≤ 1 / ((x : ℝ) + 1) := one_div_le_one_div_of_le (by linarith) h'
    have e2 : 1 / (y : ℝ) - 1 / ((y : ℝ) + 1) = 1 / ((y : ℝ) * ((y : ℝ) + 1)) := by
      have : (y : ℝ) ≠ 0 := by linarith
      field_simp; ring
    have h3 : 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ 1 / ((y : ℝ) * ((y : ℝ) + 1)) :=
      one_div_le_one_div_of_le (by nlinarith) (by nlinarith)
    have h4 : 1 / ((y : ℝ) + 1) ≤ 1 / ((x : ℝ) + 1) :=
      one_div_le_one_div_of_le (by linarith) (by linarith)
    rw [abs_of_nonneg (by linarith)]
    linarith
  · have h' : (y : ℝ) + 1 ≤ x := by exact_mod_cast h
    have h1 : 1 / ((x : ℝ) + 1) ≤ 1 / ((y : ℝ) + 2) := one_div_le_one_div_of_le (by linarith)
      (by linarith)
    have h2 : 1 / ((y : ℝ) + 2) ≤ 1 / ((y : ℝ) + 1) := one_div_le_one_div_of_le (by linarith)
      (by linarith)
    rw [abs_of_nonpos (by linarith)]
    linarith

/-- The pages other than `±1` are isolated in `W`. -/
theorem acc_isolated (k₀ : ℕ) :
    ∃ r > 0, ∀ w ∈ W, |w - acc k₀| < r → w = acc k₀ := by
  set y : ℕ := k₀ / 2
  have hy0 : (0 : ℝ) ≤ y := Nat.cast_nonneg y
  refine ⟨1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)), by positivity, ?_⟩
  have hr1 : 1 / (((y : ℝ) + 1) * ((y : ℝ) + 2)) ≤ 1 / ((y : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by nlinarith)
  have hr2 : 1 / ((y : ℝ) + 1) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
  intro w hw hlt
  have habs := (abs_abs_sub_abs_le_abs_sub w (acc k₀)).trans_lt hlt
  rw [abs_acc] at habs
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [abs_one] at habs
    rw [show (1 : ℝ) - (1 + 1 / ((y : ℝ) + 1)) = -(1 / ((y : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)] at habs
    linarith
  · rw [abs_neg, abs_one] at habs
    rw [show (1 : ℝ) - (1 + 1 / ((y : ℝ) + 1)) = -(1 / ((y : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)] at habs
    linarith
  · rw [abs_acc] at habs
    have hk : k / 2 = y := by
      by_contra hne
      have := gap (k / 2) y hne
      rw [show (1 + 1 / (((k / 2 : ℕ) : ℝ) + 1)) - (1 + 1 / ((y : ℝ) + 1)) =
        1 / (((k / 2 : ℕ) : ℝ) + 1) - 1 / ((y : ℝ) + 1) by ring] at habs
      linarith
    have hpar : (Even k ↔ Even k₀) := by
      by_contra hne
      have h1 := abs_acc_le_two k
      have : 2 ≤ |acc k - acc k₀| := by
        have hk1 := abs_acc k; have hk2 := abs_acc k₀
        have := inv_pos' k; have := inv_pos' k₀
        rcases Nat.even_or_odd k with he | ho
        · have h0 : ¬ Even k₀ := fun h ↦ hne ⟨fun _ ↦ h, fun _ ↦ he⟩
          have hp := (acc_pos_iff k).2 he
          have hn : acc k₀ ≤ 0 := not_lt.1 fun h ↦ h0 ((acc_pos_iff k₀).1 h)
          rw [abs_of_pos hp] at hk1; rw [abs_of_nonpos hn] at hk2
          rw [abs_of_nonneg (by linarith)]; linarith
        · have h0 : Even k₀ := by
            by_contra h0
            exact hne ⟨fun h ↦ absurd h (Nat.not_even_iff_odd.2 ho), fun h ↦ absurd h h0⟩
          have hp := (acc_pos_iff k₀).2 h0
          have hn : acc k ≤ 0 := not_lt.1 fun h ↦ (Nat.not_even_iff_odd.2 ho) ((acc_pos_iff k).1 h)
          rw [abs_of_pos hp] at hk2; rw [abs_of_nonpos hn] at hk1
          rw [abs_of_nonpos (by linarith)]; linarith
      linarith
    congr 1
    rcases Nat.even_or_odd k with he | ho
    · have h0 := hpar.1 he
      rw [Nat.even_iff] at he h0; omega
    · have h0 : Odd k₀ := Nat.not_even_iff_odd.1 fun h ↦ (Nat.not_even_iff_odd.2 ho) (hpar.2 h)
      rw [Nat.odd_iff] at ho h0; omega

/-- Near `±1`, the first `N` accordion indices are avoided. -/
theorem eventually_ne_acc (N : ℕ) {w₀ : ℝ} (hw₀ : w₀ = 1 ∨ w₀ = -1) :
    ∀ᶠ w in 𝓝 w₀, ∀ k < N, w ≠ acc k := by
  have hfin : (acc '' Iio N).Finite := (finite_Iio N).image acc
  have hnot : w₀ ∉ acc '' Iio N := by
    rintro ⟨k, -, hk⟩
    rcases hw₀ with rfl | rfl
    · exact acc_ne_one k hk
    · exact acc_ne_neg_one k hk
  filter_upwards [hfin.isClosed.isOpen_compl.mem_nhds hnot] with w hw k hk hwk
  exact hw ⟨k, hk, hwk.symm⟩

/-- The bridge parameters grow linearly. -/
theorem abs_sk_ge (k : ℕ) : (k : ℝ) + 1 ≤ |sk k| := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · have h : 2 * m / 2 = m := by omega
    simp only [sk, even_two_mul, ite_true, h]
    rw [abs_of_nonneg (by positivity)]; push_cast; linarith
  · have h : (2 * m + 1) / 2 = m := by omega
    simp only [sk, Nat.not_even_bit1, ite_false, h]
    rw [abs_neg, abs_of_nonneg (by positivity)]; push_cast; linarith

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Surj
