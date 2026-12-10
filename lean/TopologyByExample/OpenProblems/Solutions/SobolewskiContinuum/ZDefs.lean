/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Defs
public import Mathlib.Topology.TietzeExtension

/-!
# Sobolewski's chainable booklet `Z`: definitions

M. Sobolewski (*A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86; read in full) proves that his continuum is
weakly chainable by mapping onto it an "accordion-like booklet" `Z`, the quotient of the
parameter space `S × W` (the double `sin (1/x)`-curve times the page indices) by the relation
that glues, at the limit segment `a = 0`, the pages `1 + 1/(2i - 1)` and `1 + 1/(2i)` and the
pages `-1 - 1/(2i)` and `-1 - 1/(2i + 1)`, and, at the limit segment `a = 2`, the pages `w` and
`-w`.

Here `Z` is realised concretely inside `ℝ⁴` (the agents' own model): `Zset` is the image of
`Kset = Sset × W` under
`Gz (a, b, w) = (a, b, (1 - a/2) pz w, (a/2) qz w)`, where `qz w = |w|` and `pz` is a continuous
function with `pz (±1) = ±1`, `pz (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz (-2) = -2` and
`pz (-1 - 1/n) = -1 - 1/(2 ⌊n/2⌋)` for `n ≥ 2` (obtained from its values on `W` by the Tietze
extension theorem). We prove that `Gz` is continuous, describe its fibres (`Gz_eq_iff`, which is
exactly Sobolewski's relation), and show that `Gz : Kset → Zset` is a quotient map.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-! ### The page indices -/

/-- The positive page index `1 + 1/n`. -/
noncomputable def wP (n : ℕ) : ℝ := 1 + 1 / (n : ℝ)

/-- The negative page index `-1 - 1/n`. -/
noncomputable def wN (n : ℕ) : ℝ := -1 - 1 / (n : ℝ)

/-- `1` is a page index. -/
theorem one_mem_W : (1 : ℝ) ∈ W := mem_insert _ _

/-- `-1` is a page index. -/
theorem neg_one_mem_W : (-1 : ℝ) ∈ W := mem_insert_of_mem _ (mem_insert _ _)

/-- `1 + 1/n` is a page index for `n ≥ 1`. -/
theorem wP_mem_W {n : ℕ} (hn : 1 ≤ n) : wP n ∈ W := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  refine mem_insert_of_mem _ (mem_insert_of_mem _ ⟨2 * k, ?_⟩)
  rw [acc_even, wP]; push_cast; ring

/-- `-1 - 1/n` is a page index for `n ≥ 1`. -/
theorem wN_mem_W {n : ℕ} (hn : 1 ≤ n) : wN n ∈ W := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  refine mem_insert_of_mem _ (mem_insert_of_mem _ ⟨2 * k + 1, ?_⟩)
  rw [acc_odd, wN]; push_cast; ring

/-- Every page index is `1`, `-1`, `1 + 1/n` or `-1 - 1/n` with `n ≥ 1`. -/
theorem W_cases {w : ℝ} (hw : w ∈ W) :
    w = 1 ∨ w = -1 ∨ ∃ n : ℕ, 1 ≤ n ∧ (w = wP n ∨ w = wN n) := by
  simp only [W, mem_insert_iff, mem_range] at hw
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · right; right
    obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
    · exact ⟨m + 1, by omega, Or.inl (by rw [acc_even, wP]; push_cast; ring)⟩
    · exact ⟨m + 1, by omega, Or.inr (by rw [acc_odd, wN]; push_cast; ring)⟩

/-- `1/n` is positive for `n ≥ 1`. -/
theorem inv_nat_pos {n : ℕ} (hn : 1 ≤ n) : 0 < 1 / (n : ℝ) :=
  one_div_pos.2 (by exact_mod_cast hn)

/-- `1/n ≤ 1` for `n ≥ 1`. -/
theorem inv_nat_le_one {n : ℕ} (hn : 1 ≤ n) : 1 / (n : ℝ) ≤ 1 := by
  rw [div_le_one (by exact_mod_cast hn)]; exact_mod_cast hn

/-- The absolute value of `1 + 1/n`. -/
theorem abs_wP (n : ℕ) : |wP n| = 1 + 1 / (n : ℝ) :=
  abs_of_pos (by unfold wP; positivity)

/-- The absolute value of `-1 - 1/n`. -/
theorem abs_wN (n : ℕ) : |wN n| = 1 + 1 / (n : ℝ) := by
  have : 0 ≤ 1 / (n : ℝ) := by positivity
  rw [wN, abs_of_neg (by linarith)]; ring

/-- `1 + 1/n` is positive. -/
theorem wP_pos (n : ℕ) : 0 < wP n := by unfold wP; positivity

/-- `-1 - 1/n` is negative. -/
theorem wN_neg (n : ℕ) : wN n < 0 := by
  have : 0 ≤ 1 / (n : ℝ) := by positivity
  unfold wN; linarith

/-- Page indices have absolute value in `[1, 2]`. -/
theorem abs_mem_of_mem_W {w : ℝ} (hw : w ∈ W) : 1 ≤ |w| ∧ |w| ≤ 2 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num
  · norm_num
  · rw [abs_wP]; constructor <;> linarith [inv_nat_pos hn, inv_nat_le_one hn]
  · rw [abs_wN]; constructor <;> linarith [inv_nat_pos hn, inv_nat_le_one hn]

/-- Page indices are nonzero. -/
theorem ne_zero_of_mem_W {w : ℝ} (hw : w ∈ W) : w ≠ 0 := by
  rintro rfl; have := (abs_mem_of_mem_W hw).1; norm_num at this

/-- The index `n` of a page `±(1 + 1/n)`. -/
noncomputable def nIdx (w : ℝ) : ℕ := ⌊1 / (|w| - 1)⌋₊

/-- The index of the page `1 + 1/n` is `n`. -/
theorem nIdx_wP (n : ℕ) : nIdx (wP n) = n := by
  rw [nIdx, abs_wP, add_sub_cancel_left, one_div_one_div, Nat.floor_natCast]

/-- The index of the page `-1 - 1/n` is `n`. -/
theorem nIdx_wN (n : ℕ) : nIdx (wN n) = n := by
  rw [nIdx, abs_wN, add_sub_cancel_left, one_div_one_div, Nat.floor_natCast]

/-- The positive pages `1 + 1/n` are distinct. -/
theorem wP_injective {n n' : ℕ} (h : wP n = wP n') : n = n' := by
  rw [← nIdx_wP n, h, nIdx_wP]

/-- The negative pages `-1 - 1/n` are distinct. -/
theorem wN_injective {n n' : ℕ} (h : wN n = wN n') : n = n' := by
  rw [← nIdx_wN n, h, nIdx_wN]

/-- For `c > 1`, only finitely many page indices have absolute value at least `c`. -/
theorem finite_W_abs_ge {c : ℝ} (hc : 1 < c) : {w ∈ W | c ≤ |w|}.Finite := by
  set K := ⌊1 / (c - 1)⌋₊
  refine (((Set.finite_Iic K).image wP).union ((Set.finite_Iic K).image wN)).subset ?_
  rintro w ⟨hw, hcw⟩
  have key : ∀ n : ℕ, 1 ≤ n → c ≤ 1 + 1 / (n : ℝ) → n ∈ Iic K := by
    intro n hn h
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    refine Nat.le_floor ?_
    rw [le_div_iff₀ (by linarith)]
    have : (c - 1) ≤ 1 / (n : ℝ) := by linarith
    rw [le_div_iff₀ hn'] at this
    linarith
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hcw; linarith
  · norm_num at hcw; linarith
  · rw [abs_wP] at hcw; exact Or.inl ⟨n, key n hn hcw, rfl⟩
  · rw [abs_wN] at hcw; exact Or.inr ⟨n, key n hn hcw, rfl⟩

/-- The pages other than `±1` are isolated in `W`. -/
theorem W_isolated {w₀ : ℝ} (h : 1 < |w₀|) : ∀ᶠ w in 𝓝[W] w₀, w = w₀ := by
  set c := (1 + |w₀|) / 2
  have hc : 1 < c := by simp only [c]; linarith
  set F := {w ∈ W | c ≤ |w|} \ {w₀}
  have hF : IsClosed F := ((finite_W_abs_ge hc).sdiff).isClosed
  have hU : IsOpen ({w : ℝ | c < |w|} ∩ Fᶜ) :=
    (isOpen_lt continuous_const continuous_abs).inter hF.isOpen_compl
  have hw₀U : w₀ ∈ {w : ℝ | c < |w|} ∩ Fᶜ :=
    ⟨by simp only [mem_ofPred_eq, c]; linarith, fun h ↦ h.2 rfl⟩
  refine mem_nhdsWithin.2 ⟨_, hU, hw₀U, fun w ⟨⟨hcw, hwF⟩, hwW⟩ ↦ ?_⟩
  by_contra hne
  exact hwF ⟨⟨hwW, le_of_lt hcw⟩, hne⟩

/-! ### The function `pz` -/

/-- The value `pz0` on `W` (arbitrary off `W`): `pz0 (±1) = ±1`,
`pz0 (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz0 (-1 - 1/n) = -1 - 1/max 1 (2 ⌊n/2⌋)`. -/
noncomputable def pz0 (w : ℝ) : ℝ :=
  if |w| ≤ 1 then w
  else if 0 < w then 1 + 1 / ((2 * ((nIdx w + 1) / 2) : ℕ) : ℝ)
  else -1 - 1 / ((max 1 (2 * (nIdx w / 2)) : ℕ) : ℝ)

/-- The value of `pz0` on the page `1 + 1/n`. -/
theorem pz0_wP {n : ℕ} (hn : 1 ≤ n) :
    pz0 (wP n) = 1 + 1 / ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by
  have : ¬ |wP n| ≤ 1 := by rw [abs_wP]; linarith [inv_nat_pos hn]
  rw [pz0, ite_eq_right this, ite_eq_left (wP_pos n), nIdx_wP]

/-- The value of `pz0` on the page `-1 - 1/n`. -/
theorem pz0_wN {n : ℕ} (hn : 1 ≤ n) :
    pz0 (wN n) = -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
  have : ¬ |wN n| ≤ 1 := by rw [abs_wN]; linarith [inv_nat_pos hn]
  rw [pz0, ite_eq_right this, ite_eq_right (not_lt.2 (wN_neg n).le), nIdx_wN]

/-- `pz0 1 = 1`. -/
theorem pz0_one : pz0 1 = 1 := by simp [pz0]

/-- `pz0 (-1) = -1`. -/
theorem pz0_neg_one : pz0 (-1) = -1 := by simp [pz0]

/-- On positive pages, `pz0` is within `|w| - 1` of `1`. -/
theorem pz0_bound_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : |pz0 w - 1| ≤ |w| - 1 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · simp [pz0_one]
  · norm_num at hpos
  · rw [pz0_wP hn, abs_wP, add_sub_cancel_left, add_sub_cancel_left]
    have h1 : (n : ℝ) ≤ ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    rw [abs_of_pos (one_div_pos.2 (by linarith))]
    exact one_div_le_one_div_of_le hn' h1
  · exact absurd hpos (not_lt.2 (wN_neg n).le)

/-- On negative pages, `pz0` is within `2 (|w| - 1)` of `-1`. -/
theorem pz0_bound_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) :
    |pz0 w + 1| ≤ 2 * (|w| - 1) := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hneg
  · simp [pz0_neg_one]
  · exact absurd hneg (not_lt.2 (wP_pos n).le)
  · rw [pz0_wN hn, abs_wN, add_sub_cancel_left]
    have hk : (1 : ℝ) ≤ ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by exact_mod_cast le_max_left _ _
    have h1 : (n : ℝ) ≤ 2 * ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
      exact_mod_cast (show n ≤ 2 * max 1 (2 * (n / 2)) by omega)
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    rw [show -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) + 1 =
      -(1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ)) by ring, abs_neg,
      abs_of_pos (one_div_pos.2 (by linarith)), div_le_iff₀ (by linarith)]
    rw [← mul_div_assoc, mul_one, div_mul_eq_mul_div, le_div_iff₀ hn']
    linarith

/-- `pz0` is continuous on `W`. -/
theorem continuousOn_pz0 : ContinuousOn pz0 W := by
  intro w₀ hw₀
  rcases lt_or_ge 1 |w₀| with h | h
  · exact tendsto_const_nhds.congr' ((W_isolated h).mono fun w hw ↦ by rw [hw])
  · have hw₀' : w₀ = 1 ∨ w₀ = -1 := by
      rcases W_cases hw₀ with h1 | h1 | ⟨n, hn, rfl | rfl⟩
      · exact Or.inl h1
      · exact Or.inr h1
      · rw [abs_wP] at h; linarith [inv_nat_pos hn]
      · rw [abs_wN] at h; linarith [inv_nat_pos hn]
    rw [Metric.continuousWithinAt_iff]
    intro ε hε
    refine ⟨min 1 (ε / 2), by positivity, fun {w} hw hd ↦ ?_⟩
    rw [Real.dist_eq] at hd ⊢
    have hd1 := lt_of_lt_of_le hd (min_le_left _ _)
    have hd2 := lt_of_lt_of_le hd (min_le_right _ _)
    rcases hw₀' with rfl | rfl
    · have hpos : 0 < w := by linarith [(abs_lt.1 hd1).1]
      have := pz0_bound_pos hw hpos
      rw [abs_of_pos hpos] at this
      rw [pz0_one]
      linarith [le_abs_self (w - 1)]
    · have hneg : w < 0 := by linarith [(abs_lt.1 hd1).2]
      have := pz0_bound_neg hw hneg
      rw [abs_of_neg hneg] at this
      rw [pz0_neg_one, sub_neg_eq_add]
      rw [sub_neg_eq_add] at hd2
      linarith [neg_abs_le (w + 1)]

/-- `pz0` has a continuous extension from `W` to `ℝ` (Tietze). -/
theorem exists_pz : ∃ g : C(ℝ, ℝ), ∀ w ∈ W, g w = pz0 w := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq isCompact_W.isClosed
    ⟨W.domRestrict pz0, continuousOn_iff_continuous_domRestrict.1 continuousOn_pz0⟩
  exact ⟨g, fun w hw ↦ DFunLike.congr_fun hg ⟨w, hw⟩⟩

/-- A continuous function `ℝ → ℝ` which on `W` takes the values `pz (±1) = ±1`,
`pz (1 + 1/n) = 1 + 1/(2 ⌈n/2⌉)`, `pz (-2) = -2` and `pz (-1 - 1/n) = -1 - 1/(2 ⌊n/2⌋)`
(`n ≥ 2`). -/
noncomputable def pz : ℝ → ℝ := ⇑(Classical.choose exists_pz)

/-- The second page coordinate `qz w = |w|`. -/
noncomputable def qz (w : ℝ) : ℝ := |w|

/-- `pz` is continuous. -/
theorem continuous_pz : Continuous pz := (Classical.choose exists_pz).continuous

/-- `qz` is continuous. -/
theorem continuous_qz : Continuous qz := continuous_abs

/-- On `W`, `pz` agrees with `pz0`. -/
theorem pz_eq_pz0 {w : ℝ} (hw : w ∈ W) : pz w = pz0 w := Classical.choose_spec exists_pz w hw

/-- `pz 1 = 1`. -/
theorem pz_one : pz 1 = 1 := by rw [pz_eq_pz0 one_mem_W, pz0_one]

/-- `pz (-1) = -1`. -/
theorem pz_neg_one : pz (-1) = -1 := by rw [pz_eq_pz0 neg_one_mem_W, pz0_neg_one]

/-- The value of `pz` on the page `1 + 1/n`: `1 + 1/(2 ⌈n/2⌉)`. -/
theorem pz_wP {n : ℕ} (hn : 1 ≤ n) : pz (wP n) = 1 + 1 / ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by
  rw [pz_eq_pz0 (wP_mem_W hn), pz0_wP hn]

/-- The value of `pz` on the page `-1 - 1/n`: `-1 - 1/max 1 (2 ⌊n/2⌋)`. -/
theorem pz_wN {n : ℕ} (hn : 1 ≤ n) :
    pz (wN n) = -1 - 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) := by
  rw [pz_eq_pz0 (wN_mem_W hn), pz0_wN hn]

