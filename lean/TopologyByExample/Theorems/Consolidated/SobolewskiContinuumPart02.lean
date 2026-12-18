/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.SobolewskiContinuumPart02`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SobolewskiContinuum/Chain1.lean
section _Consolidated_001

/-!
# Sobolewski's chainable booklet `Z`: the chain maps

Ingredients for the proof that the booklet `Z` of M. Sobolewski (*A weakly chainable uniquely
arcwise connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86;
read in full) is chainable. The paper states this without proof, remarking that
`Z` is an inverse limit of chainable finite booklets; the explicit `ε`-maps below are the agents'
own.

Fix `m ≥ 1`. The pages are put in a chain: the *near* pages `±(1 + 1/n)` with `n ≤ 2m + 1`
receive the positions `0, …, 4m + 1` (`chainPos`), in the order `-2, 2, 3/2, -3/2, -4/3, 4/3,
…`, so that consecutive pages share a limit segment; all the other (*far*) pages are folded
onto the pages `1` (position `4m + 2`) and `-1` (position `4m + 3`). On each page a single map
`chainG` (or its mirror image `a ↦ 2 - a`, on pages of odd position) sends a strip
`a ≤ 1/(2m)` affinely by height onto `[0, 1]`, a strip `a ≥ 2 - 1/(2m + 1)` onto `[2, 3]`, and
the rest monotonically in `a` onto `[1, 2]`; the page of position `j` is shifted by `2j`
(`chainH`). We prove that `chainH` is continuous on the parameter space, constant on the
fibres of the booklet map `Gz`, and the facts about its level sets used in `Chain2`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-! ### The page map -/

/-- The left strip boundary `1/(2m)`. -/
noncomputable def chainAL (m : ℕ) : ℝ := 1 / (2 * (m : ℝ))

/-- The right strip boundary `2 - 1/(2m + 1)`. -/
noncomputable def chainAR (m : ℕ) : ℝ := 2 - 1 / (2 * (m : ℝ) + 1)

/-- The map of one page (of even position) onto `[0, 3]`. -/
noncomputable def chainG (m : ℕ) (p : ℝ × ℝ) : ℝ :=
  if p.1 ≤ chainAL m then (p.2 + 1) / 2
  else if chainAR m ≤ p.1 then 2 + (p.2 + 1) / 2
  else 1 + (p.1 - chainAL m) / (chainAR m - chainAL m)

/-- The mirror image `(a, b) ↦ (2 - a, b)` of the double `sin (1/x)`-curve. -/
def mirror (p : ℝ × ℝ) : ℝ × ℝ := (2 - p.1, p.2)

section Strips

variable {m : ℕ} (hm : 1 ≤ m)
include hm

/-- The left strip boundary is positive. -/
theorem chainAL_pos : 0 < chainAL m := by
  unfold chainAL; have : (1 : ℝ) ≤ m := by exact_mod_cast hm
  positivity

/-- The left strip boundary is at most `1/2`. -/
theorem chainAL_le_half : chainAL m ≤ 1 / 2 := by
  unfold chainAL; have : (1 : ℝ) ≤ m := by exact_mod_cast hm
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith

/-- The right strip boundary is less than `2`. -/
theorem chainAR_lt_two : chainAR m < 2 := by
  unfold chainAR; have : (0 : ℝ) ≤ m := by positivity
  have : 0 < 1 / (2 * (m : ℝ) + 1) := by positivity
  linarith

/-- The right strip boundary is at least `3/2`. -/
theorem three_halves_le_chainAR : 3 / 2 ≤ chainAR m := by
  unfold chainAR; have : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have : 1 / (2 * (m : ℝ) + 1) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
  linarith

/-- The right strip is not wider than the left one. -/
theorem two_sub_chainAR_le : 2 - chainAR m ≤ chainAL m := by
  unfold chainAR chainAL; have : (1 : ℝ) ≤ m := by exact_mod_cast hm
  rw [sub_sub_cancel, div_le_div_iff₀ (by positivity) (by positivity)]; linarith

/-- The strips are disjoint. -/
theorem chainAL_lt_chainAR : chainAL m < chainAR m := by
  linarith [chainAL_le_half hm, three_halves_le_chainAR hm]

/-- The left strip boundary is at a maximum of the curve. -/
theorem sigma_chainAL : sigma (chainAL m) = 1 := by
  have h := chainAL_le_half hm
  have h0 := chainAL_pos hm
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [sigma, min_eq_left (by linarith), chainAL, div_div_eq_mul_div, div_one,
    show π * (2 * (m : ℝ)) = (m : ℝ) * (2 * π) by ring, Real.cos_nat_mul_two_pi]

/-- The right strip boundary is at a minimum of the curve. -/
theorem sigma_chainAR : sigma (chainAR m) = -1 := by
  have h := three_halves_le_chainAR hm
  rw [sigma, min_eq_right (by linarith), chainAR, sub_sub_cancel, div_div_eq_mul_div, div_one,
    show π * (2 * (m : ℝ) + 1) = (m : ℝ) * (2 * π) + π by ring,
    Real.cos_nat_mul_two_pi_add_pi]

omit hm in
/-- The page map on the left strip. -/
theorem chainG_of_le {p : ℝ × ℝ} (h : p.1 ≤ chainAL m) : chainG m p = (p.2 + 1) / 2 := by
  rw [chainG, ite_eq_left h]

/-- The page map on the right strip. -/
theorem chainG_of_ge {p : ℝ × ℝ} (h : chainAR m ≤ p.1) : chainG m p = 2 + (p.2 + 1) / 2 := by
  rw [chainG, ite_eq_right (by linarith [chainAL_lt_chainAR hm]), ite_eq_left h]

omit hm in
/-- The page map between the strips. -/
theorem chainG_of_mem {p : ℝ × ℝ} (h1 : chainAL m < p.1) (h2 : p.1 < chainAR m) :
    chainG m p = 1 + (p.1 - chainAL m) / (chainAR m - chainAL m) := by
  rw [chainG, ite_eq_right (not_le.2 h1), ite_eq_right (not_le.2 h2)]

/-- The page map at the left limit segment. -/
theorem chainG_zero (b : ℝ) : chainG m (0, b) = (b + 1) / 2 :=
  chainG_of_le (chainAL_pos hm).le

/-- The page map at the right limit segment. -/
theorem chainG_two (b : ℝ) : chainG m (2, b) = 2 + (b + 1) / 2 :=
  chainG_of_ge hm (chainAR_lt_two hm).le

/-- The page map is continuous on the double `sin (1/x)`-curve. -/
theorem continuousOn_chainG : ContinuousOn (chainG m) Sset := by
  rw [continuousOn_iff_continuous_domRestrict]
  have hL := sigma_chainAL hm
  have hR := sigma_chainAR hm
  have hLR := chainAL_lt_chainAR hm
  have hd : chainAR m - chainAL m ≠ 0 := by linarith
  have hS : ∀ p : Sset, p.val.1 ∈ Ioo (0 : ℝ) 2 → p.val.2 = sigma p.val.1 :=
    fun p ↦ p.property.2.2
  change Continuous fun p : Sset ↦ if p.val.1 ≤ chainAL m then (p.val.2 + 1) / 2
    else if chainAR m ≤ p.val.1 then 2 + (p.val.2 + 1) / 2
    else 1 + (p.val.1 - chainAL m) / (chainAR m - chainAL m)
  refine Continuous.if_le (by fun_prop) (Continuous.if_le (by fun_prop) (by fun_prop)
    continuous_const (by fun_prop) fun p hp ↦ ?_) (by fun_prop) continuous_const fun p hp ↦ ?_
  · have h2 := hS p ⟨by linarith [chainAL_pos hm], by rw [← hp]; exact chainAR_lt_two hm⟩
    rw [h2, ← hp, hR, div_self hd]; norm_num
  · have h2 := hS p ⟨by rw [hp]; exact chainAL_pos hm, by linarith [chainAR_lt_two hm]⟩
    rw [ite_eq_right (by linarith), h2, hp, hL, sub_self, zero_div]; norm_num

/-- The page map takes values in `[0, 3]`. -/
theorem chainG_mem {p : ℝ × ℝ} (hp : p ∈ Sset) : chainG m p ∈ Icc (0 : ℝ) 3 := by
  have hb := hp.2.1
  have hLR := chainAL_lt_chainAR hm
  by_cases h1 : p.1 ≤ chainAL m
  · rw [chainG_of_le h1]; constructor <;> linarith [hb.1, hb.2]
  by_cases h2 : chainAR m ≤ p.1
  · rw [chainG_of_ge hm h2]; constructor <;> linarith [hb.1, hb.2]
  push Not at h1 h2
  rw [chainG_of_mem h1 h2]
  have : (p.1 - chainAL m) / (chainAR m - chainAL m) ≤ 1 := by
    rw [div_le_one (by linarith)]; linarith
  have : 0 ≤ (p.1 - chainAL m) / (chainAR m - chainAL m) :=
    div_nonneg (by linarith) (by linarith)
  constructor <;> linarith

/-- Values at most `1` come from the left strip. -/
theorem chainG_le_one {p : ℝ × ℝ} (hp : p ∈ Sset) (h : chainG m p ≤ 1) :
    p.1 ≤ chainAL m ∧ chainG m p = (p.2 + 1) / 2 := by
  have hb := hp.2.1
  have hLR := chainAL_lt_chainAR hm
  by_cases h1 : p.1 ≤ chainAL m
  · exact ⟨h1, chainG_of_le h1⟩
  exfalso
  by_cases h2 : chainAR m ≤ p.1
  · rw [chainG_of_ge hm h2] at h; linarith [hb.1]
  push Not at h1 h2
  rw [chainG_of_mem h1 h2] at h
  have : 0 < (p.1 - chainAL m) / (chainAR m - chainAL m) := div_pos (by linarith) (by linarith)
  linarith

/-- Values at least `2` come from the right strip. -/
theorem chainG_ge_two {p : ℝ × ℝ} (hp : p ∈ Sset) (h : 2 ≤ chainG m p) :
    chainAR m ≤ p.1 ∧ chainG m p = 2 + (p.2 + 1) / 2 := by
  have hb := hp.2.1
  have hLR := chainAL_lt_chainAR hm
  by_cases h2 : chainAR m ≤ p.1
  · exact ⟨h2, chainG_of_ge hm h2⟩
  exfalso
  by_cases h1 : p.1 ≤ chainAL m
  · rw [chainG_of_le h1] at h; linarith [hb.2]
  push Not at h1 h2
  rw [chainG_of_mem h1 h2] at h
  have : (p.1 - chainAL m) / (chainAR m - chainAL m) < 1 := by
    rw [div_lt_one (by linarith)]; linarith
  linarith

/-- The level sets of the page map: equal values force equal heights and either equal first
coordinates or first coordinates in the same strip. -/
theorem chainG_eq {p p' : ℝ × ℝ} (hp : p ∈ Sset) (hp' : p' ∈ Sset)
    (h : chainG m p = chainG m p') :
    p.2 = p'.2 ∧ (p.1 = p'.1 ∨ (p.1 ≤ chainAL m ∧ p'.1 ≤ chainAL m) ∨
      (chainAR m ≤ p.1 ∧ chainAR m ≤ p'.1)) := by
  have hLR := chainAL_lt_chainAR hm
  by_cases h1 : chainG m p ≤ 1
  · obtain ⟨ha, hv⟩ := chainG_le_one hm hp h1
    obtain ⟨ha', hv'⟩ := chainG_le_one hm hp' (h ▸ h1)
    exact ⟨by linarith, Or.inr (Or.inl ⟨ha, ha'⟩)⟩
  by_cases h2 : 2 ≤ chainG m p
  · obtain ⟨ha, hv⟩ := chainG_ge_two hm hp h2
    obtain ⟨ha', hv'⟩ := chainG_ge_two hm hp' (h ▸ h2)
    exact ⟨by linarith, Or.inr (Or.inr ⟨ha, ha'⟩)⟩
  push Not at h1 h2
  have mid : ∀ q : ℝ × ℝ, q ∈ Sset → 1 < chainG m q → chainG m q < 2 →
      chainAL m < q.1 ∧ q.1 < chainAR m := by
    intro q hq hq1 hq2
    refine ⟨not_le.1 fun hc ↦ ?_, not_le.1 fun hc ↦ ?_⟩
    · linarith [(chainG_le_one hm hq (by rw [chainG_of_le hc]; linarith [hq.2.1.2])).1,
        chainG_of_le hc, hq.2.1.2]
    · linarith [chainG_of_ge hm hc, hq.2.1.1]
  obtain ⟨ha1, ha2⟩ := mid p hp h1 h2
  obtain ⟨ha1', ha2'⟩ := mid p' hp' (h ▸ h1) (h ▸ h2)
  rw [chainG_of_mem ha1 ha2, chainG_of_mem ha1' ha2'] at h
  have hd : chainAR m - chainAL m ≠ 0 := by linarith
  have hx : p.1 = p'.1 := by
    have := h; field_simp at this; linarith
  have hb : p.2 = p'.2 := by
    rw [hp.2.2 ⟨by linarith [chainAL_pos hm], by linarith [chainAR_lt_two hm]⟩,
      hp'.2.2 ⟨by linarith [chainAL_pos hm], by linarith [chainAR_lt_two hm]⟩, hx]
  exact ⟨hb, Or.inl hx⟩

/-- The page map maps the double `sin (1/x)`-curve onto `[0, 3]`. -/
theorem chainG_surj {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 3) : ∃ p ∈ Sset, chainG m p = u := by
  have hLR := chainAL_lt_chainAR hm
  by_cases h1 : u ≤ 1
  · refine ⟨(0, 2 * u - 1), mem_Sset_zero ⟨by linarith [hu.1], by linarith⟩, ?_⟩
    rw [chainG_zero hm]; ring
  by_cases h2 : 2 ≤ u
  · refine ⟨(2, 2 * (u - 2) - 1), mem_Sset_two ⟨by linarith, by linarith [hu.2]⟩, ?_⟩
    rw [chainG_two hm]; ring
  push Not at h1 h2
  set a := chainAL m + (u - 1) * (chainAR m - chainAL m)
  have ha1 : chainAL m < a := by
    have := mul_pos (show 0 < u - 1 by linarith) (show 0 < chainAR m - chainAL m by linarith)
    simp only [a]; linarith
  have ha2 : a < chainAR m := by
    have := mul_lt_mul_of_pos_right (show u - 1 < 1 by linarith)
      (show 0 < chainAR m - chainAL m by linarith)
    simp only [a]; linarith
  have haI : a ∈ Ioo (0 : ℝ) 2 := ⟨by linarith [chainAL_pos hm], by linarith [chainAR_lt_two hm]⟩
  refine ⟨(a, sigma a), ⟨⟨haI.1.le, haI.2.le⟩,
    ⟨neg_one_le_cos _, cos_le_one _⟩, fun _ ↦ rfl⟩, ?_⟩
  rw [chainG_of_mem ha1 ha2]
  have hd : chainAR m - chainAL m ≠ 0 := by linarith
  simp only [a]; field_simp; ring

end Strips

/-- The double `sin (1/x)`-curve is symmetric under `a ↦ 2 - a`. -/
theorem sigma_two_sub (a : ℝ) : sigma (2 - a) = sigma a := by
  rw [sigma, sigma, sub_sub_cancel, min_comm]

/-- The mirror image preserves the double `sin (1/x)`-curve. -/
theorem mirror_mem {p : ℝ × ℝ} (hp : p ∈ Sset) : mirror p ∈ Sset := by
  obtain ⟨⟨h0, h2⟩, hb, hs⟩ := hp
  refine ⟨⟨by simp [mirror]; linarith, by simp [mirror]; linarith⟩, hb, fun h ↦ ?_⟩
  simp only [mirror] at h ⊢
  rw [sigma_two_sub]
  exact hs ⟨by linarith [h.2], by linarith [h.1]⟩

/-- The mirror image is continuous. -/
theorem continuous_mirror : Continuous mirror := by unfold mirror; fun_prop

/-! ### Positions of the pages in the chain -/

/-- The position of the page `w` in the chain (for the parameter `m`): near pages
`±(1 + 1/n)`, `n ≤ 2m + 1`, get distinct positions in `0, …, 4m + 1`; far pages get `4m + 2`
(positive) or `4m + 3` (negative). -/
noncomputable def chainPos (m : ℕ) (w : ℝ) : ℕ :=
  if |w| < 1 + 1 / (2 * (m : ℝ) + 1) then (if 0 < w then 4 * m + 2 else 4 * m + 3)
  else if (0 < w ↔ Odd (nIdx w)) then 2 * nIdx w - 1 else 2 * nIdx w - 2

private theorem far_iff {m n : ℕ} (hn : 1 ≤ n) :
    1 + 1 / (n : ℝ) < 1 + 1 / (2 * (m : ℝ) + 1) ↔ 2 * m + 1 < n := by
  rw [add_lt_add_iff_left, one_div_lt_one_div (by exact_mod_cast hn) (by positivity)]
  exact_mod_cast Iff.rfl

/-- The position of the page `1 + 1/n`. -/
theorem chainPos_wP (m : ℕ) {n : ℕ} (hn : 1 ≤ n) :
    chainPos m (wP n) = if n ≤ 2 * m + 1 then (if Odd n then 2 * n - 1 else 2 * n - 2)
      else 4 * m + 2 := by
  rw [chainPos, abs_wP, nIdx_wP]
  by_cases h : n ≤ 2 * m + 1
  · rw [ite_eq_right (by rw [far_iff hn]; omega), ite_eq_left h]
    simp only [wP_pos n, true_iff]
  · rw [ite_eq_left (by rw [far_iff hn]; omega), ite_eq_right h, ite_eq_left (wP_pos n)]

/-- The position of the page `-1 - 1/n`. -/
theorem chainPos_wN (m : ℕ) {n : ℕ} (hn : 1 ≤ n) :
    chainPos m (wN n) = if n ≤ 2 * m + 1 then (if Odd n then 2 * n - 2 else 2 * n - 1)
      else 4 * m + 3 := by
  rw [chainPos, abs_wN, nIdx_wN]
  have hneg : ¬ 0 < wN n := not_lt.2 (wN_neg n).le
  by_cases h : n ≤ 2 * m + 1
  · rw [ite_eq_right (by rw [far_iff hn]; omega), ite_eq_left h]
    by_cases ho : Odd n <;> simp [hneg, ho]
  · rw [ite_eq_left (by rw [far_iff hn]; omega), ite_eq_right h, ite_eq_right hneg]

/-- The position of the page `1`. -/
theorem chainPos_one (m : ℕ) : chainPos m 1 = 4 * m + 2 := by
  have : (0 : ℝ) < 1 / (2 * (m : ℝ) + 1) := by positivity
  rw [chainPos, ite_eq_left (by rw [abs_one]; linarith), ite_eq_left one_pos]

/-- The position of the page `-1`. -/
theorem chainPos_neg_one (m : ℕ) : chainPos m (-1) = 4 * m + 3 := by
  have : (0 : ℝ) < 1 / (2 * (m : ℝ) + 1) := by positivity
  rw [chainPos, ite_eq_left (by rw [abs_neg, abs_one]; linarith),
    ite_eq_right (by norm_num)]

/-- Far pages are close to `±1` in both page coordinates. -/
theorem far_bounds {m : ℕ} (hm : 1 ≤ m) {w : ℝ} (hw : w ∈ W)
    (hfar : |w| < 1 + 1 / (2 * (m : ℝ) + 1)) :
    |pz w - (if 0 < w then 1 else -1)| ≤ 1 / m ∧ |qz w - 1| ≤ 1 / m := by
  have h1 := (abs_mem_of_mem_W hw).1
  have hm' : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hle : 2 / (2 * (m : ℝ) + 1) ≤ 1 / m := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]; linarith
  have hle' : 1 / (2 * (m : ℝ) + 1) ≤ 2 / (2 * (m : ℝ) + 1) :=
    div_le_div_of_nonneg_right (by norm_num) (by positivity)
  refine ⟨?_, ?_⟩
  · rcases lt_or_gt_of_ne (ne_zero_of_mem_W hw) with h | h
    · rw [ite_eq_right (not_lt.2 h.le), sub_neg_eq_add]
      have := pz_bound_neg hw h
      have : 2 * (|w| - 1) ≤ 2 * (1 / (2 * (m : ℝ) + 1)) := by linarith
      rw [mul_one_div] at this
      linarith
    · rw [ite_eq_left h]
      have := pz_bound_pos hw h
      linarith
  · rw [qz, abs_of_nonneg (by linarith)]; linarith

/-- Classification of the pages by position. -/
theorem chainPos_cases {m : ℕ} (hm : 1 ≤ m) {w : ℝ} (hw : w ∈ W) :
    (|w| < 1 + 1 / (2 * (m : ℝ) + 1) ∧ 0 < w ∧ chainPos m w = 4 * m + 2) ∨
    (|w| < 1 + 1 / (2 * (m : ℝ) + 1) ∧ w < 0 ∧ chainPos m w = 4 * m + 3) ∨
    (∃ n, 1 ≤ n ∧ n ≤ 2 * m + 1 ∧ w = wP n ∧
      chainPos m w = if n % 2 = 1 then 2 * n - 1 else 2 * n - 2) ∨
    (∃ n, 1 ≤ n ∧ n ≤ 2 * m + 1 ∧ w = wN n ∧
      chainPos m w = if n % 2 = 1 then 2 * n - 2 else 2 * n - 1) := by
  have hpos : (0 : ℝ) < 1 / (2 * (m : ℝ) + 1) := by positivity
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · exact Or.inl ⟨by rw [abs_one]; linarith, one_pos, chainPos_one m⟩
  · exact Or.inr (Or.inl ⟨by rw [abs_neg, abs_one]; linarith, by norm_num, chainPos_neg_one m⟩)
  · by_cases h : n ≤ 2 * m + 1
    · refine Or.inr (Or.inr (Or.inl ⟨n, hn, h, rfl, ?_⟩))
      rw [chainPos_wP m hn, ite_eq_left h]; simp only [Nat.odd_iff]
    · refine Or.inl ⟨by rw [abs_wP, far_iff hn]; omega, wP_pos n, ?_⟩
      rw [chainPos_wP m hn, ite_eq_right h]
  · by_cases h : n ≤ 2 * m + 1
    · refine Or.inr (Or.inr (Or.inr ⟨n, hn, h, rfl, ?_⟩))
      rw [chainPos_wN m hn, ite_eq_left h]; simp only [Nat.odd_iff]
    · refine Or.inr (Or.inl ⟨by rw [abs_wN, far_iff hn]; omega, wN_neg n, ?_⟩)
      rw [chainPos_wN m hn, ite_eq_right h]

/-- Positions are at most `4m + 3`. -/
theorem chainPos_le {m : ℕ} (hm : 1 ≤ m) {w : ℝ} (hw : w ∈ W) : chainPos m w ≤ 4 * m + 3 := by
  rcases chainPos_cases hm hw with ⟨-, -, h⟩ | ⟨-, -, h⟩ | ⟨n, -, hn, -, h⟩ | ⟨n, -, hn, -, h⟩ <;>
    rw [h] <;> (try split_ifs) <;> omega

/-- Every position `j ≤ 4m + 3` is taken by some page. -/
theorem exists_chainPos_eq {m : ℕ} {j : ℕ} (hj : j ≤ 4 * m + 3) :
    ∃ w ∈ W, chainPos m w = j := by
  by_cases h2 : j = 4 * m + 2
  · exact ⟨1, one_mem_W, by rw [chainPos_one, h2]⟩
  by_cases h3 : j = 4 * m + 3
  · exact ⟨-1, neg_one_mem_W, by rw [chainPos_neg_one, h3]⟩
  set n := j / 2 + 1
  have hn : 1 ≤ n := by omega
  have hn' : n ≤ 2 * m + 1 := by omega
  have hP := chainPos_wP m hn
  have hN := chainPos_wN m hn
  rw [ite_eq_left hn'] at hP hN
  simp only [Nat.odd_iff] at hP hN
  by_cases hj2 : (j % 2 = 1 ↔ n % 2 = 1)
  · refine ⟨wP n, wP_mem_W hn, ?_⟩
    rw [hP]; split_ifs <;> omega
  · refine ⟨wN n, wN_mem_W hn, ?_⟩
    rw [hN]; split_ifs <;> omega

/-! ### Local constancy of the positions -/

/-- The position is locally constant on `W`. -/
theorem chainPos_eventually (m : ℕ) {w₀ : ℝ} (hw₀ : w₀ ∈ W) :
    ∀ᶠ w in 𝓝[W] w₀, chainPos m w = chainPos m w₀ := by
  by_cases hfar : |w₀| < 1 + 1 / (2 * (m : ℝ) + 1)
  · apply eventually_nhdsWithin_of_eventually_nhds
    have hopen : IsOpen {w : ℝ | |w| < 1 + 1 / (2 * (m : ℝ) + 1)} :=
      isOpen_lt continuous_abs continuous_const
    rcases lt_or_gt_of_ne (ne_zero_of_mem_W hw₀) with h | h
    · filter_upwards [hopen.mem_nhds hfar, isOpen_gt' 0 |>.mem_nhds h] with w hw1 hw2
      simp only [chainPos, ite_eq_left hfar, ite_eq_left (show |w| < _ from hw1),
        ite_eq_right (not_lt.2 h.le), ite_eq_right (not_lt.2 (le_of_lt hw2))]
    · filter_upwards [hopen.mem_nhds hfar, isOpen_lt' 0 |>.mem_nhds h] with w hw1 hw2
      simp only [chainPos, ite_eq_left hfar, ite_eq_left (show |w| < _ from hw1),
        ite_eq_left h, ite_eq_left (show 0 < w from hw2)]
  · have h1 : 1 < |w₀| := by
      have : (0 : ℝ) < 1 / (2 * (m : ℝ) + 1) := by positivity
      linarith [not_lt.1 hfar]
    exact (W_isolated h1).mono fun w hw ↦ by rw [hw]

/-! ### The chain map on the parameter space -/

/-- The page map at position `j`: `chainG` for even `j`, its mirror image for odd `j`. -/
noncomputable def chainGr (m j : ℕ) (p : ℝ × ℝ) : ℝ :=
  if Even j then chainG m p else chainG m (mirror p)

/-- The chain map on the parameter space: the page of position `j` is mapped into
`[2j, 2j + 3]`. -/
noncomputable def chainH (m : ℕ) (x : (ℝ × ℝ) × ℝ) : ℝ :=
  2 * (chainPos m x.2 : ℝ) + chainGr m (chainPos m x.2) x.1

/-- The page map at a given position is continuous. -/
theorem continuousOn_chainGr {m : ℕ} (hm : 1 ≤ m) (j : ℕ) : ContinuousOn (chainGr m j) Sset := by
  unfold chainGr
  split_ifs
  · exact continuousOn_chainG hm
  · exact (continuousOn_chainG hm).comp continuous_mirror.continuousOn fun _ hp ↦ mirror_mem hp

/-- The page map at a given position takes values in `[0, 3]`. -/
theorem chainGr_mem {m : ℕ} (hm : 1 ≤ m) (j : ℕ) {p : ℝ × ℝ} (hp : p ∈ Sset) :
    chainGr m j p ∈ Icc (0 : ℝ) 3 := by
  unfold chainGr
  split_ifs
  · exact chainG_mem hm hp
  · exact chainG_mem hm (mirror_mem hp)

/-- The chain map is continuous on the parameter space. -/
theorem continuousOn_chainH {m : ℕ} (hm : 1 ≤ m) : ContinuousOn (chainH m) Kset := by
  intro x hx
  have hev : ∀ᶠ y in 𝓝[Kset] x, chainPos m y.2 = chainPos m x.2 :=
    (continuous_snd.continuousWithinAt.tendsto_nhdsWithin
      (fun y hy ↦ hy.2 : MapsTo Prod.snd Kset W)).eventually (chainPos_eventually m hx.2)
  have hc : ContinuousWithinAt
      (fun y : (ℝ × ℝ) × ℝ ↦ 2 * (chainPos m x.2 : ℝ) + chainGr m (chainPos m x.2) y.1) Kset x :=
    continuousWithinAt_const.add (((continuousOn_chainGr hm _).comp continuous_fst.continuousOn
      (fun y hy ↦ hy.1 : MapsTo Prod.fst Kset Sset)) x hx)
  exact hc.congr_of_eventuallyEq (hev.mono fun y hy ↦ by simp only [chainH, hy]) rfl

/-- The chain map takes values in `[0, 8m + 9]`. -/
theorem chainH_mem {m : ℕ} (hm : 1 ≤ m) {x : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) :
    chainH m x ∈ Icc (0 : ℝ) (8 * m + 9) := by
  have h1 := chainGr_mem hm (chainPos m x.2) hx.1
  have h2 : (chainPos m x.2 : ℝ) ≤ 4 * m + 3 := by exact_mod_cast chainPos_le hm hx.2
  have h3 : (0 : ℝ) ≤ chainPos m x.2 := by positivity
  unfold chainH
  constructor <;> linarith [h1.1, h1.2]

/-- The chain map is onto `[0, 8m + 9]`. -/
theorem chainH_surj {m : ℕ} (hm : 1 ≤ m) {v : ℝ} (hv : v ∈ Icc (0 : ℝ) (8 * m + 9)) :
    ∃ x ∈ Kset, chainH m x = v := by
  set j := min ⌊v / 2⌋₊ (4 * m + 3)
  have hj : j ≤ 4 * m + 3 := min_le_right _ _
  have hu : v - 2 * j ∈ Icc (0 : ℝ) 3 := by
    by_cases h : ⌊v / 2⌋₊ ≤ 4 * m + 3
    · have hjj : j = ⌊v / 2⌋₊ := min_eq_left h
      have h1 := Nat.floor_le (show 0 ≤ v / 2 by linarith [hv.1])
      have h2 := Nat.lt_floor_add_one (v / 2)
      rw [hjj]; constructor <;> linarith
    · have hjj : j = 4 * m + 3 := min_eq_right (by omega)
      have h1 : ((4 * m + 4 : ℕ) : ℝ) ≤ v / 2 :=
        (Nat.le_floor_iff (by linarith [hv.1])).1 (by omega)
      push_cast at h1
      rw [hjj]; push_cast; constructor <;> linarith [hv.2]
  obtain ⟨w, hw, hwj⟩ := exists_chainPos_eq hj
  obtain ⟨p, hp, hpu⟩ := chainG_surj hm hu
  by_cases he : Even j
  · refine ⟨(p, w), ⟨hp, hw⟩, ?_⟩
    simp only [chainH, chainGr, hwj, he, ite_true, hpu]; ring
  · refine ⟨(mirror p, w), ⟨mirror_mem hp, hw⟩, ?_⟩
    have hmm : mirror (mirror p) = p := by simp only [mirror, sub_sub_cancel, Prod.mk.eta]
    simp only [chainH, chainGr, hwj, he, ite_false, hmm, hpu]; ring

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_001

-- Source: SobolewskiContinuum/Local.lean
section _Consolidated_002

/-!
# A weakly chainable uniquely arcwise connected continuum: local behaviour of paths

For the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full), three facts about paths in the
continuum:

* the sine lemma: a path through a point of a limit segment stays, nearby, in the plane of that
  segment (the pages oscillate between heights `1` and `-1` near the segments);
* the line lemma: a path through a point of the page `1` (resp. `-1`) stays nearby in that page
  together with the arm of the 5-od ending at `A` (resp. `C`), because the page index `c / ψ(a)`
  is continuous near such a point and takes values in the countable set `W`;
* the finite-stage lemma: the range of every path lies in one of the finite stages.

The model and the arguments are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Preliminaries -/

theorem exists_preconnected_nhds {t : I} {U : Set I} (hU : U ∈ 𝓝 t) :
    ∃ J ∈ 𝓝 t, IsPreconnected J ∧ J ⊆ U := by
  obtain ⟨a, b, -, hm, hs⟩ := exists_Icc_mem_subset_of_mem_nhds hU
  exact ⟨_, hm, isPreconnected_Icc, hs⟩

theorem continuousAt_sigma {a : ℝ} (ha : a ∈ Ioo (0 : ℝ) 2) : ContinuousAt sigma a := by
  have hm : 0 < min a (2 - a) := lt_min ha.1 (by linarith [ha.2])
  have hmin : Continuous fun x : ℝ ↦ min x (2 - x) := continuous_id.min (continuous_const.sub
    continuous_id)
  exact Real.continuous_cos.continuousAt.comp
    (continuousAt_const.div hmin.continuousAt hm.ne')

theorem continuousAt_omega {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) : ContinuousAt omega p := by
  have hc : Continuous fun q : E4 ↦ psi q.1 := by unfold psi; fun_prop
  change ContinuousAt (fun q : E4 ↦ q.2.2.1 / psi q.1) p
  exact ContinuousAt.div (by fun_prop) hc.continuousAt (psi_pos hp).ne'

theorem continuousOn_omega : ContinuousOn omega {q : E4 | q.1 ∈ Ioo (0 : ℝ) 2} :=
  fun _ hp ↦ (continuousAt_omega hp).continuousWithinAt

theorem fst_mem_Icc_of_mem_Xset {q : E4} (h : q ∈ Xset) : q.1 ∈ Icc (0 : ℝ) 2 := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1]; norm_num
  · rw [(of_mem_segI' h).1]; norm_num
  · exact Ioo_subset_Icc_self (fst_mem_Ioo_of_mem_line h)
  · rw [fst_of_mem_bridge h]; exact Ioo_subset_Icc_self (alpha_mem_Ioo _)
  · exact fst_mem_Icc_of_mem_fiveOd h

/-- Points of the continuum over `(0, 2)` off the 5-od satisfy `b = σ(a)`; on the 5-od
`b = -3` unless `a ∈ {0, 1, 2}`. -/
theorem b_of_mem_Xset {q : E4} (h : q ∈ Xset) (h0 : 0 < q.1) (h2 : q.1 < 2) (h1 : q.1 ≠ 1) :
    q.2.1 = sigma q.1 ∨ q.2.1 = -3 := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1] at h0; exact (lt_irrefl _ h0).elim
  · rw [(of_mem_segI' h).1] at h2; exact (lt_irrefl _ h2).elim
  · exact Or.inl (b_eq_sigma_of_mem_line h)
  · exact Or.inl (b_eq_sigma_of_mem_bridge h)
  · right
    rcases mem_fiveOd.1 h with h | h | h | h | h
    · exact (h1 h.1).elim
    · rcases h.2.2 with h | h
      · rw [h.1] at h2; exact (lt_irrefl _ h2).elim
      · exact h.1
    · exact (h1 h.1).elim
    · rcases h.2.2 with h | h
      · rw [h.1] at h0; exact (lt_irrefl _ h0).elim
      · exact h.1
    · exact (h1 h.1).elim

/-! ### The sine lemma -/

theorem cos_pi_div_inv_even (n : ℕ) : Real.cos (π / (1 / (2 * (n : ℝ) + 2))) = 1 := by
  rw [div_div_eq_mul_div, div_one,
    show π * (2 * (n : ℝ) + 2) = ((2 * n + 2 : ℕ) : ℝ) * π by push_cast; ring,
    Real.cos_nat_mul_pi, Even.neg_one_pow ⟨n + 1, by ring⟩]

theorem cos_pi_div_inv_odd (n : ℕ) : Real.cos (π / (1 / (2 * (n : ℝ) + 3))) = -1 := by
  rw [div_div_eq_mul_div, div_one,
    show π * (2 * (n : ℝ) + 3) = ((2 * n + 3 : ℕ) : ℝ) * π by push_cast; ring,
    Real.cos_nat_mul_pi, Odd.neg_one_pow ⟨n + 1, by ring⟩]

/-- The core of the sine lemma: a coordinate `u ≥ 0` such that the points with `0 < u < 1` have
height `cos (π / u)` or `-3` cannot leave `0` along a path at a height above `-3`. -/
theorem eventually_eq_zero_of_sine {u : E4 → ℝ} (hu : Continuous u)
    (h0 : ∀ q ∈ Xset, 0 ≤ u q)
    (hX : ∀ q ∈ Xset, 0 < u q → u q < 1 → q.2.1 = Real.cos (π / u q) ∨ q.2.1 = -3)
    (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I} (ht : u (γ t) = 0) (hb : -3 < (γ t).2.1) :
    ∀ᶠ t' in 𝓝 t, u (γ t') = 0 := by
  set b0 := (γ t).2.1
  set η := min (1 / 2 : ℝ) ((b0 + 3) / 2) with hη
  have hη0 : 0 < η := lt_min (by norm_num) (by linarith)
  have hcb : Continuous fun t' ↦ (γ t').2.1 := by fun_prop
  have hcu : Continuous fun t' ↦ u (γ t') := hu.comp γ.continuous
  have hU : {t' | |(γ t').2.1 - b0| < η} ∩ {t' | u (γ t') < 1} ∈ 𝓝 t := by
    refine inter_mem ?_ ?_
    · exact (hcb.sub continuous_const).abs.continuousAt.preimage_mem_nhds
        (isOpen_Iio.mem_nhds (by simp only [Pi.sub_apply, sub_self, abs_zero, mem_Iio, hη0]))
    · exact hcu.continuousAt.preimage_mem_nhds (isOpen_Iio.mem_nhds (by simp [ht]))
  obtain ⟨J, hJ, hJc, hJU⟩ := exists_preconnected_nhds hU
  filter_upwards [hJ] with t1 ht1
  by_contra hne
  have hpos : 0 < u (γ t1) := (h0 _ (hγ (mem_range_self t1))).lt_of_ne' hne
  have himg : IsPreconnected ((fun t' ↦ u (γ t')) '' J) := hJc.image _ hcu.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  have hv1 : 1 / (2 * (n : ℝ) + 2) ∈ Icc 0 (u (γ t1)) := by
    refine ⟨by positivity, le_of_lt (lt_of_le_of_lt ?_ hn)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  have hv2 : 1 / (2 * (n : ℝ) + 3) ∈ Icc 0 (u (γ t1)) := by
    refine ⟨by positivity, le_of_lt (lt_of_le_of_lt ?_ hn)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  have hsub := himg.Icc_subset (mem_image_of_mem _ (mem_of_mem_nhds hJ))
    (mem_image_of_mem _ ht1)
  rw [ht] at hsub
  obtain ⟨t2, ht2J, ht2⟩ := hsub hv1
  obtain ⟨t3, ht3J, ht3⟩ := hsub hv2
  have key : ∀ t' ∈ J, ∀ v : ℝ, u (γ t') = v → 0 < v → (γ t').2.1 = Real.cos (π / v) := by
    intro t' ht' v hv hv0
    obtain ⟨(hb' : |(γ t').2.1 - b0| < η), (hu' : u (γ t') < 1)⟩ := hJU ht'
    rcases hX _ (hγ (mem_range_self t')) (hv ▸ hv0) hu' with h | h
    · rw [h, hv]
    · rw [h] at hb'
      have : η ≤ (b0 + 3) / 2 := min_le_right _ _
      rw [abs_lt] at hb'
      linarith [hb'.1]
  have e2 := key t2 ht2J _ ht2 (by positivity)
  have e3 := key t3 ht3J _ ht3 (by positivity)
  rw [cos_pi_div_inv_even] at e2
  rw [cos_pi_div_inv_odd] at e3
  have a2 : |(γ t2).2.1 - b0| < η := (hJU ht2J).1
  have a3 : |(γ t3).2.1 - b0| < η := (hJU ht3J).1
  rw [e2, abs_lt] at a2
  rw [e3, abs_lt] at a3
  have : η ≤ 1 / 2 := min_le_left _ _
  linarith [a2.1, a3.2]

theorem sine_left {q : E4} (h : q ∈ Xset) (h0 : 0 < q.1) (h1 : q.1 < 1) :
    q.2.1 = Real.cos (π / q.1) ∨ q.2.1 = -3 := by
  rcases b_of_mem_Xset h h0 (by linarith) (by linarith) with h | h
  · left; rw [h, sigma, min_eq_left (by linarith)]
  · exact Or.inr h

theorem sine_right {q : E4} (h : q ∈ Xset) (h0 : 0 < 2 - q.1) (h1 : 2 - q.1 < 1) :
    q.2.1 = Real.cos (π / (2 - q.1)) ∨ q.2.1 = -3 := by
  rcases b_of_mem_Xset h (by linarith) (by linarith) (by linarith) with h | h
  · left; rw [h, sigma, min_eq_right (by linarith)]
  · exact Or.inr h

/-! ### Neighbourhoods meeting few pieces -/

theorem bridges_nhds {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) :
    ∃ K, ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∈ bridge k → k < K := by
  set δ := min p.1 (2 - p.1) / 2 with hδ
  have hm : 0 < min p.1 (2 - p.1) := lt_min hp.1 (by linarith [hp.2])
  have hδ0 : 0 < δ := by positivity
  have hle1 : min p.1 (2 - p.1) ≤ p.1 := min_le_left _ _
  have hle2 : min p.1 (2 - p.1) ≤ 2 - p.1 := min_le_right _ _
  obtain ⟨K, hK⟩ := eventually_alpha_sk hδ0
  refine ⟨K, ?_⟩
  have hN : ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo δ (2 - δ) :=
    continuous_fst.continuousAt.preimage_mem_nhds
      (isOpen_Ioo.mem_nhds ⟨by linarith, by linarith⟩)
  filter_upwards [hN] with q hq
  refine ⟨⟨by linarith [hq.1], by linarith [hq.2]⟩, fun k hk ↦ ?_⟩
  by_contra hlt
  rw [fst_of_mem_bridge hk] at hq
  rcases hK k (not_lt.1 hlt) with h | h
  · linarith [hq.1]
  · linarith [hq.2]

theorem avoid_bridges {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) (hb : ∀ k, p ∉ bridge k) :
    ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∉ bridge k := by
  obtain ⟨K, hK⟩ := bridges_nhds hp
  have hc : IsClosed (⋃ k ∈ Iio K, bridge k) :=
    ((finite_Iio K).isCompact_biUnion fun k _ ↦ isCompact_bridge k).isClosed
  have hp' : p ∈ (⋃ k ∈ Iio K, bridge k)ᶜ := by
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    exact fun k _ ↦ hb k
  filter_upwards [hK, hc.isOpen_compl.mem_nhds hp'] with q hq hq'
  refine ⟨hq.1, fun k hk ↦ hq' ?_⟩
  exact mem_iUnion₂.2 ⟨k, hq.2 k hk, hk⟩

theorem not_mem_bridge_of_line {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) {p : E4} (hp : p ∈ line w0)
    (k : ℕ) : p ∉ bridge k := by
  intro h
  obtain ⟨-, h2 | h2⟩ := mem_bridge_line h hp <;> rcases hw0 with rfl | rfl
  · exact acc_ne_one _ h2.symm
  · exact acc_ne_neg_one _ h2.symm
  · exact acc_ne_one _ h2.symm
  · exact acc_ne_neg_one _ h2.symm

theorem psi_one : psi 1 = 1 := by norm_num [psi]

theorem fiveOd_nhds_line {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) {p : E4} (hp : p ∈ line w0) :
    ∀ᶠ q in 𝓝 p, q ∈ fiveOd → ArmP w0 q ∧ omega q = w0 := by
  by_cases hpf : p ∈ fiveOd
  · obtain ⟨s0, rfl⟩ := hp
    obtain ⟨rfl, -⟩ := pt_mem_fiveOd hpf
    beta_reduce
    rw [pt_zero]
    have e1 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.1 - 1| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    have e2 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.2.1 + 1| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    have e3 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.2.2.1 - w0| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    filter_upwards [e1, e2, e3] with q h1 h2 h3 hq
    rw [abs_lt] at h1 h2 h3
    have key : ∀ m : ℝ, (m = 1 ∨ m = -1 ∨ m = 2) → ArmP m q → ArmP w0 q ∧ omega q = w0 := by
      intro m hm hA
      obtain ⟨ha, hb, hc, hd⟩ := hA
      rw [gA_of_le (by linarith [h2.1]), mul_one] at hc
      have hmw : m = w0 := by
        rw [hc] at h3
        rcases hm with rfl | rfl | rfl <;> rcases hw0 with rfl | rfl <;>
          first | rfl | norm_num at h3
      subst hmw
      refine ⟨⟨ha, hb, by rw [gA_of_le (by linarith [h2.1]), mul_one, hc], hd⟩, ?_⟩
      simp only [omega, ha, hc, psi_one, div_one]
    rcases mem_fiveOd.1 hq with h | h | h | h | h
    · exact key 1 (Or.inl rfl) h
    · rcases h.2.2 with h | h
      · rw [h.1] at h1; norm_num at h1
      · rw [h.1] at h2; norm_num at h2
    · exact key (-1) (Or.inr (Or.inl rfl)) h
    · rcases h.2.2 with h | h
      · rw [h.1] at h1; norm_num at h1
      · rw [h.1] at h2; norm_num at h2
    · exact key 2 (Or.inr (Or.inr rfl)) h
  · filter_upwards [isCompact_fiveOd.isClosed.isOpen_compl.mem_nhds hpf] with q hq hq'
    exact (hq hq').elim

/-! ### The line lemma -/

/-- **Line lemma.** A path in the continuum through a point of the page `w0 = ±1` stays, near
that time, in the page together with the arm of the 5-od ending on it. -/
theorem eventually_line_pm {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) (γ : C(I, E4))
    (hγ : range γ ⊆ Xset) {t : I} (ht : γ t ∈ line w0) :
    ∀ᶠ t' in 𝓝 t, γ t' ∈ line w0 ∪ {q | ArmP w0 q} := by
  have hpI := fst_mem_Ioo_of_mem_line ht
  have hN := (avoid_bridges hpI (not_mem_bridge_of_line hw0 ht)).and (fiveOd_nhds_line hw0 ht)
  have hw0W : w0 ∈ W := by rcases hw0 with rfl | rfl; exacts [one_mem_W, neg_one_mem_W]
  set N := {q : E4 | (q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∉ bridge k) ∧
    (q ∈ fiveOd → ArmP w0 q ∧ omega q = w0)} with hNdef
  have claim : ∀ q ∈ N, q ∈ Xset →
      omega q ∈ W ∧ (omega q = w0 → q ∈ line w0 ∪ {q | ArmP w0 q}) := by
    rintro q ⟨⟨hq1, hqb⟩, hqf⟩ hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · rw [(of_mem_segI h).1] at hq1; exact (lt_irrefl _ hq1.1).elim
    · rw [(of_mem_segI' h).1] at hq1; exact (lt_irrefl _ hq1.2).elim
    · rw [omega_of_mem_line h]
      exact ⟨hw, fun e ↦ Or.inl (e ▸ h)⟩
    · exact (hqb k h).elim
    · obtain ⟨hA, ho⟩ := hqf h
      rw [ho]; exact ⟨hw0W, fun _ ↦ Or.inr hA⟩
  have hpre : γ ⁻¹' N ∈ 𝓝 t := γ.continuous.continuousAt.preimage_mem_nhds hN
  obtain ⟨J, hJ, hJc, hJN⟩ := exists_preconnected_nhds hpre
  have hcont : ContinuousOn (fun t' ↦ omega (γ t')) J :=
    continuousOn_omega.comp γ.continuous.continuousOn fun t' ht' ↦ (hJN ht').1.1
  have hsub : (fun t' ↦ omega (γ t')) '' J ⊆ W := by
    rintro _ ⟨t', ht', rfl⟩
    exact (claim _ (hJN ht') (hγ (mem_range_self t'))).1
  have hss := countable_W.isTotallyDisconnected _ hsub (hJc.image _ hcont)
  filter_upwards [hJ] with t' ht'
  have he : omega (γ t') = w0 := by
    have := hss (mem_image_of_mem _ ht') (mem_image_of_mem _ (mem_of_mem_nhds hJ))
    rw [this, omega_of_mem_line ht]
  exact (claim _ (hJN ht') (hγ (mem_range_self t'))).2 he

/-! ### The finite-stage lemma -/

theorem mem_stage_of_fst_eq_zero {q : E4} (h : q ∈ Xset) (h0 : q.1 = 0) (n : ℕ) :
    q ∈ stage n := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · exact segI_subset_stage n (Or.inl h)
  · rw [(of_mem_segI' h).1] at h0; norm_num at h0
  · have := fst_mem_Ioo_of_mem_line h; rw [h0] at this; exact (lt_irrefl _ this.1).elim
  · have := alpha_mem_Ioo (sk k); rw [← fst_of_mem_bridge h, h0] at this
    exact (lt_irrefl _ this.1).elim
  · exact fiveOd_subset_stage n h

theorem mem_stage_of_fst_eq_two {q : E4} (h : q ∈ Xset) (h2 : q.1 = 2) (n : ℕ) :
    q ∈ stage n := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1] at h2; norm_num at h2
  · exact segI_subset_stage n (Or.inr h)
  · have := fst_mem_Ioo_of_mem_line h; rw [h2] at this; exact (lt_irrefl _ this.2).elim
  · have := alpha_mem_Ioo (sk k); rw [← fst_of_mem_bridge h, h2] at this
    exact (lt_irrefl _ this.2).elim
  · exact fiveOd_subset_stage n h

theorem fst_mem_Ioo_of_far {p : E4} (hp : p ∈ Xset) (h1 : p ∉ line 1) (h2 : p ∉ line (-1))
    (h3 : p ∉ segI) (h4 : p ∉ segI') (hb : -1 ≤ p.2.1) : p.1 ∈ Ioo (0 : ℝ) 2 := by
  rcases mem_Xset.1 hp with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · exact (h3 h).elim
  · exact (h4 h).elim
  · exact fst_mem_Ioo_of_mem_line h
  · rw [fst_of_mem_bridge h]; exact alpha_mem_Ioo _
  · have hb' : p.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb
    rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl
    · exact (h1 (by rw [← pt_zero]; exact pt_mem_line 0 1)).elim
    · exact (h4 ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩).elim
    · exact (h2 (by rw [← pt_zero]; exact pt_mem_line 0 (-1))).elim
    · exact (h3 ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩).elim
    · norm_num

theorem abs_gap {x y ε : ℝ} (hε : ε = |x - 1| / 2) (hy1 : 1 < y) (hy2 : y < 1 + ε) :
    ¬|y - x| < ε := by
  intro h
  rw [abs_lt] at h
  rcases le_total 1 x with hx | hx
  · rw [abs_of_nonneg (by linarith)] at hε; linarith [h.1]
  · rw [abs_of_nonpos (by linarith)] at hε; linarith [h.2]

/-- Away from the pages `±1` and the limit segments, a neighbourhood of a point of the continuum
meets it only inside some stage. -/
theorem local_stage {p : E4} (hp : p ∈ Xset) (h1 : p ∉ line 1) (h2 : p ∉ line (-1))
    (h3 : p ∉ segI) (h4 : p ∉ segI') : ∃ n, ∀ᶠ q in 𝓝 p, q ∈ Xset → q ∈ stage n := by
  by_cases hb : p.2.1 < -1
  · refine ⟨0, ?_⟩
    have e : ∀ᶠ q in 𝓝 p, q.2.1 < -1 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const hb
    filter_upwards [e] with q hq hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
    · linarith [(of_mem_segI h).2.1.1]
    · linarith [(of_mem_segI' h).2.1.1]
    · linarith [neg_one_le_b_of_mem_line h]
    · rw [b_of_mem_bridge h] at hq; norm_num at hq
    · exact fiveOd_subset_stage 0 h
  have ha := fst_mem_Ioo_of_far hp h1 h2 h3 h4 (not_lt.1 hb)
  obtain ⟨K, hK⟩ := bridges_nhds ha
  by_cases hw : |omega p| = 1
  · have hnl : ¬(p.2.2.2 = 0 ∧ p.2.1 = sigma p.1) := by
      rintro ⟨hd, hs⟩
      have hl := mem_line_omega ha hs hd
      rcases abs_eq (zero_le_one) |>.1 hw with e | e
      · exact h1 (e ▸ hl)
      · exact h2 (e ▸ hl)
    have e : ∀ᶠ q in 𝓝 p, ¬(q.2.2.2 = 0 ∧ q.2.1 = sigma q.1) := by
      by_cases hd : p.2.2.2 = 0
      · have hs : p.2.1 - sigma p.1 ≠ 0 := sub_ne_zero.2 fun h ↦ hnl ⟨hd, h⟩
        have hc : ContinuousAt (fun q : E4 ↦ q.2.1 - sigma q.1) p :=
          continuousAt_snd.fst.sub ((continuousAt_sigma ha).comp continuousAt_fst)
        filter_upwards [hc.eventually_ne hs] with q hq
        exact fun h ↦ hq (sub_eq_zero.2 h.2)
      · have hc : ContinuousAt (fun q : E4 ↦ q.2.2.2) p := by fun_prop
        filter_upwards [hc.eventually_ne hd] with q hq
        exact fun h ↦ hq h.1
    refine ⟨K, ?_⟩
    filter_upwards [hK, e] with q hq he hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
    · exact segI_subset_stage K (Or.inl h)
    · exact segI_subset_stage K (Or.inr h)
    · exact (he ⟨d_eq_zero_of_mem_line h, b_eq_sigma_of_mem_line h⟩).elim
    · exact bridge_subset_stage (hq.2 k h) h
    · exact fiveOd_subset_stage K h
  · set ε := |(|omega p|) - 1| / 2 with hε
    have hε0 : 0 < ε := by
      have : |omega p| - 1 ≠ 0 := sub_ne_zero.2 hw
      positivity
    obtain ⟨K', hK'⟩ := eventually_abs_acc_lt hε0
    have e : ∀ᶠ q in 𝓝 p, |(|omega q|) - (|omega p|)| < ε := by
      have hc : ContinuousAt (fun q ↦ |(|omega q|) - (|omega p|)|) p :=
        ((continuousAt_omega ha).abs.sub continuousAt_const).abs
      exact hc.eventually_lt continuousAt_const (by simp only [sub_self, abs_zero, hε0])
    refine ⟨K + K', ?_⟩
    filter_upwards [hK, e] with q hq he hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, hw', h⟩ | ⟨k, h⟩ | h
    · exact segI_subset_stage _ (Or.inl h)
    · exact segI_subset_stage _ (Or.inr h)
    · rw [omega_of_mem_line h] at he
      rcases hw' with rfl | rfl | ⟨k, rfl⟩
      · exact line_one_subset_stage _ (Or.inl h)
      · exact line_one_subset_stage _ (Or.inr h)
      · by_cases hk : k < K'
        · exact line_acc_subset_stage (by omega) h
        · exact (abs_gap hε (one_lt_abs_acc k) (hK' k (not_lt.1 hk)) he).elim
    · exact bridge_subset_stage (by have := hq.2 k h; omega) h
    · exact fiveOd_subset_stage _ h

end Uac

open Uac

/-- **Sine lemma at `a = 0`.** A path in the continuum through a point with `a = 0` and `b > -3`
stays in the hyperplane `a = 0` near that time. -/
theorem eventually_fst_eq_zero (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I}
    (h0 : (γ t).1 = 0) (hb : -3 < (γ t).2.1) : ∀ᶠ t' in 𝓝 t, (γ t').1 = 0 :=
  eventually_eq_zero_of_sine continuous_fst (fun _ h ↦ (fst_mem_Icc_of_mem_Xset h).1)
    (fun _ h h0 h1 ↦ sine_left h h0 h1) γ hγ h0 hb

/-- **Sine lemma at `a = 2`.** A path in the continuum through a point with `a = 2` and `b > -3`
stays in the hyperplane `a = 2` near that time. -/
theorem eventually_fst_eq_two (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I}
    (h2 : (γ t).1 = 2) (hb : -3 < (γ t).2.1) : ∀ᶠ t' in 𝓝 t, (γ t').1 = 2 := by
  have := eventually_eq_zero_of_sine (u := fun q ↦ 2 - q.1) (by fun_prop)
    (fun _ h ↦ by linarith [(fst_mem_Icc_of_mem_Xset h).2])
    (fun _ h h0 h1 ↦ sine_right h h0 h1) γ hγ (by simp only [h2, sub_self]) hb
  filter_upwards [this] with t' ht'
  linarith

/-- **Finite-stage lemma.** The range of a path in the continuum lies in a finite stage. -/
theorem exists_stage (γ : C(I, E4)) (hγ : range γ ⊆ Xset) : ∃ n, range γ ⊆ stage n := by
  have hloc : ∀ t, ∃ n, ∀ᶠ t' in 𝓝 t, γ t' ∈ stage n := by
    intro t
    have hX : ∀ t', γ t' ∈ Xset := fun t' ↦ hγ (mem_range_self t')
    by_cases hI : γ t ∈ segI
    · obtain ⟨h0, hb, -⟩ := of_mem_segI hI
      refine ⟨0, ?_⟩
      filter_upwards [eventually_fst_eq_zero γ hγ h0 (by linarith [hb.1])] with t' ht'
      exact mem_stage_of_fst_eq_zero (hX t') ht' 0
    by_cases hI' : γ t ∈ segI'
    · obtain ⟨h2, hb, -⟩ := of_mem_segI' hI'
      refine ⟨0, ?_⟩
      filter_upwards [eventually_fst_eq_two γ hγ h2 (by linarith [hb.1])] with t' ht'
      exact mem_stage_of_fst_eq_two (hX t') ht' 0
    by_cases hl : γ t ∈ line 1
    · refine ⟨0, ?_⟩
      filter_upwards [eventually_line_pm (Or.inl rfl) γ hγ hl] with t' ht'
      rcases ht' with h | h
      · exact line_one_subset_stage 0 (Or.inl h)
      · exact fiveOd_subset_stage 0 (Or.inl (Or.inl (Or.inl (Or.inl (armA_eq ▸ h)))))
    by_cases hl' : γ t ∈ line (-1)
    · refine ⟨0, ?_⟩
      filter_upwards [eventually_line_pm (Or.inr rfl) γ hγ hl'] with t' ht'
      rcases ht' with h | h
      · exact line_one_subset_stage 0 (Or.inr h)
      · exact fiveOd_subset_stage 0 (Or.inl (Or.inl (Or.inr (armC_eq ▸ h))))
    obtain ⟨n, hn⟩ := local_stage (hX t) hl hl' hI hI'
    exact ⟨n, (γ.continuous.tendsto t).eventually hn |>.mono fun t' h ↦ h (hX t')⟩
  choose n hn using hloc
  obtain ⟨s, -, hs⟩ := isCompact_univ.elim_nhds_subcover (fun t ↦ {t' | γ t' ∈ stage (n t)})
    fun t _ ↦ hn t
  refine ⟨s.sup n, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨t, ht, hx⟩ := mem_iUnion₂.1 (hs (mem_univ x))
  exact stage_mono (Finset.le_sup ht) hx

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_002

-- Source: SobolewskiContinuum/FpfArms.lean
section _Consolidated_003

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the 5-od

Third part of the construction of a continuous self-map without fixed points of the concrete
model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely arcwise
connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86). As in the
paper, the centre `O` of the 5-od goes to the end `Q`; each arm is mapped onto the arc from `Q`
through `O` to the image of its end (`A ↦ C`, `C ↦ A`, `B ↦ D`, `D ↦ B`), and the arm ending at
`Q` is mapped along the page `2`, across the bridge `0` and back along the page `-2` to the image
`pt 0 (-2)` of `Q`. The polygonal arms and the formulas are the agents' own.

Each arm is parametrised by `t ∈ [0, 1]` (`t = 0` at `O`); the parameter is recovered from the
point by an affine function, so the self-map on each arm is a globally continuous function. We
paste the five pieces into `GP`, continuous on the 5-od, with images in the continuum, no fixed
point, and agreeing with the page map `G1` at the five ends.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Parametrisations of the arms -/

/-- The arms `A` (`c = 1`), `C` (`c = -1`) and `Q` (`c = 2`), parametrised from `O`. -/
noncomputable def armV (c t : ℝ) : E4 := (1, -3 + 2 * t, c * min 1 (2 * t), 0)

/-- The arm `D`, parametrised from `O`. -/
noncomputable def armDp (t : ℝ) : E4 := (max 0 (1 - 2 * t), -3 + max 0 (4 * t - 2), 0, 0)

/-- The arm `B`, parametrised from `O`. -/
noncomputable def armBp (t : ℝ) : E4 := (min 2 (1 + 2 * t), -3 + max 0 (4 * t - 2), 0, 0)

private theorem continuous_armV (c : ℝ) : Continuous (armV c) := by unfold armV; fun_prop

private theorem continuous_armDp : Continuous armDp := by unfold armDp; fun_prop

private theorem continuous_armBp : Continuous armBp := by unfold armBp; fun_prop

private theorem armV_zero (c : ℝ) : armV c 0 = ptO := by simp only [armV, mul_zero, add_zero,
    zero_le_one, inf_of_le_right, ptO]

private theorem armDp_zero : armDp 0 = ptO := by norm_num [armDp, ptO]

private theorem armBp_zero : armBp 0 = ptO := by norm_num [armBp, ptO]

private theorem armV_one (c : ℝ) : armV c 1 = pt 0 c := by
  simp [armV, pt, alpha_zero, psi]; norm_num

private theorem armDp_one : armDp 1 = ((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) := by norm_num [armDp]

private theorem armBp_one : armBp 1 = ((2 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) := by norm_num [armBp]

private theorem seg_pt (x y : E4) (θ : ℝ) :
    (1 - θ) • x + θ • y = ((1 - θ) * x.1 + θ * y.1, (1 - θ) * x.2.1 + θ * y.2.1,
      (1 - θ) * x.2.2.1 + θ * y.2.2.1, (1 - θ) * x.2.2.2 + θ * y.2.2.2) := rfl

private theorem armV_image (c : ℝ) :
    segment ℝ ((1 : ℝ), (-1 : ℝ), c, (0 : ℝ)) (1, -2, c, 0) ∪ segment ℝ (1, -2, c, 0) ptO =
      armV c '' Icc 0 1 := by
  rw [segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_left (by linarith)]; ring
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_right (by linarith)]; ring
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_left (by linarith)]; ring
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armV, Prod.mk.injEq]
      refine ⟨by ring, by ring, ?_, by ring⟩
      rw [min_eq_right (by linarith)]; ring

private theorem armA_eq : armA = armV 1 '' Icc 0 1 := armV_image 1

private theorem armC_eq : armC = armV (-1) '' Icc 0 1 := armV_image (-1)

private theorem armQ_eq : armQ = armV 2 '' Icc 0 1 := armV_image 2

private theorem armD_eq : armD = armDp '' Icc 0 1 := by
  rw [armD, segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armDp, Prod.mk.injEq]
      rw [max_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩

private theorem armB_eq : armB = armBp '' Icc 0 1 := by
  rw [armB, segment_eq_image, segment_eq_image]
  ext y
  simp only [mem_union, mem_image, mem_Icc, seg_pt, ptO]
  constructor
  · rintro (⟨θ, ⟨h0, h1⟩, rfl⟩ | ⟨θ, ⟨h0, h1⟩, rfl⟩)
    · refine ⟨1 - θ / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine ⟨(1 - θ) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl⟩
    rcases le_total (1 / 2) t with ht | ht
    · refine Or.inl ⟨2 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_left (by linarith), max_eq_right (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩
    · refine Or.inr ⟨1 - 2 * t, ⟨by linarith, by linarith⟩, ?_⟩
      simp only [armBp, Prod.mk.injEq]
      rw [min_eq_right (by linarith), max_eq_left (by linarith)]
      refine ⟨by ring, by ring, by ring, by ring⟩

/-! ### Intersections of the arms -/

private theorem min_one_two_mul_eq_zero {t : ℝ} (ht : 0 ≤ t) (h : min 1 (2 * t) = 0) : t = 0 := by
  rcases le_total 1 (2 * t) with h' | h'
  · rw [min_eq_left h'] at h; norm_num at h
  · rw [min_eq_right h'] at h; linarith

private theorem armV_armV {c c' t t' : ℝ} (hc : c ≠ c') (ht : t ∈ Icc (0 : ℝ) 1)
    (h : armV c t = armV c' t') : t = 0 ∧ t' = 0 := by
  simp only [armV, Prod.mk.injEq] at h
  obtain ⟨-, hb, hcc, -⟩ := h
  have htt : t' = t := by linarith
  subst htt
  have hm : min 1 (2 * t') = 0 := by
    by_contra hne
    exact hc (mul_right_cancel₀ hne hcc)
  have := min_one_two_mul_eq_zero ht.1 hm
  exact ⟨this, this⟩

private theorem armV_armDp {c t t' : ℝ} (h : armV c t = armDp t') : t = 0 ∧ t' = 0 := by
  simp only [armV, armDp, Prod.mk.injEq] at h
  obtain ⟨ha, hb, -, -⟩ := h
  have ht' : t' = 0 := by
    rcases le_total 0 (1 - 2 * t') with h' | h'
    · rw [max_eq_right h'] at ha; linarith
    · rw [max_eq_left h'] at ha; norm_num at ha
  subst ht'
  norm_num at hb
  exact ⟨hb, rfl⟩

private theorem armV_armBp {c t t' : ℝ} (ht' : 0 ≤ t') (h : armV c t = armBp t') :
    t = 0 ∧ t' = 0 := by
  simp only [armV, armBp, Prod.mk.injEq] at h
  obtain ⟨ha, hb, -, -⟩ := h
  have ht'' : t' = 0 := by
    rcases le_total 2 (1 + 2 * t') with h' | h'
    · rw [min_eq_left h'] at ha; norm_num at ha
    · rw [min_eq_right h'] at ha; linarith
  subst ht''
  norm_num at hb
  exact ⟨hb, rfl⟩

private theorem armDp_armBp {t t' : ℝ} (ht : 0 ≤ t) (ht' : 0 ≤ t') (h : armDp t = armBp t') :
    t = 0 ∧ t' = 0 := by
  simp only [armDp, armBp, Prod.mk.injEq] at h
  obtain ⟨ha, -, -, -⟩ := h
  have h1 : max 0 (1 - 2 * t) ≤ 1 := max_le (by norm_num) (by linarith)
  have h2 : 1 ≤ min 2 (1 + 2 * t') := le_min (by norm_num) (by linarith)
  constructor
  · rcases le_total 0 (1 - 2 * t) with h' | h'
    · rw [max_eq_right h'] at ha h1; linarith [min_le_right 2 (1 + 2 * t')]
    · rw [max_eq_left h'] at ha; linarith
  · rcases le_total 2 (1 + 2 * t') with h' | h'
    · rw [min_eq_left h'] at ha; linarith
    · rw [min_eq_right h'] at ha; linarith

/-! ### The self-map on the arms -/

/-- The path from `Q` through `O` followed by a path `p` starting at `O`. -/
noncomputable def viaO (p : ℝ → E4) (t : ℝ) : E4 :=
  if t ≤ 1 / 2 then armV 2 (1 - 2 * t) else p (2 * t - 1)

private theorem continuous_viaO {p : ℝ → E4} (hp : Continuous p) (h0 : p 0 = ptO) :
    Continuous (viaO p) := by
  refine Continuous.if_le ((continuous_armV 2).comp (by fun_prop)) (hp.comp (by fun_prop))
    continuous_id continuous_const fun t ht ↦ ?_
  rw [ht]; norm_num [armV_one, h0, armV_zero]

/-- The image of the arm `Q`: along the page `2`, across the bridge `0`, back along the page
`-2`. -/
noncomputable def pathQ (t : ℝ) : E4 :=
  if t ≤ 1 / 3 then pt (3 * t) 2 else
    if t ≤ 2 / 3 then bridgePt 0 (π * (3 * t - 1)) else pt (3 - 3 * t) (-2)

private theorem acc_zero : acc 0 = 2 := by norm_num [acc]

private theorem acc_one : acc 1 = -2 := by norm_num [acc]

private theorem sk_zero : sk 0 = 1 := by norm_num [sk]

private theorem continuous_bridgePt (k : ℕ) : Continuous (bridgePt k) := by
  unfold bridgePt; fun_prop

private theorem continuous_pathQ : Continuous pathQ := by
  have hpt : ∀ f : ℝ → ℝ, Continuous f → ∀ w : ℝ, Continuous fun t ↦ pt (f t) w :=
    fun f hf w ↦ continuous_pt.comp (hf.prodMk continuous_const)
  refine Continuous.if_le (hpt _ (by fun_prop) 2) ?_ continuous_id continuous_const ?_
  · refine Continuous.if_le ((continuous_bridgePt 0).comp (by fun_prop))
      (hpt _ (by fun_prop) (-2)) continuous_id continuous_const fun t ht ↦ ?_
    rw [ht, show π * (3 * (2 / 3) - 1) = π by ring, bridgePt_pi, wMinus, sk_zero]
    norm_num [acc_one]
  · intro t ht
    rw [ht, ite_eq_left (by norm_num), show π * (3 * (1 / 3) - 1) = 0 by ring, bridgePt_zero, wPlus,
      sk_zero]
    norm_num [acc_zero]

/-- The parameter of a point of the arms `A`, `C`, `Q`. -/
noncomputable def tauV (y : E4) : ℝ := (y.2.1 + 3) / 2

/-- The parameter of a point of the arm `D`. -/
noncomputable def tauD (y : E4) : ℝ := (1 - y.1 + (y.2.1 + 3) / 2) / 2

/-- The parameter of a point of the arm `B`. -/
noncomputable def tauB (y : E4) : ℝ := (y.1 - 1 + (y.2.1 + 3) / 2) / 2

private theorem tauV_armV (c t : ℝ) : tauV (armV c t) = t := by simp only [tauV, armV,
    neg_add_cancel_comm, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_div_cancel_left₀]

private theorem tauD_armDp (t : ℝ) : tauD (armDp t) = t := by
  simp only [tauD, armDp]
  rcases le_total t (1 / 2) with h | h
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]; ring
  · rw [max_eq_left (by linarith), max_eq_right (by linarith)]; ring

private theorem tauB_armBp (t : ℝ) : tauB (armBp t) = t := by
  simp only [tauB, armBp]
  rcases le_total t (1 / 2) with h | h
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)]; ring
  · rw [min_eq_left (by linarith), max_eq_right (by linarith)]; ring

/-- The self-map on the arm `A`. -/
noncomputable def GarmA (y : E4) : E4 := viaO (armV (-1)) (tauV y)

/-- The self-map on the arm `C`. -/
noncomputable def GarmC (y : E4) : E4 := viaO (armV 1) (tauV y)

/-- The self-map on the arm `Q`. -/
noncomputable def GarmQ (y : E4) : E4 := pathQ (tauV y)

/-- The self-map on the arm `D`. -/
noncomputable def GarmD (y : E4) : E4 := viaO armBp (tauD y)

/-- The self-map on the arm `B`. -/
noncomputable def GarmB (y : E4) : E4 := viaO armDp (tauB y)

private theorem continuous_tauV : Continuous tauV := by unfold tauV; fun_prop

private theorem continuous_tauD : Continuous tauD := by unfold tauD; fun_prop

private theorem continuous_tauB : Continuous tauB := by unfold tauB; fun_prop

private theorem viaO_zero (p : ℝ → E4) : viaO p 0 = pt 0 2 := by
  simp only [viaO, one_div, inv_nonneg, Nat.ofNat_nonneg, ↓reduceIte, mul_zero, sub_zero, armV_one]

private theorem pathQ_zero : pathQ 0 = pt 0 2 := by simp only [pathQ, one_div, inv_nonneg,
    Nat.ofNat_nonneg, ↓reduceIte, mul_zero]

private theorem GarmA_O : GarmA ptO = pt 0 2 := by
  rw [GarmA, show tauV ptO = 0 by norm_num [tauV, ptO], viaO_zero]

private theorem GarmC_O : GarmC ptO = pt 0 2 := by
  rw [GarmC, show tauV ptO = 0 by norm_num [tauV, ptO], viaO_zero]

private theorem GarmQ_O : GarmQ ptO = pt 0 2 := by
  rw [GarmQ, show tauV ptO = 0 by norm_num [tauV, ptO], pathQ_zero]

private theorem GarmD_O : GarmD ptO = pt 0 2 := by
  rw [GarmD, show tauD ptO = 0 by norm_num [tauD, ptO], viaO_zero]

private theorem GarmB_O : GarmB ptO = pt 0 2 := by
  rw [GarmB, show tauB ptO = 0 by norm_num [tauB, ptO], viaO_zero]

/-- The self-map on the 5-od, pasted from the arms. -/
noncomputable def GP (y : E4) : E4 := by
  classical
  exact if y ∈ armA then GarmA y else if y ∈ armC then GarmC y else
    if y ∈ armQ then GarmQ y else if y ∈ armD then GarmD y else GarmB y

/-! ### Pairwise intersections of the arms are the centre -/

private theorem armV_inter {c c' : ℝ} (hc : c ≠ c') {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armV c' '' Icc 0 1) : y = ptO := by
  obtain ⟨t, ht, rfl⟩ := h1
  obtain ⟨t', -, h⟩ := h2
  rw [(armV_armV hc ht h.symm).1, armV_zero]

private theorem armV_armD_inter {c : ℝ} {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armDp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, -, rfl⟩ := h1
  obtain ⟨t', -, h⟩ := h2
  rw [(armV_armDp h.symm).1, armV_zero]

private theorem armV_armB_inter {c : ℝ} {y : E4} (h1 : y ∈ armV c '' Icc 0 1)
    (h2 : y ∈ armBp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, -, rfl⟩ := h1
  obtain ⟨t', ht', h⟩ := h2
  rw [(armV_armBp ht'.1 h.symm).1, armV_zero]

private theorem armD_armB_inter {y : E4} (h1 : y ∈ armDp '' Icc 0 1)
    (h2 : y ∈ armBp '' Icc 0 1) : y = ptO := by
  obtain ⟨t, ht, rfl⟩ := h1
  obtain ⟨t', ht', h⟩ := h2
  rw [(armDp_armBp ht.1 ht'.1 h.symm).1, armDp_zero]

private theorem GP_armA {y : E4} (h : y ∈ armA) : GP y = GarmA y := by simp only [GP, h, ↓reduceIte]

private theorem GP_armC {y : E4} (h : y ∈ armC) : GP y = GarmC y := by
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by
      rw [armA_eq] at hA; rw [armC_eq] at h; exact armV_inter (by norm_num) hA h
    subst hO
    simp only [GP, hA, ↓reduceIte, GarmA_O, GarmC_O]
  · simp only [GP, hA, ↓reduceIte, h]

private theorem GP_armQ {y : E4} (h : y ∈ armQ) : GP y = GarmQ y := by
  have h' := h
  rw [armQ_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_inter (by norm_num) hA h'
    subst hO
    simp only [GP, hA, ↓reduceIte, GarmA_O, GarmQ_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_inter (by norm_num) hC h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, GarmC_O, GarmQ_O]
  simp only [GP, hA, ↓reduceIte, hC, h]

private theorem GP_armD {y : E4} (h : y ∈ armD) : GP y = GarmD y := by
  have h' := h
  rw [armD_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_armD_inter hA h'
    subst hO
    simp only [GP, hA, ↓reduceIte, GarmA_O, GarmD_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_armD_inter hC h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, GarmC_O, GarmD_O]
  by_cases hQ : y ∈ armQ
  · have hO : y = ptO := by rw [armQ_eq] at hQ; exact armV_armD_inter hQ h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, hQ, GarmQ_O, GarmD_O]
  simp only [GP, hA, ↓reduceIte, hC, hQ, h]

private theorem GP_armB {y : E4} (h : y ∈ armB) : GP y = GarmB y := by
  have h' := h
  rw [armB_eq] at h'
  by_cases hA : y ∈ armA
  · have hO : y = ptO := by rw [armA_eq] at hA; exact armV_armB_inter hA h'
    subst hO
    simp only [GP, hA, ↓reduceIte, GarmA_O, GarmB_O]
  by_cases hC : y ∈ armC
  · have hO : y = ptO := by rw [armC_eq] at hC; exact armV_armB_inter hC h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, GarmC_O, GarmB_O]
  by_cases hQ : y ∈ armQ
  · have hO : y = ptO := by rw [armQ_eq] at hQ; exact armV_armB_inter hQ h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, hQ, GarmQ_O, GarmB_O]
  by_cases hD : y ∈ armD
  · have hO : y = ptO := by rw [armD_eq] at hD; exact armD_armB_inter hD h'
    subst hO
    simp only [GP, hA, ↓reduceIte, hC, hQ, hD, GarmD_O, GarmB_O]
  simp only [GP, hA, ↓reduceIte, hC, hQ, hD]

/-! ### Continuity on the 5-od -/

private theorem isClosed_armA : IsClosed armA := by
  rw [armA_eq]; exact (isCompact_Icc.image (continuous_armV 1)).isClosed

private theorem isClosed_armC : IsClosed armC := by
  rw [armC_eq]; exact (isCompact_Icc.image (continuous_armV (-1))).isClosed

private theorem isClosed_armQ : IsClosed armQ := by
  rw [armQ_eq]; exact (isCompact_Icc.image (continuous_armV 2)).isClosed

private theorem isClosed_armD : IsClosed armD := by
  rw [armD_eq]; exact (isCompact_Icc.image continuous_armDp).isClosed

private theorem isClosed_armB : IsClosed armB := by
  rw [armB_eq]; exact (isCompact_Icc.image continuous_armBp).isClosed

/-- The 5-od is closed in `ℝ⁴`. -/
theorem isClosed_fiveOd : IsClosed fiveOd :=
  (((isClosed_armA.union isClosed_armB).union isClosed_armC).union isClosed_armD).union
    isClosed_armQ

/-- The self-map is continuous on the 5-od. -/
theorem continuousOn_GP : ContinuousOn GP fiveOd := by
  have hA : ContinuousOn GP armA :=
    ((continuous_viaO (continuous_armV _) (armV_zero _)).comp continuous_tauV).continuousOn.congr
      fun _ h ↦ GP_armA h
  have hC : ContinuousOn GP armC :=
    ((continuous_viaO (continuous_armV _) (armV_zero _)).comp continuous_tauV).continuousOn.congr
      fun _ h ↦ GP_armC h
  have hQ : ContinuousOn GP armQ :=
    (continuous_pathQ.comp continuous_tauV).continuousOn.congr fun _ h ↦ GP_armQ h
  have hD : ContinuousOn GP armD :=
    ((continuous_viaO continuous_armBp armBp_zero).comp continuous_tauD).continuousOn.congr
      fun _ h ↦ GP_armD h
  have hB : ContinuousOn GP armB :=
    ((continuous_viaO continuous_armDp armDp_zero).comp continuous_tauB).continuousOn.congr
      fun _ h ↦ GP_armB h
  exact ((((hA.union_of_isClosed hB isClosed_armA isClosed_armB).union_of_isClosed hC
    (isClosed_armA.union isClosed_armB) isClosed_armC).union_of_isClosed hD
    ((isClosed_armA.union isClosed_armB).union isClosed_armC) isClosed_armD).union_of_isClosed hQ
    (((isClosed_armA.union isClosed_armB).union isClosed_armC).union isClosed_armD) isClosed_armQ)

/-! ### Images and fixed points -/

private theorem armA_sub {y : E4} (h : y ∈ armA) : y ∈ fiveOd := Or.inl (Or.inl (Or.inl (Or.inl h)))

private theorem armB_sub {y : E4} (h : y ∈ armB) : y ∈ fiveOd := Or.inl (Or.inl (Or.inl (Or.inr h)))

private theorem armC_sub {y : E4} (h : y ∈ armC) : y ∈ fiveOd := Or.inl (Or.inl (Or.inr h))

private theorem armD_sub {y : E4} (h : y ∈ armD) : y ∈ fiveOd := Or.inl (Or.inr h)

private theorem armQ_sub {y : E4} (h : y ∈ armQ) : y ∈ fiveOd := Or.inr h

private theorem viaO_mem {p : ℝ → E4} (hp : ∀ t ∈ Icc (0 : ℝ) 1, p t ∈ fiveOd) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : viaO p t ∈ fiveOd := by
  unfold viaO
  split_ifs with h
  · exact armQ_sub (armQ_eq ▸ ⟨1 - 2 * t, ⟨by linarith [ht.1], by linarith [ht.1]⟩, rfl⟩)
  · exact hp _ ⟨by linarith, by linarith [ht.2]⟩

private theorem mem_W_two : (2 : ℝ) ∈ W := Or.inr (Or.inr ⟨0, acc_zero⟩)

private theorem mem_W_neg_two : (-2 : ℝ) ∈ W := Or.inr (Or.inr ⟨1, acc_one⟩)

private theorem pt_snd (s w : ℝ) : -1 ≤ (pt s w).2.1 := by
  simp only [pt]; linarith [Real.cos_le_one (π * s)]

private theorem pathQ_mem_ne {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    pathQ t ∈ Xset ∧ pathQ t ≠ armV 2 t := by
  unfold pathQ
  split_ifs with h1 h2
  · refine ⟨mem_Xset_of_line mem_W_two ⟨_, rfl⟩, fun h ↦ ?_⟩
    have := congrArg (fun y : E4 ↦ y.2.1) h
    have hb := pt_snd (3 * t) 2
    simp only [armV] at this hb
    linarith
  · refine ⟨mem_Xset_of_bridge ⟨_, ⟨?_, ?_⟩, rfl⟩, fun h ↦ ?_⟩
    · have := Real.pi_pos; nlinarith
    · have := Real.pi_pos; nlinarith
    · have := congrArg (fun y : E4 ↦ y.2.1) h
      simp only [armV, bridgePt, sk_zero, mul_one, Real.cos_pi] at this
      linarith [ht.2]
  · refine ⟨mem_Xset_of_line mem_W_neg_two ⟨_, rfl⟩, fun h ↦ ?_⟩
    have hb := congrArg (fun y : E4 ↦ y.2.1) h
    have hb' := pt_snd (3 - 3 * t) (-2)
    simp only [armV] at hb hb'
    have ht1 : t = 1 := by linarith [ht.2]
    subst ht1
    have := congrArg (fun y : E4 ↦ y.2.2.1) h
    norm_num [armV, pt, alpha_zero, psi] at this

/-- The self-map maps the 5-od into the continuum, without fixed points. -/
theorem GP_mem_ne {y : E4} (hy : y ∈ fiveOd) : GP y ∈ Xset ∧ GP y ≠ y := by
  have hV : ∀ c, ∀ t ∈ Icc (0 : ℝ) 1, armV c t ∈ armV c '' Icc 0 1 := fun c t ht ↦ ⟨t, ht, rfl⟩
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [GP_armA hA]
    have hA' := hA
    rw [armA_eq] at hA'
    obtain ⟨t, ht, rfl⟩ := hA'
    rw [GarmA, tauV_armV]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armC_sub (armC_eq ▸ hV _ s hs)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.1]⟩ h
      linarith [this.1, this.2]
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.2]⟩ h
      linarith [this.1, this.2]
  · rw [GP_armB hB]
    have hB' := hB
    rw [armB_eq] at hB'
    obtain ⟨t, ht, rfl⟩ := hB'
    rw [GarmB, tauB_armBp]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armD_sub (armD_eq ▸ ⟨s, hs, rfl⟩)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armBp ht.1 h
      linarith [this.1, this.2]
    · have := armDp_armBp (by linarith) ht.1 h
      linarith [this.1, this.2]
  · rw [GP_armC hC]
    have hC' := hC
    rw [armC_eq] at hC'
    obtain ⟨t, ht, rfl⟩ := hC'
    rw [GarmC, tauV_armV]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armA_sub (armA_eq ▸ hV _ s hs)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.1]⟩ h
      linarith [this.1, this.2]
    · have := armV_armV (by norm_num) ⟨by linarith, by linarith [ht.2]⟩ h
      linarith [this.1, this.2]
  · rw [GP_armD hD]
    have hD' := hD
    rw [armD_eq] at hD'
    obtain ⟨t, ht, rfl⟩ := hD'
    rw [GarmD, tauD_armDp]
    refine ⟨mem_Xset_of_fiveOd (viaO_mem (fun s hs ↦ armB_sub (armB_eq ▸ ⟨s, hs, rfl⟩)) ht),
      fun h ↦ ?_⟩
    unfold viaO at h
    split_ifs at h with h1
    · have := armV_armDp h
      linarith [this.1, this.2]
    · have := armDp_armBp ht.1 (by linarith) h.symm
      linarith [this.1, this.2]
  · rw [GP_armQ hQ]
    have hQ' := hQ
    rw [armQ_eq] at hQ'
    obtain ⟨t, ht, rfl⟩ := hQ'
    rw [GarmQ, tauV_armV]
    exact pathQ_mem_ne ht

/-! ### The ends of the arms -/

private theorem pieceF_snd {y : E4} (hy : y ∈ pieceF) : -1 ≤ y.2.1 := by
  obtain ⟨⟨⟨a, b⟩, w⟩, ⟨⟨-, hb, -⟩, -⟩, rfl⟩ := hy
  exact hb.1

/-- The points of the 5-od have height at most `-1`. -/
theorem fiveOd_snd {y : E4} (hy : y ∈ fiveOd) : y.2.1 ≤ -1 := by
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [armA_eq] at hA; obtain ⟨t, ht, rfl⟩ := hA; simp only [armV]; linarith [ht.2]
  · rw [armB_eq] at hB; obtain ⟨t, ht, rfl⟩ := hB; simp only [armBp]
    have : max 0 (4 * t - 2) ≤ 2 := max_le (by norm_num) (by linarith [ht.2])
    linarith
  · rw [armC_eq] at hC; obtain ⟨t, ht, rfl⟩ := hC; simp only [armV]; linarith [ht.2]
  · rw [armD_eq] at hD; obtain ⟨t, ht, rfl⟩ := hD; simp only [armDp]
    have : max 0 (4 * t - 2) ≤ 2 := max_le (by norm_num) (by linarith [ht.2])
    linarith
  · rw [armQ_eq] at hQ; obtain ⟨t, ht, rfl⟩ := hQ; simp only [armV]; linarith [ht.2]

private theorem eq_one_of_max {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (h : -1 ≤ -3 + max 0 (4 * t - 2)) :
    t = 1 := by
  rcases le_total 0 (4 * t - 2) with h' | h'
  · rw [max_eq_right h'] at h; linarith [ht.2]
  · rw [max_eq_left h'] at h; linarith

/-- At the ends of the arms, the map of the 5-od agrees with the page map. -/
theorem GP_eq_G1 {y : E4} (hy : y ∈ fiveOd) (hF : y ∈ pieceF) : GP y = G1 y := by
  have hb := pieceF_snd hF
  rcases hy with (((hA | hB) | hC) | hD) | hQ
  · rw [GP_armA hA]
    rw [armA_eq] at hA; obtain ⟨t, ht, rfl⟩ := hA
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmA, tauV_armV, armV_one, G1_pt, sh_one]
    norm_num [viaO, armV_one, fS]
  · rw [GP_armB hB]
    rw [armB_eq] at hB; obtain ⟨t, ht, rfl⟩ := hB
    simp only [armBp] at hb
    obtain rfl := eq_one_of_max ht hb
    rw [GarmB, tauB_armBp, armBp_one, G1_right]
    norm_num [viaO, armDp_one]
  · rw [GP_armC hC]
    rw [armC_eq] at hC; obtain ⟨t, ht, rfl⟩ := hC
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmC, tauV_armV, armV_one, G1_pt, sh_neg_one]
    norm_num [viaO, armV_one, fS]
  · rw [GP_armD hD]
    rw [armD_eq] at hD; obtain ⟨t, ht, rfl⟩ := hD
    simp only [armDp] at hb
    obtain rfl := eq_one_of_max ht hb
    rw [GarmD, tauD_armDp, armDp_one, G1_left]
    norm_num [viaO, armBp_one]
  · rw [GP_armQ hQ]
    rw [armQ_eq] at hQ; obtain ⟨t, ht, rfl⟩ := hQ
    simp only [armV] at hb
    obtain rfl : t = 1 := by linarith [ht.2]
    rw [GarmQ, tauV_armV, armV_one, G1_pt, sh_two]
    norm_num [pathQ, fS]

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

end
end _Consolidated_003

-- Source: SobolewskiContinuum/Chain2.lean
section _Consolidated_004

/-!
# Sobolewski's chainable booklet `Z`: the `ε`-maps

Continuing `Chain1`, we show that the chain map `chainH m` is constant on the fibres of the
booklet map `Gz` and that two parameters with the same value have images in `ℝ⁴` at distance at
most `3/m`. Descending through the quotient map `Gz : Kset → Z` and rescaling gives, for every
`ε > 0`, a continuous surjection `Z → [0, 1]` whose fibres have diameter less than `ε`
(`exists_epsMap_ZSpace`). This explicit argument is the agents' own; M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full) states that `Z` is chainable without proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-! ### Positions of glued pages -/

/-- `-(1 + 1/n) = -1 - 1/n`. -/
theorem neg_wP (n : ℕ) : -wP n = wN n := by unfold wP wN; ring

/-- `-(-1 - 1/n) = 1 + 1/n`. -/
theorem neg_wN (n : ℕ) : -wN n = wP n := by unfold wP wN; ring

/-- Pages glued at the segment `a = 0` have equal positions, or consecutive positions the
smaller of which is odd. -/
theorem chainPos_of_pz_eq (m : ℕ) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (h : pz w = pz w') :
    chainPos m w = chainPos m w' ∨ (chainPos m w' = chainPos m w + 1 ∧ Odd (chainPos m w)) ∨
      (chainPos m w = chainPos m w' + 1 ∧ Odd (chainPos m w')) := by
  rcases eq_or_pair_of_pz_eq hw hw' h with rfl | ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
      ⟨rfl, rfl⟩⟩
  · exact Or.inl rfl
  all_goals
    simp only [chainPos_wP m (show 1 ≤ 2 * i + 1 by omega),
      chainPos_wP m (show 1 ≤ 2 * i + 2 by omega), chainPos_wN m (show 1 ≤ 2 * i + 2 by omega),
      chainPos_wN m (show 1 ≤ 2 * i + 3 by omega), Nat.odd_iff]
    split_ifs <;> omega

/-- Pages glued at the segment `a = 2` have equal positions, or consecutive positions the
smaller of which is even. -/
theorem chainPos_of_qz_eq (m : ℕ) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (h : qz w = qz w') :
    chainPos m w = chainPos m w' ∨ (chainPos m w' = chainPos m w + 1 ∧ Even (chainPos m w)) ∨
      (chainPos m w = chainPos m w' + 1 ∧ Even (chainPos m w')) := by
  rcases abs_eq_abs.1 h with rfl | rfl
  · exact Or.inl rfl
  rcases W_cases hw' with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · rw [chainPos_one, show -(1 : ℝ) = -1 from rfl, chainPos_neg_one]
    exact Or.inr (Or.inr ⟨rfl, ⟨2 * m + 1, by ring⟩⟩)
  · rw [neg_neg, chainPos_one, chainPos_neg_one]
    exact Or.inr (Or.inl ⟨rfl, ⟨2 * m + 1, by ring⟩⟩)
  · rw [neg_wP, chainPos_wN m hn, chainPos_wP m hn]
    simp only [Nat.even_iff, Nat.odd_iff]
    split_ifs <;> omega
  · rw [neg_wN, chainPos_wP m hn, chainPos_wN m hn]
    simp only [Nat.even_iff, Nat.odd_iff]
    split_ifs <;> omega

/-- The page map at a given position on the left limit segment. -/
theorem chainGr_zero (m j : ℕ) {b : ℝ} (hm : 1 ≤ m) :
    chainGr m j (0, b) = if Even j then (b + 1) / 2 else 2 + (b + 1) / 2 := by
  unfold chainGr mirror
  simp only [sub_zero, chainG_zero hm, chainG_two hm]

/-- The page map at a given position on the right limit segment. -/
theorem chainGr_two (m j : ℕ) {b : ℝ} (hm : 1 ≤ m) :
    chainGr m j (2, b) = if Even j then 2 + (b + 1) / 2 else (b + 1) / 2 := by
  unfold chainGr mirror
  simp only [sub_self, chainG_zero hm, chainG_two hm]

/-- The chain map is constant on the fibres of the booklet map. -/
theorem chainH_eq_of_Gz_eq {m : ℕ} (hm : 1 ≤ m) {x y : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset)
    (hy : y ∈ Kset) (h : Gz x = Gz y) : chainH m x = chainH m y := by
  rcases (Gz_eq_iff hx hy).1 h with rfl | ⟨h1, h0, hp⟩ | ⟨h1, h2, hq⟩
  · rfl
  · obtain ⟨⟨a, b⟩, w⟩ := x
    obtain ⟨⟨a', b'⟩, w'⟩ := y
    simp only [Prod.mk.injEq] at h1 h0
    obtain ⟨rfl, rfl⟩ := h1
    subst h0
    simp only [chainH, chainGr_zero _ _ hm]
    rcases chainPos_of_pz_eq m hx.2 hy.2 hp with he | ⟨he, ho⟩ | ⟨he, ho⟩
    · rw [he]
    · rw [he, ite_eq_right (Nat.not_even_iff_odd.2 ho), ite_eq_left ho.add_one]; push_cast; ring
    · rw [he, ite_eq_right (Nat.not_even_iff_odd.2 ho), ite_eq_left ho.add_one]; push_cast; ring
  · obtain ⟨⟨a, b⟩, w⟩ := x
    obtain ⟨⟨a', b'⟩, w'⟩ := y
    simp only [Prod.mk.injEq] at h1 h2
    obtain ⟨rfl, rfl⟩ := h1
    subst h2
    simp only [chainH, chainGr_two _ _ hm]
    rcases chainPos_of_qz_eq m hx.2 hy.2 hq with he | ⟨he, ho⟩ | ⟨he, ho⟩
    · rw [he]
    · rw [he, ite_eq_left ho, ite_eq_right (Nat.not_even_iff_odd.2 ho.add_one)]; push_cast; ring
    · rw [he, ite_eq_left ho, ite_eq_right (Nat.not_even_iff_odd.2 ho.add_one)]; push_cast; ring

/-! ### Page coordinates of pages at equal or consecutive positions -/

private theorem abs_sub_le_two {x y c e : ℝ} (h1 : |x - c| ≤ e) (h2 : |y - c| ≤ e) :
    |x - y| ≤ 2 * e := by
  have := abs_sub_le x c y
  rw [abs_sub_comm c y] at this
  linarith

private theorem far_far {m : ℕ} (hm : 1 ≤ m) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (hf : |w| < 1 + 1 / (2 * (m : ℝ) + 1)) (hf' : |w'| < 1 + 1 / (2 * (m : ℝ) + 1))
    (hs : (0 < w ↔ 0 < w')) :
    |pz w - pz w'| ≤ 2 * (1 / m) ∧ |qz w - qz w'| ≤ 2 * (1 / m) := by
  obtain ⟨h1, h2⟩ := far_bounds hm hw hf
  obtain ⟨h1', h2'⟩ := far_bounds hm hw' hf'
  simp only [← hs] at h1'
  exact ⟨abs_sub_le_two h1 h1', abs_sub_le_two h2 h2'⟩

private theorem near_bound {m n : ℕ} (hm : 1 ≤ m) (hn : m ≤ n) : 1 / (n : ℝ) ≤ 1 / m :=
  one_div_le_one_div_of_le (by exact_mod_cast hm) (by exact_mod_cast hn)

/-- Pages at the same position have close page coordinates. -/
theorem chainPos_eq_bounds {m : ℕ} (hm : 1 ≤ m) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (h : chainPos m w = chainPos m w') :
    |pz w - pz w'| ≤ 2 * (1 / m) ∧ |qz w - qz w'| ≤ 2 * (1 / m) := by
  have h0 : (0 : ℝ) ≤ 2 * (1 / m) := by positivity
  rcases chainPos_cases hm hw with ⟨hf, hs, hp⟩ | ⟨hf, hs, hp⟩ | ⟨n, hn1, hn2, rfl, hp⟩ |
      ⟨n, hn1, hn2, rfl, hp⟩ <;>
    rcases chainPos_cases hm hw' with ⟨hf', hs', hp'⟩ | ⟨hf', hs', hp'⟩ |
      ⟨n', hn1', hn2', rfl, hp'⟩ | ⟨n', hn1', hn2', rfl, hp'⟩ <;>
    rw [hp, hp'] at h
  · exact far_far hm hw hw' hf hf' (iff_of_true hs hs')
  · omega
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · omega
  · exact far_far hm hw hw' hf hf' (iff_of_false (not_lt.2 hs.le) (not_lt.2 hs'.le))
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · obtain rfl : n = n' := by split_ifs at h <;> omega
    simp only [sub_self, abs_zero, one_div, Nat.ofNat_pos, mul_nonneg_iff_of_pos_left, inv_nonneg,
        Nat.cast_nonneg, and_self]
  · exfalso; split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · exfalso; split_ifs at h <;> omega
  · obtain rfl : n = n' := by split_ifs at h <;> omega
    simp only [sub_self, abs_zero, one_div, Nat.ofNat_pos, mul_nonneg_iff_of_pos_left, inv_nonneg,
        Nat.cast_nonneg, and_self]

/-- Pages at consecutive positions `j, j + 1` with `j` even (glued at `a = 2`) have close
`qz`. -/
theorem chainPos_succ_even_bound {m : ℕ} (hm : 1 ≤ m) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (h : chainPos m w' = chainPos m w + 1) (he : Even (chainPos m w)) :
    |qz w - qz w'| ≤ 2 * (1 / m) := by
  have h0 : (0 : ℝ) ≤ 2 * (1 / m) := by positivity
  rw [Nat.even_iff] at he
  rcases chainPos_cases hm hw with ⟨hf, hs, hp⟩ | ⟨hf, hs, hp⟩ | ⟨n, hn1, hn2, rfl, hp⟩ |
      ⟨n, hn1, hn2, rfl, hp⟩ <;>
    rcases chainPos_cases hm hw' with ⟨hf', hs', hp'⟩ | ⟨hf', hs', hp'⟩ |
      ⟨n', hn1', hn2', rfl, hp'⟩ | ⟨n', hn1', hn2', rfl, hp'⟩ <;>
    rw [hp, hp'] at h <;> rw [hp] at he
  all_goals try first
    | (exfalso; omega)
    | (exfalso; split_ifs at h he <;> omega)
    | exact abs_sub_le_two (far_bounds hm hw hf).2 (far_bounds hm hw' hf').2
  · obtain rfl : n = n' := by split_ifs at h he <;> omega
    simp only [qz, abs_wP, one_div, abs_wN, sub_self, abs_zero, Nat.ofNat_pos,
        mul_nonneg_iff_of_pos_left, inv_nonneg, Nat.cast_nonneg]
  · obtain rfl : n = n' := by split_ifs at h he <;> omega
    simp only [qz, abs_wN, one_div, abs_wP, sub_self, abs_zero, Nat.ofNat_pos,
        mul_nonneg_iff_of_pos_left, inv_nonneg, Nat.cast_nonneg]

/-- Pages at consecutive positions `j, j + 1` with `j` odd (glued at `a = 0`) have close
`pz`. -/
theorem chainPos_succ_odd_bound {m : ℕ} (hm : 1 ≤ m) {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (h : chainPos m w' = chainPos m w + 1) (ho : Odd (chainPos m w)) :
    |pz w - pz w'| ≤ 2 * (1 / m) := by
  have h0 : (0 : ℝ) ≤ 2 * (1 / m) := by positivity
  rw [Nat.odd_iff] at ho
  rcases chainPos_cases hm hw with ⟨hf, hs, hp⟩ | ⟨hf, hs, hp⟩ | ⟨n, hn1, hn2, rfl, hp⟩ |
      ⟨n, hn1, hn2, rfl, hp⟩ <;>
    rcases chainPos_cases hm hw' with ⟨hf', hs', hp'⟩ | ⟨hf', hs', hp'⟩ |
      ⟨n', hn1', hn2', rfl, hp'⟩ | ⟨n', hn1', hn2', rfl, hp'⟩ <;>
    rw [hp, hp'] at h <;> rw [hp] at ho
  all_goals try first
    | (exfalso; omega)
    | (exfalso; split_ifs at h ho <;> omega)
  · -- the last near page `1 + 1/(2m+1)` and a far positive page
    have hnm : m ≤ n := by split_ifs at h ho <;> omega
    have h1 := pz_bound_pos (wP_mem_W hn1) (wP_pos n)
    rw [abs_wP, add_sub_cancel_left] at h1
    have h2 := (far_bounds hm hw' hf').1
    rw [ite_eq_left hs'] at h2
    exact abs_sub_le_two (h1.trans (near_bound hm hnm)) h2
  · obtain ⟨i, rfl, rfl⟩ : ∃ i, n = 2 * i + 1 ∧ n' = 2 * i + 2 := by
      split_ifs at h ho <;> first | (exfalso; omega) | exact ⟨n / 2, by omega, by omega⟩
    simp only [pz_wP_pair, sub_self, abs_zero, one_div, Nat.ofNat_pos, mul_nonneg_iff_of_pos_left,
        inv_nonneg, Nat.cast_nonneg]
  · obtain ⟨i, rfl, rfl⟩ : ∃ i, n = 2 * i + 2 ∧ n' = 2 * i + 3 := by
      split_ifs at h ho <;> first | (exfalso; omega) | exact ⟨n / 2 - 1, by omega, by omega⟩
    simp only [pz_wN_pair, sub_self, abs_zero, one_div, Nat.ofNat_pos, mul_nonneg_iff_of_pos_left,
        inv_nonneg, Nat.cast_nonneg]

/-! ### Distances in the booklet -/

private theorem dist_Gz_le {a a' b w w' B : ℝ} (hB : 0 ≤ B) (h1 : |a - a'| ≤ B)
    (h3 : |(1 - a / 2) * pz w - (1 - a' / 2) * pz w'| ≤ B)
    (h4 : |a / 2 * qz w - a' / 2 * qz w'| ≤ B) :
    dist (Gz ((a, b), w)) (Gz ((a', b), w')) ≤ B := by
  simp only [Gz, Prod.dist_eq, Real.dist_eq, sub_self, abs_zero]
  exact max_le h1 (max_le hB (max_le h3 h4))

private theorem qz_mem {w : ℝ} (hw : w ∈ W) : 0 ≤ qz w ∧ qz w ≤ 2 :=
  ⟨abs_nonneg w, (abs_mem_of_mem_W hw).2⟩

private theorem prod_bound {a p : ℝ} (ha : 0 ≤ a) (hp : |p| ≤ 2) : |a * p| ≤ 2 * a := by
  rw [abs_mul, abs_of_nonneg ha, mul_comm 2]
  exact mul_le_mul_of_nonneg_left hp ha

/-- Distance bound for points over the same first coordinate. -/
private theorem dist_same {a b w w' η δ : ℝ} (hη : 0 ≤ η) (hδ : 0 ≤ δ) (ha : a ∈ Icc (0 : ℝ) 2)
    (hp : |pz w - pz w'| ≤ η) (hq : |qz w - qz w'| ≤ η) :
    dist (Gz ((a, b), w)) (Gz ((a, b), w')) ≤ η + 2 * δ := by
  have hc1 : 0 ≤ 1 - a / 2 := by linarith [ha.2]
  have hc2 : 0 ≤ a / 2 := by linarith [ha.1]
  refine dist_Gz_le (by positivity) (by simp only [sub_self, abs_zero]; positivity) ?_ ?_
  · rw [← mul_sub, abs_mul, abs_of_nonneg hc1]
    nlinarith [abs_nonneg (pz w - pz w')]
  · rw [← mul_sub, abs_mul, abs_of_nonneg hc2]
    nlinarith [abs_nonneg (qz w - qz w'), ha.2]

/-- Distance bound for points of the same height near the segment `a = 0`. -/
private theorem dist_left {a a' b w w' η δ : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (ha : a ∈ Icc 0 δ) (ha' : a' ∈ Icc 0 δ) (hη : 0 ≤ η) (hp : |pz w - pz w'| ≤ η) :
    dist (Gz ((a, b), w)) (Gz ((a', b), w')) ≤ η + 2 * δ := by
  have hδ : 0 ≤ δ := ha.1.trans ha.2
  have e1 := abs_le.1 (prod_bound ha.1 (abs_pz_le_two hw))
  have e2 := abs_le.1 (prod_bound ha'.1 (abs_pz_le_two hw'))
  have e3 := abs_le.1 hp
  obtain ⟨q1, q2⟩ := qz_mem hw
  obtain ⟨q1', q2'⟩ := qz_mem hw'
  have f1 : 0 ≤ a * qz w := mul_nonneg ha.1 q1
  have f2 : a * qz w ≤ 2 * δ := by nlinarith [ha.2]
  have f1' : 0 ≤ a' * qz w' := mul_nonneg ha'.1 q1'
  have f2' : a' * qz w' ≤ 2 * δ := by nlinarith [ha'.2]
  refine dist_Gz_le (by positivity) (abs_le.2 ⟨by linarith [ha.1, ha'.2], by
    linarith [ha.2, ha'.1]⟩) (abs_le.2 ⟨by linarith [ha.2, ha'.2], by linarith [ha.2, ha'.2]⟩)
    (abs_le.2 ⟨by linarith, by linarith⟩)

/-- Distance bound for points of the same height near the segment `a = 2`. -/
private theorem dist_right {a a' b w w' η δ : ℝ} (hw : w ∈ W) (hw' : w' ∈ W)
    (ha : a ∈ Icc (2 - δ) 2) (ha' : a' ∈ Icc (2 - δ) 2) (hη : 0 ≤ η)
    (hq : |qz w - qz w'| ≤ η) :
    dist (Gz ((a, b), w)) (Gz ((a', b), w')) ≤ η + 2 * δ := by
  have hδ : 0 ≤ δ := by linarith [ha.1, ha.2]
  have e1 := abs_le.1 (prod_bound (show 0 ≤ 2 - a by linarith [ha.2]) (abs_pz_le_two hw))
  have e2 := abs_le.1 (prod_bound (show 0 ≤ 2 - a' by linarith [ha'.2]) (abs_pz_le_two hw'))
  have e3 := abs_le.1 hq
  obtain ⟨q1, q2⟩ := qz_mem hw
  obtain ⟨q1', q2'⟩ := qz_mem hw'
  have f1 : 0 ≤ (2 - a) * qz w := mul_nonneg (by linarith [ha.2]) q1
  have f2 : (2 - a) * qz w ≤ 2 * δ := by nlinarith [ha.1]
  have f1' : 0 ≤ (2 - a') * qz w' := mul_nonneg (by linarith [ha'.2]) q1'
  have f2' : (2 - a') * qz w' ≤ 2 * δ := by nlinarith [ha'.1]
  refine dist_Gz_le (by positivity) (abs_le.2 ⟨by linarith [ha.1, ha'.2], by
    linarith [ha.2, ha'.1]⟩) (abs_le.2 ⟨by linarith [ha.1, ha'.1], by linarith [ha.1, ha'.1]⟩)
    (abs_le.2 ⟨by linarith, by linarith⟩)

/-! ### Level sets of the chain map -/

private theorem dist_le_of_chainH_eq_aux {m : ℕ} (hm : 1 ≤ m) {x y : (ℝ × ℝ) × ℝ}
    (hx : x ∈ Kset) (hy : y ∈ Kset) (hle : chainPos m x.2 ≤ chainPos m y.2)
    (h : chainH m x = chainH m y) : dist (Gz x) (Gz y) ≤ 2 * (1 / m) + 2 * chainAL m := by
  obtain ⟨⟨a, b⟩, w⟩ := x
  obtain ⟨⟨a', b'⟩, w'⟩ := y
  obtain ⟨hp, hw⟩ := hx
  obtain ⟨hp', hw'⟩ := hy
  simp only at hle hp hp' hw hw'
  set j := chainPos m w with hj
  set j' := chainPos m w' with hj'
  have hη : (0 : ℝ) ≤ 2 * (1 / m) := by positivity
  have hAL := chainAL_pos hm
  have hARL := two_sub_chainAR_le hm
  have hAR2 := chainAR_lt_two hm
  have ha := hp.1
  have ha' := hp'.1
  have g1 := chainGr_mem hm j hp
  have g2 := chainGr_mem hm j' hp'
  simp only [chainH, ← hj, ← hj'] at h
  have hjj : j' = j ∨ j' = j + 1 := by
    have : (j' : ℝ) < j + 2 := by linarith [g1.2, g2.1]
    have : j' < j + 2 := by exact_mod_cast this
    omega
  rcases hjj with hjj | hjj
  · -- equal positions
    rw [hjj] at h
    have hG : chainGr m j (a, b) = chainGr m j (a', b') := by linarith
    obtain ⟨hpz, hqz⟩ := chainPos_eq_bounds hm hw hw' (by rw [← hj, ← hj', hjj])
    unfold chainGr at hG
    split_ifs at hG
    · obtain ⟨rfl, hc⟩ := chainG_eq hm hp hp' hG
      simp only at hc
      rcases hc with rfl | ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact dist_same hη hAL.le ha hpz hqz
      · exact dist_left hw hw' ⟨ha.1, h1⟩ ⟨ha'.1, h2⟩ hη hpz
      · exact dist_right hw hw' ⟨by linarith, ha.2⟩ ⟨by linarith, ha'.2⟩ hη hqz
    · obtain ⟨rfl, hc⟩ := chainG_eq hm (mirror_mem hp) (mirror_mem hp') hG
      simp only [mirror] at hc
      rcases hc with hc | ⟨h1, h2⟩ | ⟨h1, h2⟩
      · obtain rfl : a = a' := by linarith
        exact dist_same hη hAL.le ha hpz hqz
      · exact dist_right hw hw' ⟨by linarith, ha.2⟩ ⟨by linarith, ha'.2⟩ hη hqz
      · exact dist_left hw hw' ⟨ha.1, by linarith⟩ ⟨ha'.1, by linarith⟩ hη hpz
  · -- consecutive positions
    rw [hjj] at h
    push_cast at h
    have hG : chainGr m j (a, b) = 2 + chainGr m (j + 1) (a', b') := by linarith
    have hG1 : 2 ≤ chainGr m j (a, b) := by linarith [(chainGr_mem hm (j + 1) hp').1]
    have hG2 : chainGr m (j + 1) (a', b') ≤ 1 := by linarith [(chainGr_mem hm j hp).2]
    have hjw : chainPos m w' = chainPos m w + 1 := by rw [← hj, ← hj', hjj]
    rcases Nat.even_or_odd j with he | ho
    · have ho' : ¬ Even (j + 1) := Nat.not_even_iff_odd.2 he.add_one
      simp only [chainGr, ite_eq_left he, ite_eq_right ho'] at hG hG1 hG2
      obtain ⟨h1, hv1⟩ := chainG_ge_two hm hp hG1
      obtain ⟨h2, hv2⟩ := chainG_le_one hm (mirror_mem hp') hG2
      simp only [mirror] at h1 h2 hv1 hv2 hG
      obtain rfl : b = b' := by linarith
      exact dist_right hw hw' ⟨by linarith, ha.2⟩ ⟨by linarith, ha'.2⟩ hη
        (chainPos_succ_even_bound hm hw hw' hjw (hj ▸ he))
    · have he' : Even (j + 1) := ho.add_one
      simp only [chainGr, ite_eq_right (Nat.not_even_iff_odd.2 ho), ite_eq_left he'] at hG hG1 hG2
      obtain ⟨h1, hv1⟩ := chainG_ge_two hm (mirror_mem hp) hG1
      obtain ⟨h2, hv2⟩ := chainG_le_one hm hp' hG2
      simp only [mirror] at h1 h2 hv1 hv2 hG
      obtain rfl : b = b' := by linarith
      exact dist_left hw hw' ⟨ha.1, by linarith⟩ ⟨ha'.1, h2⟩ hη
        (chainPos_succ_odd_bound hm hw hw' hjw (hj ▸ ho))

/-- Two parameters with the same value of the chain map have images in the booklet at
distance at most `3/m`. -/
theorem dist_Gz_le_of_chainH_eq {m : ℕ} (hm : 1 ≤ m) {x y : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset)
    (hy : y ∈ Kset) (h : chainH m x = chainH m y) : dist (Gz x) (Gz y) ≤ 3 / m := by
  have hb : 2 * (1 / (m : ℝ)) + 2 * chainAL m = 3 / m := by
    unfold chainAL; have : (m : ℝ) ≠ 0 := by positivity
    field_simp; ring
  rw [← hb]
  rcases le_total (chainPos m x.2) (chainPos m y.2) with hle | hle
  · exact dist_le_of_chainH_eq_aux hm hx hy hle h
  · rw [dist_comm]; exact dist_le_of_chainH_eq_aux hm hy hx hle h.symm

/-! ### The `ε`-maps of the booklet -/

/-- The chain map, descended to the booklet. -/
noncomputable def chainZ (m : ℕ) (z : ZSpace) : ℝ :=
  chainH m (Classical.choose (surjective_GzK z)).val

/-- The descended chain map agrees with the chain map on the parameter space. -/
theorem chainZ_GzK {m : ℕ} (hm : 1 ≤ m) (x : Kset) : chainZ m (GzK x) = chainH m x.val := by
  have hs := Classical.choose_spec (surjective_GzK (GzK x))
  exact chainH_eq_of_Gz_eq hm (Classical.choose (surjective_GzK (GzK x))).property x.property
    (congrArg Subtype.val hs)

/-- The descended chain map is continuous. -/
theorem continuous_chainZ {m : ℕ} (hm : 1 ≤ m) : Continuous (chainZ m) := by
  rw [isQuotientMap_GzK.continuous_iff]
  have : chainZ m ∘ GzK = fun x : Kset ↦ chainH m x.val := funext (chainZ_GzK hm)
  rw [this]
  exact (continuousOn_chainH hm).comp_continuous continuous_subtypeVal fun x ↦ x.property

/-- For every `ε > 0` the booklet has a continuous surjection onto `[0, 1]` whose fibres have
diameter less than `ε`. -/
theorem exists_epsMap_ZSpace : ∀ ε : ℝ, 0 < ε →
    ∃ f : ZSpace → Set.Icc (0 : ℝ) 1, Continuous f ∧ Function.Surjective f ∧
      ∀ y : Set.Icc (0 : ℝ) 1, ∀ x₁ x₂ : ZSpace, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε := by
  intro ε hε
  set m := ⌈3 / ε⌉₊ + 1
  have hm : 1 ≤ m := by omega
  have hm3 : 3 / (m : ℝ) < ε := by
    have h1 : 3 / ε < m := by
      have := Nat.le_ceil (3 / ε); simp only [m]; push_cast; linarith
    have hmpos : (0 : ℝ) < m := by positivity
    rw [div_lt_iff₀ hmpos]; rw [div_lt_iff₀ hε] at h1; linarith
  set T : ℝ := 8 * m + 9
  have hT : 0 < T := by positivity
  have hmem : ∀ z, chainZ m z ∈ Icc (0 : ℝ) T := fun z ↦ by
    obtain ⟨x, rfl⟩ := surjective_GzK z
    rw [chainZ_GzK hm]; exact chainH_mem hm x.property
  refine ⟨fun z ↦ ⟨chainZ m z / T, div_nonneg (hmem z).1 hT.le,
    (div_le_one hT).2 (hmem z).2⟩, ?_, ?_, ?_⟩
  · exact ((continuous_chainZ hm).div_const T).subtype_mk _
  · rintro ⟨y, hy⟩
    obtain ⟨x, hx, hxv⟩ := chainH_surj hm (v := y * T)
      ⟨mul_nonneg hy.1 hT.le, by nlinarith [hy.2]⟩
    refine ⟨GzK ⟨x, hx⟩, Subtype.ext ?_⟩
    simp only [chainZ_GzK hm, hxv]
    field_simp
  · rintro y z₁ z₂ rfl h
    obtain ⟨x₁, rfl⟩ := surjective_GzK z₁
    obtain ⟨x₂, rfl⟩ := surjective_GzK z₂
    have h' := congrArg Subtype.val h
    simp only [chainZ_GzK hm] at h'
    have he : chainH m x₂.val = chainH m x₁.val := by
      field_simp at h'; linarith
    rw [Subtype.dist_eq]
    exact (dist_Gz_le_of_chainH_eq hm x₁.property x₂.property he.symm).trans_lt hm3

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_004

-- Source: SobolewskiContinuum/Fpf.lean
section _Consolidated_005

/-!
# A fixed-point-free self-map of the Sobolewski continuum

We assemble a continuous self-map without fixed points of the concrete model `SobX` of the
continuum of M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the
fixed point property*, Fund. Math. 228 (2015), 81–86; read in full).
The mechanism (shift of the pages along the accordion, exchange of the limit segments, the 5-od
sent through its centre) is that of the paper; the model in `ℝ⁴` with bridges in place of the
paper's identifications, and all formulas, are the agents' own.

The map `G : ℝ⁴ → ℝ⁴` is pasted from four pieces, each closed in `ℝ⁴`: the 5-od (`GP`), the even
and the odd bridges (`GBe`, `GBo`) and the pages with the limit segments (`G1`). The pieces agree
where they meet, so `G` is continuous on their union, which contains the continuum; on each piece
`G` maps into the continuum and has no fixed point.

## Main result

* `exists_fixedPointFree_SobX`: there is a continuous map `SobX → SobX` without fixed points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Fpf

/-- The self-map of `ℝ⁴` restricting to the fixed-point-free self-map of the continuum. -/
noncomputable def G (y : E4) : E4 := by
  classical
  exact if y ∈ fiveOd then GP y else if y ∈ pieceBe then GBe y else
    if y ∈ pieceBo then GBo y else G1 y

private theorem fiveOd_not_pieceBe {y : E4} (h1 : y ∈ fiveOd) (h2 : y ∈ pieceBe) : False := by
  have := fiveOd_snd h1; rw [pieceBe_snd h2] at this; norm_num at this

private theorem fiveOd_not_pieceBo {y : E4} (h1 : y ∈ fiveOd) (h2 : y ∈ pieceBo) : False := by
  have := fiveOd_snd h1; rw [pieceBo_snd h2] at this; norm_num at this

private theorem G_fiveOd {y : E4} (h : y ∈ fiveOd) : G y = GP y := by simp only [G, h, ↓reduceIte]

private theorem G_pieceBe {y : E4} (h : y ∈ pieceBe) : G y = GBe y := by
  have h0 : y ∉ fiveOd := fun h' ↦ fiveOd_not_pieceBe h' h
  simp only [G, h0, ↓reduceIte, h]

private theorem G_pieceBo {y : E4} (h : y ∈ pieceBo) : G y = GBo y := by
  have h0 : y ∉ fiveOd := fun h' ↦ fiveOd_not_pieceBo h' h
  have h1 : y ∉ pieceBe := fun h' ↦ pieceBe_pieceBo h' h
  simp only [G, h0, ↓reduceIte, h1, h]

private theorem G_pieceF {y : E4} (h : y ∈ pieceF) : G y = G1 y := by
  by_cases h0 : y ∈ fiveOd
  · rw [G_fiveOd h0, GP_eq_G1 h0 h]
  by_cases h1 : y ∈ pieceBe
  · rw [G_pieceBe h1, GBe_eq_G1 h1 h]
  by_cases h2 : y ∈ pieceBo
  · rw [G_pieceBo h2, GBo_eq_G1 h2 h]
  simp only [G, h0, ↓reduceIte, h1, h2]

/-- The union of the four pieces. -/
noncomputable def pieces : Set E4 := fiveOd ∪ pieceBe ∪ pieceBo ∪ pieceF

private theorem Xset_subset_pieces : Xset ⊆ pieces := by
  intro y hy
  rcases hy with (((hI | hI') | hL) | hB) | hP
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inl (Or.inl hI))
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inl (Or.inr hI'))
  · exact Or.inr (by rw [pieceF, Fmap_image_Kset]; exact Or.inr hL)
  · obtain ⟨k, hk⟩ := mem_iUnion.1 hB
    rcases bridge_subset k hk with h | h
    · exact Or.inl (Or.inl (Or.inr h))
    · exact Or.inl (Or.inr h)
  · exact Or.inl (Or.inl (Or.inl hP))

private theorem continuousOn_G : ContinuousOn G pieces := by
  have hP : ContinuousOn G fiveOd := continuousOn_GP.congr fun _ h ↦ G_fiveOd h
  have hBe : ContinuousOn G pieceBe := continuousOn_GBe.congr fun _ h ↦ G_pieceBe h
  have hBo : ContinuousOn G pieceBo := continuousOn_GBo.congr fun _ h ↦ G_pieceBo h
  have hF : ContinuousOn G pieceF := continuousOn_G1.congr fun _ h ↦ G_pieceF h
  exact ((hP.union_of_isClosed hBe isClosed_fiveOd isClosed_pieceBe).union_of_isClosed hBo
    (isClosed_fiveOd.union isClosed_pieceBe) isClosed_pieceBo).union_of_isClosed hF
    ((isClosed_fiveOd.union isClosed_pieceBe).union isClosed_pieceBo) isClosed_pieceF

private theorem G_mem_ne {y : E4} (hy : y ∈ pieces) : G y ∈ Xset ∧ G y ≠ y := by
  rcases hy with ((hP | hBe) | hBo) | hF
  · rw [G_fiveOd hP]; exact GP_mem_ne hP
  · rw [G_pieceBe hBe]; exact GBe_mem_ne hBe
  · rw [G_pieceBo hBo]; exact GBo_mem_ne hBo
  · rw [G_pieceF hF]; exact G1_mem_ne hF

end Fpf

open Fpf in
/-- The model `SobX` of Sobolewski's continuum admits a continuous self-map without fixed
points. -/
theorem exists_fixedPointFree_SobX : ∃ g : SobX → SobX, Continuous g ∧ ∀ x, g x ≠ x :=
  ⟨fun x ↦ ⟨G x, (G_mem_ne (Xset_subset_pieces x.property)).1⟩,
    (continuousOn_G.mono Xset_subset_pieces).domRestrict.subtype_mk _,
    fun x h ↦ (G_mem_ne (Xset_subset_pieces x.property)).2 (congrArg Subtype.val h)⟩

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

end
end _Consolidated_005
