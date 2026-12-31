/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Moving the graph of a function over a coordinate hyperplane

First shear in the normal coordinate, then move the base by an isotopy
whose time parameter is cut off away from the hyperplane. The two changes
can be performed within any prescribed open cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

private def shift (c r d u : ℝ) : ℝ := u + max (r - |u - c|) 0 * d

private theorem shift_outside {c r u : ℝ} (d : ℝ) (hu : r ≤ |u - c|) :
    shift c r d u = u := by
  rw [shift, max_eq_right (sub_nonpos.mpr hu), zero_mul, add_zero]

private theorem shift_bijective (c : ℝ) {r d : ℝ} (hr : 0 < r) (hd : |d| < 1) :
    Function.Bijective (shift c r d) := by
  constructor
  · intro x y h
    by_contra hxy
    have he : x - y = (max (r - |y - c|) 0 - max (r - |x - c|) 0) * d := by
      rw [sub_mul]
      unfold shift at h
      linarith
    have hb : |max (r - |y - c|) 0 - max (r - |x - c|) 0| ≤ |x - y| := by
      refine (abs_max_sub_max_le_abs _ _ _).trans ?_
      rw [sub_sub_sub_cancel_left]
      simpa only [sub_sub_sub_cancel_right] using abs_abs_sub_abs_le_abs_sub (x - c) (y - c)
    have hl := mul_lt_mul_of_pos_left hd (abs_pos.mpr (sub_ne_zero.mpr hxy))
    rw [mul_one] at hl
    exact (lt_irrefl |x - y|) ((congrArg abs he).trans_lt
      ((abs_mul _ _).trans_lt ((mul_le_mul_of_nonneg_right hb (abs_nonneg _)).trans_lt hl)))
  · intro y
    rcases le_or_gt r |y - c| with hy | hy
    · exact ⟨y, shift_outside d hy⟩
    have hc : Continuous (shift c r d) := by unfold shift; fun_prop
    have hm : y ∈ Icc (shift c r d (c - r)) (shift c r d (c + r)) := by
      rw [shift_outside d (by rw [show c - r - c = -r by linarith, abs_neg, abs_of_pos hr]),
        shift_outside d (by rw [add_sub_cancel_left, abs_of_pos hr])]
      rw [abs_lt] at hy
      exact ⟨by linarith, by linarith⟩
    obtain ⟨x, -, hx⟩ := intermediate_value_Icc (by linarith : c - r ≤ c + r)
      hc.continuousOn hm
    exact ⟨x, hx⟩

private theorem coeff_bound (s : I) {r : ℝ} (hr : 0 < r) (v : ℝ) :
    |(s : ℝ) * (v / r)| ≤ |v| / r := by
  rw [abs_mul, abs_of_nonneg s.property.1, abs_div, abs_of_pos hr]
  exact mul_le_of_le_one_left (by positivity) s.property.2

