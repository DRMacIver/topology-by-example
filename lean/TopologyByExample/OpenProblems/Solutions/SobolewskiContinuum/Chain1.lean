/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.ZDefs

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
    simp [wP_pos n]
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
    have hmm : mirror (mirror p) = p := by simp [mirror]
    simp only [chainH, chainGr, hwj, he, ite_false, hmm, hpu]; ring

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