/-- The pages `1 + 1/(2i+1)` and `1 + 1/(2i+2)` have the same `pz`. -/
theorem pz_wP_pair (i : ℕ) : pz (wP (2 * i + 1)) = pz (wP (2 * i + 2)) := by
  rw [pz_wP (by omega), pz_wP (by omega), show (2 * i + 1 + 1) / 2 = (2 * i + 2 + 1) / 2 by omega]

/-- The pages `-1 - 1/(2i+2)` and `-1 - 1/(2i+3)` have the same `pz`. -/
theorem pz_wN_pair (i : ℕ) : pz (wN (2 * i + 2)) = pz (wN (2 * i + 3)) := by
  rw [pz_wN (by omega), pz_wN (by omega), show (2 * i + 2) / 2 = (2 * i + 3) / 2 by omega]

/-- On positive pages, `pz` is within `|w| - 1` of `1`. -/
theorem pz_bound_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : |pz w - 1| ≤ |w| - 1 := by
  rw [pz_eq_pz0 hw]; exact pz0_bound_pos hw hpos

/-- On negative pages, `pz` is within `2 (|w| - 1)` of `-1`. -/
theorem pz_bound_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) : |pz w + 1| ≤ 2 * (|w| - 1) := by
  rw [pz_eq_pz0 hw]; exact pz0_bound_neg hw hneg