private theorem shift_bound (s : I) {r : ℝ} (hr : 0 < r) (c u v : ℝ) :
    dist (shift c r (s * (v / r)) u) u ≤ |v| := by
  rw [Real.dist_eq, shift, add_sub_cancel_left, abs_mul, abs_of_nonneg (le_max_right _ _)]
  exact (mul_le_mul (max_le (sub_le_self r (abs_nonneg _)) hr.le)
    (coeff_bound s hr v) (abs_nonneg _) hr.le).trans_eq (mul_div_cancel₀ _ hr.ne')

private def window (c r u : ℝ) : I :=
  ⟨max 0 (min 1 (2 - 2 * |u - c| / r)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem window_inner {c r u : ℝ} (hr : 0 < r) (hu : |u - c| ≤ r / 2) :
    window c r u = 1 := by
  have h : 2 * |u - c| / r ≤ 1 := (div_le_iff₀ hr).mpr (by linarith)
  apply Subtype.ext
  change max 0 (min 1 (2 - 2 * |u - c| / r)) = 1
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

private theorem window_outer {c r u : ℝ} (hr : 0 < r) (hu : r ≤ |u - c|) :
    window c r u = 0 := by
  have h : 2 ≤ 2 * |u - c| / r := (le_div_iff₀ hr).mpr (by linarith)
  apply Subtype.ext
  change max 0 (min 1 (2 - 2 * |u - c| / r)) = (0 : ℝ)
  exact max_eq_left ((min_le_right _ _).trans (by linarith))

variable {E : Type*} [MetricSpace E] [ProperSpace E] [Nonempty E]

/-- Extend a small graph displacement and an isotopy of its base to an
isotopy of the product, preserving a bound on each coordinate displacement. -/
theorem shear_isotopy (c : ℝ) {r ε : ℝ} (hr : 0 < r) {W : Set E}
    {v : E → ℝ} (hv : Continuous v) (hs : ∀ z ∉ W, v z = 0)
    (hb : ∀ z, |v z| < min (r / 2) ε)
    (k : Isotopy E) (hk : ∀ t z, z ∉ W → k.map t z = z)
    (hd : ∀ t z, dist (k.map t z) z < ε) :
    ∃ H : Isotopy (ℝ × E), (∀ z, H.map 1 (c, z) = (c + v z, k.map 1 z)) ∧
      (∀ t p, p ∉ ball c r ×ˢ W → H.map t p = p) ∧
      ∀ t p, dist (H.map t p) p < ε := by
  let g (t : I) (p : ℝ × E) := shift c r (t * (v p.2 / r)) p.1
  let f (t : I) (p : ℝ × E) := (g t p, k.map (t * window c r (g t p)) p.2)
  have hg : Continuous fun p : I × (ℝ × E) ↦ g p.1 p.2 := by unfold g shift; fun_prop
  have hw : Continuous (window c r) := by unfold window; fun_prop
  have ht : Continuous fun p : I × (ℝ × E) ↦ p.1 * window c r (g p.1 p.2) :=
    ((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp (hw.comp hg))).subtype_mk _
  have hf : Continuous fun p : I × (ℝ × E) ↦ f p.1 p.2 :=
    hg.prodMk (k.continuous.comp (ht.prodMk (continuous_snd.comp continuous_snd)))
  have h₀ (p : ℝ × E) : f 0 p = p := by
    apply Prod.ext
    · change shift c r ((0 : ℝ) * _) p.1 = _
      rw [zero_mul, shift, mul_zero, add_zero]
    · change k.map (0 * _) p.2 = _
      rw [zero_mul, k.start]
  have hz (t : I) (z : E) : Function.Bijective (shift c r (t * (v z / r))) := by
    apply shift_bijective c hr
    exact (coeff_bound t hr _).trans_lt ((div_lt_one hr).mpr
      ((lt_min_iff.mp (hb z)).1.trans (half_lt_self hr)))
  have hbij (t : I) : Function.Bijective (f t) := by
    constructor
    · rintro ⟨u, x⟩ ⟨w, y⟩ h
      have he : g t (u, x) = g t (w, y) := congrArg Prod.fst h
      have h' : k.map (t * window c r (g t (u, x))) x =
          k.map (t * window c r (g t (w, y))) y := congrArg Prod.snd h
      rw [he] at h'
      obtain rfl := (k.map _).injective h'
      exact Prod.ext ((hz t x).injective he) rfl
    · rintro ⟨u, y⟩
      obtain ⟨x, hx⟩ := (k.map (t * window c r u)).surjective y
      obtain ⟨w, hw⟩ := (hz t x).surjective u
      change g t (w, x) = u at hw
      refine ⟨(w, x), ?_⟩
      change (g t (w, x), k.map (t * window c r (g t (w, x))) x) = (u, y)
      rw [hw, hx]
  have hm (t : I) (p : ℝ × E) : dist (f t p) p < ε := by
    rw [Prod.dist_eq]
    exact max_lt ((shift_bound t hr _ _ _).trans_lt (lt_min_iff.mp (hb p.2)).2) (hd _ _)
  obtain ⟨H, hH⟩ := Isotopy.exists_of_bounded f hf h₀ hbij (fun t p ↦ (hm t p).le)
  refine ⟨H, fun z ↦ ?_, fun t p hp ↦ ?_, fun t p ↦ (hH t p).symm ▸ hm t p⟩
  · have he : g 1 (c, z) = c + v z := by
      change shift c r ((1 : ℝ) * (v z / r)) c = _
      rw [one_mul, shift, sub_self, abs_zero, sub_zero, max_eq_left hr.le,
        mul_div_cancel₀ _ hr.ne']
    have hi := window_inner (c := c) (u := c + v z) hr
      (by rw [add_sub_cancel_left]; exact (lt_min_iff.mp (hb z)).1.le)
    rw [hH]
    change (g 1 (c, z), k.map (1 * window c r (g 1 (c, z))) z) = _
    rw [he, hi, one_mul]
  · rw [hH]
    change (g t p, k.map (t * window c r (g t p)) p.2) = p
    by_cases hw : p.2 ∈ W
    · have hu : r ≤ |p.1 - c| := by
        rw [← Real.dist_eq]
        exact le_of_not_gt fun h ↦ hp ⟨h, hw⟩
      have he : g t p = p.1 := shift_outside _ hu
      rw [he, window_outer hr hu, mul_zero, k.start]
    · have he : g t p = p.1 := by
        unfold g shift
        rw [hs p.2 hw, zero_div, mul_zero, mul_zero, add_zero]
      rw [he, hk _ _ hw]

end TopologyByExample.FixedPointIndex
