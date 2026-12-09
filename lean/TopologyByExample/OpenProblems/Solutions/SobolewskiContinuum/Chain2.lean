/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Chain1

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
    simp
  · exfalso; split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · split_ifs at h <;> omega
  · exfalso; split_ifs at h <;> omega
  · obtain rfl : n = n' := by split_ifs at h <;> omega
    simp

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
    simp [qz, abs_wP, abs_wN]
  · obtain rfl : n = n' := by split_ifs at h he <;> omega
    simp [qz, abs_wP, abs_wN]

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
    simp [pz_wP_pair]
  · obtain ⟨i, rfl, rfl⟩ : ∃ i, n = 2 * i + 2 ∧ n' = 2 * i + 3 := by
      split_ifs at h ho <;> first | (exfalso; omega) | exact ⟨n / 2 - 1, by omega, by omega⟩
    simp [pz_wN_pair]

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