/-- `pz (1 + 1/n) > 1`. -/
theorem pz_wP_gt_one {n : ℕ} (hn : 1 ≤ n) : 1 < pz (wP n) := by
  rw [pz_wP hn]
  have : (0 : ℝ) < ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
  have := one_div_pos.2 this
  linarith

/-- `pz (-1 - 1/n) < -1`. -/
theorem pz_wN_lt_neg_one {n : ℕ} (hn : 1 ≤ n) : pz (wN n) < -1 := by
  rw [pz_wN hn]
  have : (0 : ℝ) < ((max 1 (2 * (n / 2)) : ℕ) : ℝ) :=
    by exact_mod_cast (lt_of_lt_of_le one_pos (le_max_left _ _))
  have := one_div_pos.2 this
  linarith

/-- `pz` is positive on positive pages. -/
theorem pz_pos {w : ℝ} (hw : w ∈ W) (hpos : 0 < w) : 0 < pz w := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · rw [pz_one]; norm_num
  · norm_num at hpos
  · linarith [pz_wP_gt_one hn]
  · exact absurd hpos (not_lt.2 (wN_neg n).le)

/-- `pz` is negative on negative pages. -/
theorem pz_neg {w : ℝ} (hw : w ∈ W) (hneg : w < 0) : pz w < 0 := by
  have h1 := pz_bound_neg hw hneg
  have h2 := (abs_mem_of_mem_W hw).2
  have h3 := (abs_mem_of_mem_W hw).1
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · norm_num at hneg
  · rw [pz_neg_one]; norm_num
  · exact absurd hneg (not_lt.2 (wP_pos n).le)
  · rw [pz_wN hn]
    have : (0 : ℝ) < 1 / ((max 1 (2 * (n / 2)) : ℕ) : ℝ) :=
      one_div_pos.2 (by exact_mod_cast (lt_of_lt_of_le one_pos (le_max_left _ _)))
    linarith

/-- `|pz w| ≤ 2` on `W`. -/
theorem abs_pz_le_two {w : ℝ} (hw : w ∈ W) : |pz w| ≤ 2 := by
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩
  · rw [pz_one]; norm_num
  · rw [pz_neg_one]; norm_num
  · have hk : (1 : ℝ) ≤ ((2 * ((n + 1) / 2) : ℕ) : ℝ) := by exact_mod_cast (by omega)
    have := inv_nat_le_one (n := 2 * ((n + 1) / 2)) (by omega)
    have := pz_wP_gt_one hn
    rw [abs_of_pos (by linarith), pz_wP hn]
    linarith
  · have := inv_nat_le_one (n := max 1 (2 * (n / 2))) (le_max_left _ _)
    have := pz_wN_lt_neg_one hn
    rw [abs_of_neg (by linarith), pz_wN hn]
    linarith

/-- On `W`, `pz` and `qz` together determine the page. -/
theorem eq_of_pz_eq_of_qz_eq {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (hp : pz w = pz w')
    (hq : qz w = qz w') : w = w' := by
  rcases abs_eq_abs.1 hq with h | h
  · exact h
  · exfalso
    rcases lt_or_gt_of_ne (ne_zero_of_mem_W hw') with h' | h'
    · have := pz_neg hw' h'; have := pz_pos hw (by linarith); linarith
    · have := pz_pos hw' h'; have := pz_neg hw (by linarith); linarith

private theorem nat_of_one_add_inv_eq {k k' : ℕ} (h : 1 + 1 / (k : ℝ) = 1 + 1 / (k' : ℝ)) :
    k = k' := by
  have : 1 / (k : ℝ) = 1 / (k' : ℝ) := by linarith
  rw [one_div, one_div, inv_inj] at this
  exact_mod_cast this

private theorem nat_of_neg_one_sub_inv_eq {k k' : ℕ}
    (h : -1 - 1 / (k : ℝ) = -1 - 1 / (k' : ℝ)) : k = k' := by
  have : 1 / (k : ℝ) = 1 / (k' : ℝ) := by linarith
  rw [one_div, one_div, inv_inj] at this
  exact_mod_cast this

/-- The fibres of `pz` on `W`: two pages with the same `pz` are equal or one of the gluing
pairs `{1 + 1/(2i+1), 1 + 1/(2i+2)}`, `{-1 - 1/(2i+2), -1 - 1/(2i+3)}`. -/
theorem eq_or_pair_of_pz_eq {w w' : ℝ} (hw : w ∈ W) (hw' : w' ∈ W) (h : pz w = pz w') :
    w = w' ∨ ∃ i : ℕ,
      (w = wP (2 * i + 1) ∧ w' = wP (2 * i + 2)) ∨ (w = wP (2 * i + 2) ∧ w' = wP (2 * i + 1)) ∨
      (w = wN (2 * i + 2) ∧ w' = wN (2 * i + 3)) ∨ (w = wN (2 * i + 3) ∧ w' = wN (2 * i + 2)) := by
  have sgn : ∀ {u v : ℝ}, u ∈ W → v ∈ W → 0 < u → v < 0 → pz u ≠ pz v :=
    fun hu hv hu' hv' he ↦ by linarith [pz_pos hu hu', pz_neg hv hv']
  rcases W_cases hw with rfl | rfl | ⟨n, hn, rfl | rfl⟩ <;>
    rcases W_cases hw' with rfl | rfl | ⟨n', hn', rfl | rfl⟩
  all_goals try first
    | exact Or.inl rfl
    | exact absurd h (sgn hw hw' one_pos neg_one_lt_zero)
    | exact absurd h.symm (sgn hw' hw one_pos neg_one_lt_zero)
    | exact absurd h (sgn hw hw' (wP_pos _) neg_one_lt_zero)
    | exact absurd h (sgn hw hw' one_pos (wN_neg _))
    | exact absurd h (sgn hw hw' (wP_pos _) (wN_neg _))
    | exact absurd h.symm (sgn hw' hw (wP_pos _) neg_one_lt_zero)
    | exact absurd h.symm (sgn hw' hw one_pos (wN_neg _))
    | exact absurd h.symm (sgn hw' hw (wP_pos _) (wN_neg _))
  · rw [pz_one] at h; linarith [pz_wP_gt_one hn']
  · rw [pz_neg_one] at h; linarith [pz_wN_lt_neg_one hn']
  · rw [pz_one] at h; linarith [pz_wP_gt_one hn]
  · rw [pz_wP hn, pz_wP hn'] at h
    have h2 := nat_of_one_add_inv_eq h
    rcases (by omega : n = n' ∨ (n = 2 * (n / 2) + 1 ∧ n' = 2 * (n / 2) + 2) ∨
        (n = 2 * (n' / 2) + 2 ∧ n' = 2 * (n' / 2) + 1)) with h3 | ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl (by rw [h3])
    · exact Or.inr ⟨n / 2, Or.inl ⟨by rw [← h3], by rw [← h4]⟩⟩
    · exact Or.inr ⟨n' / 2, Or.inr (Or.inl ⟨by rw [← h3], by rw [← h4]⟩)⟩
  · rw [pz_neg_one] at h; linarith [pz_wN_lt_neg_one hn]
  · rw [pz_wN hn, pz_wN hn'] at h
    have h2 := nat_of_neg_one_sub_inv_eq h
    rcases (by omega : n = n' ∨ (n = 2 * (n / 2 - 1) + 2 ∧ n' = 2 * (n / 2 - 1) + 3) ∨
        (n = 2 * (n' / 2 - 1) + 3 ∧ n' = 2 * (n' / 2 - 1) + 2)) with h3 | ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact Or.inl (by rw [h3])
    · exact Or.inr ⟨n / 2 - 1, Or.inr (Or.inr (Or.inl ⟨by rw [← h3], by rw [← h4]⟩))⟩
    · exact Or.inr ⟨n' / 2 - 1, Or.inr (Or.inr (Or.inr ⟨by rw [← h3], by rw [← h4]⟩))⟩

/-! ### The booklet `Z` -/

/-- The map from the parameter space onto Sobolewski's chainable booklet:
`Gz (a, b, w) = (a, b, (1 - a/2) pz w, (a/2) qz w)`. -/
noncomputable def Gz (x : (ℝ × ℝ) × ℝ) : E4 :=
  (x.1.1, x.1.2, (1 - x.1.1 / 2) * pz x.2, (x.1.1 / 2) * qz x.2)

/-- Sobolewski's chainable booklet, as a subset of `ℝ⁴`. -/
noncomputable def Zset : Set E4 := Gz '' Kset

/-- Sobolewski's chainable booklet, as a type (with the sup metric of `ℝ⁴`). -/
abbrev ZSpace : Type := ↥Zset

/-- The booklet map is continuous. -/
theorem continuous_Gz : Continuous Gz := by
  unfold Gz
  have := continuous_pz
  have := continuous_qz
  fun_prop

/-- The fibres of the booklet map on the parameter space: two parameters have the same image
iff they are equal, or they lie over the same point of the segment `a = 0` on pages with the
same `pz`, or over the same point of the segment `a = 2` on pages with the same `qz`. -/
theorem Gz_eq_iff {x y : (ℝ × ℝ) × ℝ} (hx : x ∈ Kset) (hy : y ∈ Kset) :
    Gz x = Gz y ↔ x = y ∨ (x.1 = y.1 ∧ x.1.1 = 0 ∧ pz x.2 = pz y.2) ∨
      (x.1 = y.1 ∧ x.1.1 = 2 ∧ qz x.2 = qz y.2) := by
  obtain ⟨⟨a, b⟩, w⟩ := x
  obtain ⟨⟨a', b'⟩, w'⟩ := y
  simp only [Gz, Prod.mk.injEq]
  constructor
  · rintro ⟨rfl, rfl, hc, hd⟩
    by_cases h0 : a = 0
    · subst h0; right; left; simpa using hc
    by_cases h2 : a = 2
    · subst h2; right; right; simpa using hd
    left
    have ha := hx.1.1
    have hc' : pz w = pz w' :=
      mul_left_cancel₀ (by intro h; apply h2; linarith) hc
    have hd' : qz w = qz w' := mul_left_cancel₀ (by intro h; apply h0; linarith) hd
    exact ⟨⟨rfl, rfl⟩, eq_of_pz_eq_of_qz_eq hx.2 hy.2 hc' hd'⟩
  · rintro (⟨⟨rfl, rfl⟩, rfl⟩ | ⟨⟨rfl, rfl⟩, rfl, hp⟩ | ⟨⟨rfl, rfl⟩, rfl, hq⟩)
    · exact ⟨rfl, rfl, rfl, rfl⟩
    · exact ⟨rfl, rfl, by rw [hp], by simp⟩
    · exact ⟨rfl, rfl, by simp, by rw [hq]⟩

/-- The booklet map, as a map from the parameter space onto `Z`. -/
noncomputable def GzK (x : Kset) : ZSpace := ⟨Gz x, mem_image_of_mem Gz x.property⟩

/-- The booklet map `Kset → Z` is continuous. -/
theorem continuous_GzK : Continuous GzK :=
  (continuous_Gz.comp continuous_subtypeVal).subtype_mk _

/-- The booklet map `Kset → Z` is surjective. -/
theorem surjective_GzK : Function.Surjective GzK := by
  rintro ⟨z, x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, rfl⟩

/-- The parameter space is compact. -/
instance : CompactSpace Kset := isCompact_iff_compactSpace.1 isCompact_Kset

/-- The booklet is compact. -/
theorem isCompact_Zset : IsCompact Zset := isCompact_Kset.image continuous_Gz

/-- The booklet is compact. -/
instance : CompactSpace ZSpace := isCompact_iff_compactSpace.1 isCompact_Zset

/-- The booklet map `Kset → Z` is a quotient map. -/
theorem isQuotientMap_GzK : Topology.IsQuotientMap GzK :=
  .of_surjective_continuous surjective_GzK continuous_GzK

/-- Points of the left limit segment belong to the double `sin (1/x)`-curve. -/
theorem mem_Sset_zero {b : ℝ} (hb : b ∈ Icc (-1 : ℝ) 1) : ((0 : ℝ), b) ∈ Sset :=
  ⟨⟨le_rfl, by norm_num⟩, hb, fun h ↦ (lt_irrefl _ h.1).elim⟩

/-- Points of the right limit segment belong to the double `sin (1/x)`-curve. -/
theorem mem_Sset_two {b : ℝ} (hb : b ∈ Icc (-1 : ℝ) 1) : ((2 : ℝ), b) ∈ Sset :=
  ⟨⟨by norm_num, le_rfl⟩, hb, fun h ↦ (lt_irrefl _ h.2).elim⟩

/-- The booklet has at least two points. -/
instance : Nontrivial ZSpace := by
  refine ⟨⟨GzK ⟨((0, -1), 1), mem_Sset_zero (by norm_num), one_mem_W⟩,
    GzK ⟨((0, 1), 1), mem_Sset_zero (by norm_num), one_mem_W⟩, fun h ↦ ?_⟩⟩
  have := congrArg (fun z : ZSpace ↦ z.val.2.1) h
  simp [GzK, Gz] at this
  linarith

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
