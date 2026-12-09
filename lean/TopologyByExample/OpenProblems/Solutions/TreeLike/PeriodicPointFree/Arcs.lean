/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.LocallyConstant.Basic
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Defs

/-!
# Arcs through the threads with coordinate `0` equal to `1 / 2`

On the unit interval the fold `gfold n` is affine on each lap `[m / n, (m + 1) / n]`, increasing
for `m` even and decreasing for `m` odd; `lapPoint n m s` is the point of the lap `m` at which it
takes the value `s`. A thread `a` of the base with coordinate `0` equal to `1 / 2` has every
coordinate at the centre of a lap of the composite fold (`coord_eq_lapPoint`). Moving every
coordinate along its lap gives the arc map `arc s a`: a thread with coordinate `0` equal to `s`,
continuous in `(s, a)`, with `arc (1 / 2) a = a`. Its ends are `eEnd a` (coordinate `0` equal to
`0`) and `dEnd a`.

The doubling fold `gmap` sends each half of such an arc onto another arc
(`gmap_arc_of_le`, `gmap_arc_of_ge`), through the threads `gm a` and `gp a`. The arc through `a`
meets the endpoint `e` only at its end `eEnd a`, and only for `a = a0` (`arc_eq_e_iff`); arcs
through distinct threads are disjoint away from their ends (`arc_inj_of_pos_of_lt_one`).

Finally, for a thread `y ≠ e`, `i0 y` is the first level with an interior coordinate. Two distinct
threads `a ≠ a'` with the same end `eEnd a = eEnd a'` lie on opposite sides of it at that level
(`side_ne`), so the end and the side determine the thread; the level and the side are locally
constant away from `a0`, and the level tends to infinity at `a0` (`eventually_le_i0`).

This follows the arcs of P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §§2-3, here with bonds of varying degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic on laps -/

private theorem fold_add_two_mul_int (y : ℝ) (k : ℤ) : fold (y + 2 * k) = fold y := by
  apply fold_eq_of_cos_eq
  rw [show π * (y + 2 * k) = π * y + k * (2 * π) by ring, cos_add_int_mul_two_pi]

private theorem fold_neg_arcs (y : ℝ) : fold (-y) = fold y := by
  apply fold_eq_of_cos_eq
  rw [mul_neg, cos_neg]

/-- On the interval `[k, k + 1]` the fold is affine: increasing for `k` even, decreasing for `k`
odd. -/
theorem fold_eq_of_mem_Icc (k : ℕ) {y : ℝ} (h1 : (k : ℝ) ≤ y) (h2 : y ≤ k + 1) :
    fold y = 1 / 2 + (-1) ^ k * (y - k - 1 / 2) := by
  rcases Nat.even_or_odd k with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · rw [Even.neg_one_pow ⟨j, rfl⟩]
    have h := fold_add_two_mul_int (y - 2 * j) j
    rw [show y - 2 * (j : ℝ) + 2 * ((j : ℤ) : ℝ) = y by push_cast; ring] at h
    push_cast at h1 h2 ⊢
    rw [h, fold_of_mem ⟨by linarith, by linarith⟩]
    ring
  · rw [Odd.neg_one_pow ⟨j, rfl⟩]
    have h := fold_add_two_mul_int (-y) (j + 1)
    rw [fold_neg_arcs] at h
    push_cast at h1 h2 h ⊢
    rw [← h, fold_of_mem ⟨by linarith, by linarith⟩]
    ring

private theorem neg_one_pow_sq_arcs (m : ℕ) : ((-1 : ℝ) ^ m) ^ 2 = 1 := by
  rw [← pow_mul, mul_comm, pow_mul]
  norm_num

/-- The point of the lap `[m / n, (m + 1) / n]` at which the fold of degree `n` takes the value
`s`. -/
def lapPoint (n m : ℕ) (s : ℝ) : ℝ := (m + 1 / 2 + (-1) ^ m * (s - 1 / 2)) / n

/-- The defining formula of `lapPoint`, multiplied out. -/
theorem mul_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) (s : ℝ) :
    (n : ℝ) * lapPoint n m s = m + 1 / 2 + (-1) ^ m * (s - 1 / 2) := by
  rw [lapPoint, mul_div_cancel₀]
  exact_mod_cast hn.ne'

/-- `lapPoint n m s` lies in the lap `[m / n, (m + 1) / n]`. -/
theorem lapPoint_bounds {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (hs : s ∈ unitInterval) :
    (m : ℝ) ≤ n * lapPoint n m s ∧ (n : ℝ) * lapPoint n m s ≤ m + 1 := by
  rw [mul_lapPoint hn]
  rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> constructor <;> linarith [hs.1, hs.2]

/-- For `0 < s < 1`, `lapPoint n m s` lies in the interior of the lap `[m / n, (m + 1) / n]`. -/
theorem lapPoint_bounds_strict {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    (m : ℝ) < n * lapPoint n m s ∧ (n : ℝ) * lapPoint n m s < m + 1 := by
  rw [mul_lapPoint hn]
  rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> constructor <;> linarith

/-- `lapPoint n m s` lies in the unit interval when `m < n`. -/
theorem lapPoint_mem_unitInterval {n m : ℕ} (hn : 0 < n) (hm : m < n) {s : ℝ}
    (hs : s ∈ unitInterval) : lapPoint n m s ∈ unitInterval := by
  have hb := lapPoint_bounds hn m hs
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hm' : (m : ℝ) + 1 ≤ n := by exact_mod_cast hm
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  constructor
  · exact le_of_mul_le_mul_left (by rw [mul_zero]; linarith) hn'
  · exact le_of_mul_le_mul_left (by rw [mul_one]; linarith) hn'

/-- The fold of degree `n` sends `lapPoint n m s` to `s`. -/
theorem fold_mul_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (hs : s ∈ unitInterval) :
    fold (n * lapPoint n m s) = s := by
  have hb := lapPoint_bounds hn m hs
  rw [fold_eq_of_mem_Icc m hb.1 hb.2, mul_lapPoint hn]
  linear_combination (s - 1 / 2) * neg_one_pow_sq_arcs m

/-- The fold of degree `n` is injective on each lap: a point of the lap `m` at which it takes the
value `s` is `lapPoint n m s`. -/
theorem eq_lapPoint {n m : ℕ} (hn : 0 < n) {t s : ℝ} (h1 : (m : ℝ) ≤ n * t)
    (h2 : (n : ℝ) * t ≤ m + 1) (h : fold (n * t) = s) : t = lapPoint n m s := by
  rw [fold_eq_of_mem_Icc m h1 h2] at h
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [lapPoint, eq_div_iff hn']
  linear_combination (-1) ^ m * h - (n * t - m - 1 / 2) * neg_one_pow_sq_arcs m

/-- Points of the interiors of two laps with the same fold value lie in the same lap. -/
theorem lapPoint_inj {n m m' : ℕ} (hn : 0 < n) {s : ℝ} (h0 : 0 < s) (h1 : s < 1)
    (h : lapPoint n m s = lapPoint n m' s) : m = m' := by
  have hb := lapPoint_bounds_strict hn m h0 h1
  have hb' := lapPoint_bounds_strict hn m' h0 h1
  rw [h] at hb
  have e1 : (m : ℝ) < m' + 1 := hb.1.trans hb'.2
  have e2 : (m' : ℝ) < m + 1 := hb'.1.trans hb.2
  have e1' : m < m' + 1 := by exact_mod_cast e1
  have e2' : m' < m + 1 := by exact_mod_cast e2
  omega

/-- Lap centres determine their laps. -/
theorem lapPoint_half_inj {n m m' : ℕ} (hn : 0 < n)
    (h : lapPoint n m (1 / 2) = lapPoint n m' (1 / 2)) : m = m' :=
  lapPoint_inj hn (by norm_num) (by norm_num) h

/-- The fold maps each lap of degree `n` (of any index) affinely onto a lap of index below `n`. -/
theorem exists_fold_lapPoint {n : ℕ} (hn : 0 < n) (M : ℕ) :
    ∃ m < n, ∀ s ∈ unitInterval, fold (lapPoint n M s) = lapPoint n m s := by
  obtain ⟨k, r, hr, rfl⟩ : ∃ k r, r < n ∧ M = n * k + r :=
    ⟨M / n, M % n, Nat.mod_lt _ hn, (Nat.div_add_mod M n).symm⟩
  obtain ⟨c, rfl⟩ : ∃ c, n = r + 1 + c := ⟨n - (r + 1), by omega⟩
  have hn' : (0 : ℝ) < r + 1 + c := by positivity
  have hsplit : ∀ s, lapPoint (r + 1 + c) ((r + 1 + c) * k + r) s =
      (k : ℝ) + (r + 1 / 2 + (-1) ^ ((r + 1 + c) * k + r) * (s - 1 / 2)) / (r + 1 + c) := by
    intro s
    simp only [lapPoint]
    push_cast
    field_simp
    ring
  have hu : ∀ (ε : ℝ), (ε = 1 ∨ ε = -1) → ∀ s ∈ unitInterval,
      (0 : ℝ) ≤ (r + 1 / 2 + ε * (s - 1 / 2)) / (r + 1 + c) ∧
      (r + 1 / 2 + ε * (s - 1 / 2)) / (r + 1 + c) ≤ 1 := by
    intro ε hε s hs
    have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
    have hc0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    constructor
    · apply div_nonneg _ hn'.le
      rcases hε with rfl | rfl <;> linarith [hs.1, hs.2]
    · rw [div_le_one hn']
      rcases hε with rfl | rfl <;> linarith [hs.1, hs.2]
  rcases Nat.even_or_odd k with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · refine ⟨r, by omega, fun s hs ↦ ?_⟩
    have hpow : (-1 : ℝ) ^ ((r + 1 + c) * (j + j) + r) = (-1) ^ r := by
      rw [pow_add, show (r + 1 + c) * (j + j) = 2 * ((r + 1 + c) * j) by ring, pow_mul]
      norm_num
    rw [hsplit, hpow]
    obtain ⟨u0, u1⟩ := hu _ (neg_one_pow_eq_or ℝ r) s hs
    rw [fold_eq_of_mem_Icc (j + j) (by linarith) (by push_cast; linarith),
      Even.neg_one_pow ⟨j, rfl⟩, lapPoint]
    push_cast
    ring
  · refine ⟨c, by omega, fun s hs ↦ ?_⟩
    have hpow : (-1 : ℝ) ^ ((r + 1 + c) * (2 * j + 1) + r) = -(-1) ^ c := by
      rw [show (r + 1 + c) * (2 * j + 1) + r = 2 * ((r + 1 + c) * j + r) + 1 + c by ring,
        pow_add, pow_add, pow_mul]
      norm_num
    rw [hsplit, hpow]
    have hε : -(-1 : ℝ) ^ c = 1 ∨ -(-1 : ℝ) ^ c = -1 := by
      rcases neg_one_pow_eq_or ℝ c with h | h <;> rw [h] <;> norm_num
    obtain ⟨u0, u1⟩ := hu _ hε s hs
    rw [fold_eq_of_mem_Icc (2 * j + 1) (by push_cast; linarith) (by push_cast; linarith),
      Odd.neg_one_pow ⟨j, rfl⟩, lapPoint]
    push_cast
    field_simp
    ring

/-- Doubling sends the left half of a lap onto a lap (of twice the degree, written over the same
denominator). -/
theorem exists_two_mul_lapPoint_left (n m : ℕ) :
    ∃ M, ∀ s, 2 * lapPoint n m s = lapPoint n M (2 * s) := by
  rcases Nat.even_or_odd m with hm | hm
  · refine ⟨2 * m, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (even_two_mul m).neg_one_pow]
    push_cast
    ring
  · refine ⟨2 * m + 1, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (odd_two_mul_add_one m).neg_one_pow]
    push_cast
    ring

/-- Doubling sends the right half of a lap onto a lap, reversing it. -/
theorem exists_two_mul_lapPoint_right (n m : ℕ) :
    ∃ M, ∀ s, 2 * lapPoint n m s = lapPoint n M (2 - 2 * s) := by
  rcases Nat.even_or_odd m with hm | hm
  · refine ⟨2 * m + 1, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (odd_two_mul_add_one m).neg_one_pow]
    push_cast
    ring
  · refine ⟨2 * m, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (even_two_mul m).neg_one_pow]
    push_cast
    ring

/-- The doubling fold maps the left half of each lap of degree `n` affinely onto a lap. -/
theorem exists_fold_two_mul_lapPoint_left {n : ℕ} (hn : 0 < n) (m : ℕ) :
    ∃ m' < n, ∀ s : ℝ, 0 ≤ s → s ≤ 1 / 2 → fold (2 * lapPoint n m s) = lapPoint n m' (2 * s) := by
  obtain ⟨M, hM⟩ := exists_two_mul_lapPoint_left n m
  obtain ⟨m', hm', h⟩ := exists_fold_lapPoint hn M
  exact ⟨m', hm', fun s h0 h1 ↦ by rw [hM, h _ ⟨by linarith, by linarith⟩]⟩

/-- The doubling fold maps the right half of each lap of degree `n` affinely onto a lap. -/
theorem exists_fold_two_mul_lapPoint_right {n : ℕ} (hn : 0 < n) (m : ℕ) :
    ∃ m' < n, ∀ s : ℝ, 1 / 2 ≤ s → s ≤ 1 →
      fold (2 * lapPoint n m s) = lapPoint n m' (2 - 2 * s) := by
  obtain ⟨M, hM⟩ := exists_two_mul_lapPoint_right n m
  obtain ⟨m', hm', h⟩ := exists_fold_lapPoint hn M
  exact ⟨m', hm', fun s h0 h1 ↦ by rw [hM, h _ ⟨by linarith, by linarith⟩]⟩

/-! ### Lap centres -/

/-- The total degrees are positive. -/
theorem N_pos_arcs (i : ℕ) : 0 < N i := by
  induction i with
  | zero => simp [N]
  | succ i ih => exact Nat.mul_pos ih (primorial_pos _)

/-- The bond degrees are even. -/
theorem two_dvd_deg (i : ℕ) : 2 ∣ deg i := by
  have := primorial_dvd_primorial (show 2 ≤ i + 3 by omega)
  rwa [primorial_two] at this

private theorem deg_mul_lapPoint (i M : ℕ) (s : ℝ) :
    (deg i : ℝ) * lapPoint (N (i + 1)) M s = lapPoint (N i) M s := by
  have h1 : (deg i : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
  have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  simp only [lapPoint, N, Nat.cast_mul]
  field_simp

/-- The lap index of the `i`-th coordinate of a thread, for the composite fold of degree `N i`. -/
def lapIdx (x : Base) (i : ℕ) : ℕ := ⌊(N i : ℝ) * (x.val i : ℝ)⌋₊

/-- Every coordinate of a thread in `A` is the centre of its lap. -/
theorem coord_eq_lapPoint {a : Base} (ha : a ∈ A) (i : ℕ) :
    (a.val i : ℝ) = lapPoint (N i) (lapIdx a i) (1 / 2) := by
  have h0 := congrArg Subtype.val (coord_zero_eq_gfold a i)
  rw [coe_gfold] at h0
  have hA : (a.val 0 : ℝ) = 1 / 2 := ha
  have hy0 : 0 ≤ (N i : ℝ) * (a.val i : ℝ) :=
    mul_nonneg (Nat.cast_nonneg _) (a.val i).property.1
  have h1 := Nat.floor_le hy0
  have h2 := Nat.lt_floor_add_one ((N i : ℝ) * (a.val i : ℝ))
  exact eq_lapPoint (N_pos_arcs i) h1 h2.le (by rw [← h0, hA])

/-- The `i`-th coordinate of a thread in `A`, multiplied by `N i`, is a half-integer. -/
theorem mul_coord_of_mem_A {a : Base} (ha : a ∈ A) (i : ℕ) :
    (N i : ℝ) * (a.val i : ℝ) = lapIdx a i + 1 / 2 := by
  rw [coord_eq_lapPoint ha i, mul_lapPoint (N_pos_arcs i)]
  ring

/-- The lap index of a coordinate of a thread in `A` is below the degree. -/
theorem lapIdx_lt {a : Base} (ha : a ∈ A) (i : ℕ) : lapIdx a i < N i := by
  have h := mul_coord_of_mem_A ha i
  have h1 : (N i : ℝ) * (a.val i : ℝ) ≤ N i :=
    mul_le_of_le_one_right (Nat.cast_nonneg _) (a.val i).property.2
  have : (lapIdx a i : ℝ) < N i := by linarith
  exact_mod_cast this

/-! ### The arc map -/

/-- The coordinate formula of the arc map: move `x` by `(s - 1 / 2) / n` in the direction in which
the fold of degree `n` increases at `x`. -/
def arcCoord (n : ℕ) (x s : ℝ) : ℝ := x + sin (π * n * x) * (s - 1 / 2) / n

/-- At a lap centre, the arc coordinate is `lapPoint`. -/
theorem arcCoord_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) (s : ℝ) :
    arcCoord n (lapPoint n m (1 / 2)) s = lapPoint n m s := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hsin : sin (π * n * lapPoint n m (1 / 2)) = (-1) ^ m := by
    rw [mul_assoc, mul_lapPoint hn, sub_self, mul_zero, add_zero,
      show π * (m + 1 / 2) = π / 2 + m * π by ring, sin_add_nat_mul_pi, sin_pi_div_two, mul_one]
  rw [arcCoord, hsin, lapPoint, lapPoint]
  field_simp
  ring

private theorem arcCoord_eq (a : A) (s : ℝ) (i : ℕ) :
    arcCoord (N i) ((a : Base).val i) s = lapPoint (N i) (lapIdx a i) s := by
  rw [coord_eq_lapPoint a.property i, arcCoord_lapPoint (N_pos_arcs i)]

private theorem arc_compat (s : unitInterval) (a : A) (i : ℕ) :
    fold (deg i * lapPoint (N (i + 1)) (lapIdx a (i + 1)) s) =
      lapPoint (N i) (lapIdx a i) s := by
  rw [deg_mul_lapPoint]
  obtain ⟨m', -, h⟩ := exists_fold_lapPoint (N_pos_arcs i) (lapIdx a (i + 1))
  rw [h s s.property]
  congr 1
  have ha := congrArg Subtype.val ((a : Base).property i)
  simp only [bond, coe_gfold] at ha
  rw [coord_eq_lapPoint a.property (i + 1), deg_mul_lapPoint,
    h _ ⟨by norm_num, by norm_num⟩, coord_eq_lapPoint a.property i] at ha
  exact lapPoint_half_inj (N_pos_arcs i) ha

/-- The arc map: the thread whose `i`-th coordinate is the point of the lap of `a_i` at which the
composite fold takes the value `s`. -/
def arc (s : unitInterval) (a : A) : Base :=
  ⟨fun i ↦ ⟨arcCoord (N i) ((a : Base).val i) s, by
      rw [arcCoord_eq]
      exact lapPoint_mem_unitInterval (N_pos_arcs i) (lapIdx_lt a.property i) s.property⟩,
    fun i ↦ Subtype.ext (by
      simp only [bond, coe_gfold]
      rw [arcCoord_eq, arcCoord_eq]
      exact arc_compat s a i)⟩

/-- The coordinates of the arc map. -/
theorem arc_coord (s : unitInterval) (a : A) (i : ℕ) :
    ((arc s a).val i : ℝ) = lapPoint (N i) (lapIdx a i) s :=
  arcCoord_eq a s i

/-- The arc map is jointly continuous. -/
theorem continuous_arc : Continuous fun p : unitInterval × A ↦ arc p.1 p.2 := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  apply Continuous.subtype_mk
  have hx : Continuous fun p : unitInterval × A ↦ (((p.2 : Base).val i : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply i).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))
  have hs : Continuous fun p : unitInterval × A ↦ ((p.1 : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp continuous_fst
  unfold arcCoord
  fun_prop

/-- Coordinate `0` of `arc s a` is `s`. -/
theorem arc_coord_zero (s : unitInterval) (a : A) : ((arc s a).val 0 : ℝ) = s := by
  rw [arc_coord]
  have h := lapIdx_lt a.property 0
  simp only [N, Nat.lt_one_iff] at h
  rw [h, lapPoint]
  simp [N]

/-- The arc map depends only on the real value of the parameter. -/
theorem arc_congr {s s' : unitInterval} (h : (s : ℝ) = s') (a : A) : arc s a = arc s' a := by
  rw [Subtype.ext h]

/-- The point `1 / 2` of the unit interval. -/
def halfU : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The point `1 / 4` of the unit interval. -/
def quarterU : unitInterval := ⟨1 / 4, by constructor <;> norm_num⟩

/-- The point `3 / 4` of the unit interval. -/
def threeQuarterU : unitInterval := ⟨3 / 4, by constructor <;> norm_num⟩

@[simp] theorem coe_halfU : (halfU : ℝ) = 1 / 2 := rfl
@[simp] theorem coe_quarterU : (quarterU : ℝ) = 1 / 4 := rfl
@[simp] theorem coe_threeQuarterU : (threeQuarterU : ℝ) = 3 / 4 := rfl

/-- The arc through `a` passes through `a` at the parameter `1 / 2`. -/
theorem arc_half (a : A) : arc halfU a = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [arc_coord, coe_halfU, ← coord_eq_lapPoint a.property i]

/-- The end of the arc at the parameter `0`. -/
def eEnd (a : A) : Base := arc 0 a

/-- The end of the arc at the parameter `1`. -/
def dEnd (a : A) : Base := arc 1 a

/-- The end `eEnd a` lies in `E`. -/
theorem eEnd_mem_E (a : A) : eEnd a ∈ E := by
  change ((arc 0 a).val 0 : ℝ) = 0
  rw [arc_coord_zero]
  rfl

/-- The end map `eEnd` is continuous. -/
theorem continuous_eEnd : Continuous eEnd :=
  continuous_arc.comp (continuous_const.prodMk continuous_id)

/-- The end map `dEnd` is continuous. -/
theorem continuous_dEnd : Continuous dEnd :=
  continuous_arc.comp (continuous_const.prodMk continuous_id)

/-- The doubling fold of the arc at `1 / 4` lies in `A`. -/
theorem gmap_arc_quarter_mem_A (a : A) : gmap (arc quarterU a) ∈ A := by
  change (((gmap (arc quarterU a)).val 0 : unitInterval) : ℝ) = 1 / 2
  rw [gmap_apply, coe_gfold, arc_coord_zero, coe_quarterU,
    fold_of_mem ⟨by norm_num, by norm_num⟩]
  norm_num

/-- The doubling fold of the arc at `3 / 4` lies in `A`. -/
theorem gmap_arc_threeQuarter_mem_A (a : A) : gmap (arc threeQuarterU a) ∈ A := by
  change (((gmap (arc threeQuarterU a)).val 0 : unitInterval) : ℝ) = 1 / 2
  rw [gmap_apply, coe_gfold, arc_coord_zero, coe_threeQuarterU,
    fold_eq_of_mem_Icc 1 (by norm_num) (by norm_num)]
  norm_num

/-- The image under the doubling fold of the point of the arc at `1 / 4`. -/
def gm (a : A) : A := ⟨gmap (arc quarterU a), gmap_arc_quarter_mem_A a⟩

/-- The image under the doubling fold of the point of the arc at `3 / 4`. -/
def gp (a : A) : A := ⟨gmap (arc threeQuarterU a), gmap_arc_threeQuarter_mem_A a⟩

/-- `gm` is continuous. -/
theorem continuous_gm : Continuous gm :=
  (gmap.continuous.comp (continuous_arc.comp (continuous_const.prodMk continuous_id))).subtype_mk _

/-- `gp` is continuous. -/
theorem continuous_gp : Continuous gp :=
  (gmap.continuous.comp (continuous_arc.comp (continuous_const.prodMk continuous_id))).subtype_mk _

/-- Doubling a parameter of the left half stays in the unit interval. -/
theorem two_mul_mem_of_le (s : unitInterval) (hs : (s : ℝ) ≤ 1 / 2) :
    2 * (s : ℝ) ∈ unitInterval :=
  ⟨by linarith [s.property.1], by linarith⟩

/-- Reflecting and doubling a parameter of the right half stays in the unit interval. -/
theorem two_sub_two_mul_mem_of_ge (s : unitInterval) (hs : 1 / 2 ≤ (s : ℝ)) :
    2 - 2 * (s : ℝ) ∈ unitInterval :=
  ⟨by linarith [s.property.2], by linarith⟩

/-- The doubling fold maps the left half of the arc through `a` onto the arc through `gm a`
(Minc's Proposition 3.1). -/
theorem gmap_arc_of_le (a : A) {s : unitInterval} (hs : (s : ℝ) ≤ 1 / 2) :
    gmap (arc s a) = arc ⟨2 * s, two_mul_mem_of_le s hs⟩ (gm a) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, arc_coord]
  obtain ⟨m', -, h⟩ := exists_fold_two_mul_lapPoint_left (N_pos_arcs i) (lapIdx a i)
  have hg : (((gm a : Base).val i : unitInterval) : ℝ) = lapPoint (N i) m' (1 / 2) := by
    change (((gmap (arc quarterU a)).val i : unitInterval) : ℝ) = _
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, coe_quarterU,
      h _ (by norm_num) (by norm_num)]
    norm_num
  rw [coord_eq_lapPoint (gm a).property i] at hg
  rw [h _ s.property.1 hs, lapPoint_half_inj (N_pos_arcs i) hg]

/-- The doubling fold maps the right half of the arc through `a` onto the arc through `gp a`,
reversing it (Minc's Proposition 3.1). -/
theorem gmap_arc_of_ge (a : A) {s : unitInterval} (hs : 1 / 2 ≤ (s : ℝ)) :
    gmap (arc s a) = arc ⟨2 - 2 * s, two_sub_two_mul_mem_of_ge s hs⟩ (gp a) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, arc_coord]
  obtain ⟨m', -, h⟩ := exists_fold_two_mul_lapPoint_right (N_pos_arcs i) (lapIdx a i)
  have hg : (((gp a : Base).val i : unitInterval) : ℝ) = lapPoint (N i) m' (1 / 2) := by
    change (((gmap (arc threeQuarterU a)).val i : unitInterval) : ℝ) = _
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, coe_threeQuarterU,
      h _ (by norm_num) (by norm_num)]
    norm_num
  rw [coord_eq_lapPoint (gp a).property i] at hg
  rw [h _ hs s.property.2, lapPoint_half_inj (N_pos_arcs i) hg]

/-- The doubling fold maps the end `eEnd a` to `eEnd (gm a)`. -/
theorem eEnd_gm (a : A) : eEnd (gm a) = gmap (eEnd a) := by
  rw [eEnd, eEnd, gmap_arc_of_le a (by simp)]
  exact arc_congr (by simp) _

/-- The doubling fold maps the end `dEnd a` to `eEnd (gp a)`. -/
theorem eEnd_gp (a : A) : eEnd (gp a) = gmap (dEnd a) := by
  rw [eEnd, dEnd, gmap_arc_of_ge a (by simp; norm_num)]
  exact arc_congr (by simp) _

/-- The doubling fold maps `a` to `dEnd (gm a)`. -/
theorem dEnd_gm (a : A) : dEnd (gm a) = gmap a := by
  conv_rhs => rw [← arc_half a]
  rw [dEnd, gmap_arc_of_le a (by simp)]
  exact arc_congr (by simp) _

/-- The doubling fold maps `a` to `dEnd (gp a)`. -/
theorem dEnd_gp (a : A) : dEnd (gp a) = gmap a := by
  conv_rhs => rw [← arc_half a]
  rw [dEnd, gmap_arc_of_ge a (by simp)]
  exact arc_congr (by simp; norm_num) _

/-! ### The endpoint `e` and the thread `a0` -/

private theorem fold_natCast_of_two_dvd {k : ℕ} (hk : 2 ∣ k) : fold k = 0 := by
  obtain ⟨j, rfl⟩ := hk
  have h := fold_add_two_mul_int 0 j
  push_cast at h ⊢
  simpa [fold_zero] using h

/-- The centre `1 / (2 N i)` of the first lap lies in the unit interval. -/
theorem a0_mem (i : ℕ) : (1 / (2 * N i) : ℝ) ∈ unitInterval := by
  have : (1 : ℝ) ≤ N i := by exact_mod_cast N_pos_arcs i
  constructor
  · positivity
  · rw [div_le_one (by positivity)]
    linarith

/-- The thread whose `i`-th coordinate is `1 / (2 N i)`, the centre of the first lap. -/
def a0Base : Base :=
  ⟨fun i ↦ ⟨1 / (2 * N i), a0_mem i⟩, fun i ↦ Subtype.ext (by
    have h1 : (deg i : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
    have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
    simp only [bond, coe_gfold]
    rw [show (deg i : ℝ) * (1 / (2 * N (i + 1))) = 1 / (2 * N i) by
      simp only [N, Nat.cast_mul]; field_simp, fold_of_mem (a0_mem i)])⟩

/-- The coordinates of `a0Base`. -/
theorem a0Base_coord (i : ℕ) : (a0Base.val i : ℝ) = 1 / (2 * N i) := rfl

/-- The thread `a0Base` lies in `A`. -/
theorem a0Base_mem_A : a0Base ∈ A := by
  change (1 / (2 * N 0) : ℝ) = 1 / 2
  simp [N]

/-- The distinguished thread of `A`, whose arc ends at `e`. -/
def a0 : A := ⟨a0Base, a0Base_mem_A⟩

/-- A thread of `A` is `a0` exactly when all its lap indices vanish. -/
theorem eq_a0_iff (a : A) : a = a0 ↔ ∀ i, lapIdx a i = 0 := by
  constructor
  · rintro rfl i
    apply Nat.floor_eq_zero.mpr
    have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
    change (N i : ℝ) * (1 / (2 * N i)) < 1
    rw [show (N i : ℝ) * (1 / (2 * N i)) = 1 / 2 by field_simp]
    norm_num
  · intro h
    apply Subtype.ext
    apply Subtype.ext
    funext i
    apply Subtype.ext
    rw [coord_eq_lapPoint a.property i, h i]
    change lapPoint (N i) 0 (1 / 2) = 1 / (2 * N i)
    simp only [lapPoint, Nat.cast_zero, pow_zero]
    ring

/-- The lap indices of `a0` vanish. -/
theorem lapIdx_a0 (i : ℕ) : lapIdx a0 i = 0 := (eq_a0_iff a0).mp rfl i

/-- The coordinates of the end `eEnd a`. -/
theorem eEnd_coord (a : A) (i : ℕ) :
    ((eEnd a).val i : ℝ) = lapPoint (N i) (lapIdx a i) 0 :=
  arc_coord 0 a i

/-- The end of the arc through `a` is `e` exactly for `a = a0`. -/
theorem eEnd_eq_e_iff {a : A} : eEnd a = e ↔ a = a0 := by
  constructor
  · intro h
    rw [eq_a0_iff]
    intro i
    have h0 : lapPoint (N i) (lapIdx a i) 0 = 0 := by
      rw [← eEnd_coord, h]
      rfl
    have hm := mul_lapPoint (N_pos_arcs i) (lapIdx a i) 0
    rw [h0, mul_zero] at hm
    have hm0 : (0 : ℝ) ≤ lapIdx a i := Nat.cast_nonneg _
    have : (lapIdx a i : ℝ) = 0 := by
      rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h' | h' <;> rw [h'] at hm <;> linarith
    exact_mod_cast this
  · rintro rfl
    apply Subtype.ext
    funext i
    apply Subtype.ext
    rw [eEnd_coord, lapIdx_a0]
    change lapPoint (N i) 0 0 = 0
    simp [lapPoint]

/-- An end other than `e`. -/
theorem eEnd_ne_e {a : A} (ha : a ≠ a0) : eEnd a ≠ e := fun h ↦ ha (eEnd_eq_e_iff.mp h)

/-- The arc through `a` meets `e` only at its end `eEnd a`, and only for `a = a0`. -/
theorem arc_eq_e_iff {s : unitInterval} {a : A} : arc s a = e ↔ (s : ℝ) = 0 ∧ a = a0 := by
  constructor
  · intro h
    have hs : (s : ℝ) = 0 := by
      rw [← arc_coord_zero s a, h]
      rfl
    refine ⟨hs, eEnd_eq_e_iff.mp ?_⟩
    rw [eEnd, ← arc_congr (s := s) (s' := 0) (by simp [hs]) a, h]
  · rintro ⟨hs, rfl⟩
    rw [arc_congr (s' := 0) (by simp [hs])]
    exact eEnd_eq_e_iff.mpr rfl

/-- Away from their ends, arcs through distinct threads of `A` are disjoint. -/
theorem arc_inj_of_pos_of_lt_one {s : unitInterval} {a a' : A} (h0 : 0 < (s : ℝ))
    (h1 : (s : ℝ) < 1) (h : arc s a = arc s a') : a = a' := by
  apply Subtype.ext
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have h' := congrArg (fun x : Base ↦ ((x.val i : unitInterval) : ℝ)) h
  simp only [arc_coord] at h'
  rw [coord_eq_lapPoint a.property, coord_eq_lapPoint a'.property,
    lapPoint_inj (N_pos_arcs i) h0 h1 h']

private theorem arcs_eq_e_of_gmap {x : Base} (h : gmap x = e) : x = e := by
  have h01 : ∀ i, (x.val i : ℝ) = 0 ∨ (x.val i : ℝ) = 1 := by
    intro i
    have hi : fold (((2 : ℕ) : ℝ) * (x.val i : ℝ)) = 0 :=
      congrArg (fun y : Base ↦ ((y.val i : unitInterval) : ℝ)) h
    rw [Nat.cast_ofNat] at hi
    have hx := (x.val i).property
    by_cases hle : (x.val i : ℝ) ≤ 1 / 2
    · rw [fold_of_mem ⟨by linarith [hx.1], by linarith⟩] at hi
      left
      linarith
    · rw [fold_eq_of_mem_Icc 1 (by push_cast; linarith) (by push_cast; linarith [hx.2])] at hi
      right
      norm_num at hi
      linarith
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change (x.val i : ℝ) = 0
  have hx := congrArg Subtype.val (x.property i)
  simp only [bond, coe_gfold] at hx
  rw [← hx]
  rcases h01 (i + 1) with h' | h' <;> rw [h']
  · simp [fold_zero]
  · rw [mul_one]
    exact fold_natCast_of_two_dvd (two_dvd_deg i)

/-- The doubling fold fixes `e`. -/
theorem gmap_e : gmap e = e := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change fold (((2 : ℕ) : ℝ) * 0) = 0
  simp [fold_zero]

/-- The coordinate `0` of `dEnd a` is `1`. -/
theorem dEnd_coord_zero (a : A) : ((dEnd a).val 0 : ℝ) = 1 := by
  rw [dEnd, arc_coord_zero]
  rfl

/-- The thread `gp a` is never `a0`. -/
theorem gp_ne_a0 (a : A) : gp a ≠ a0 := by
  intro h
  have h1 := eEnd_gp a
  rw [h, eEnd_eq_e_iff.mpr rfl] at h1
  have h2 := dEnd_coord_zero a
  rw [arcs_eq_e_of_gmap h1.symm] at h2
  exact one_ne_zero h2.symm

/-- The thread `gm a` is `a0` exactly for `a = a0`. -/
theorem gm_eq_a0_iff {a : A} : gm a = a0 ↔ a = a0 := by
  rw [← eEnd_eq_e_iff, ← eEnd_eq_e_iff, eEnd_gm]
  constructor
  · exact arcs_eq_e_of_gmap
  · intro h
    rw [h, gmap_e]

/-! ### The first interior level and the side of a thread -/

/-- Lower coordinates are folds of higher ones. -/
theorem coord_eq_fold_succ (x : Base) (i : ℕ) :
    (x.val i : ℝ) = fold (deg i * (x.val (i + 1) : ℝ)) := by
  have hx := congrArg Subtype.val (x.property i)
  simp only [bond, coe_gfold] at hx
  exact hx.symm

private theorem coord_eq_zero_of_succ (x : Base) (i : ℕ)
    (h : (x.val (i + 1) : ℝ) = 0 ∨ (x.val (i + 1) : ℝ) = 1) : (x.val i : ℝ) = 0 := by
  rw [coord_eq_fold_succ]
  rcases h with h | h <;> rw [h]
  · simp [fold_zero]
  · rw [mul_one]
    exact fold_natCast_of_two_dvd (two_dvd_deg i)

private theorem coord_succ_mem_Ioo (x : Base) (i : ℕ) (h : (x.val i : ℝ) ≠ 0) :
    0 < (x.val (i + 1) : ℝ) ∧ (x.val (i + 1) : ℝ) < 1 :=
  ⟨lt_of_le_of_ne (x.val (i + 1)).property.1
      fun h0 ↦ h (coord_eq_zero_of_succ x i (Or.inl h0.symm)),
    lt_of_le_of_ne (x.val (i + 1)).property.2
      fun h1 ↦ h (coord_eq_zero_of_succ x i (Or.inr h1))⟩

/-- A thread other than `e` has a coordinate in the open unit interval. -/
theorem exists_coord_mem_Ioo {y : Base} (hy : y ≠ e) :
    ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 := by
  have : ∃ j, (y.val j : ℝ) ≠ 0 := by
    by_contra h
    simp only [not_exists, not_not] at h
    exact hy (Subtype.ext (funext fun j ↦ Subtype.ext (h j)))
  obtain ⟨j, hj⟩ := this
  exact ⟨j + 1, coord_succ_mem_Ioo y j hj⟩

open Classical in
/-- The first level at which the thread `y` has a coordinate in the open unit interval (`0` if
there is none, that is, for `y = e`). -/
def i0 (y : Base) : ℕ :=
  if h : ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 then Nat.find h else 0

/-- At the level `i0 y` the coordinate of `y ≠ e` is interior. -/
theorem i0_spec {y : Base} (hy : y ≠ e) :
    0 < (y.val (i0 y) : ℝ) ∧ (y.val (i0 y) : ℝ) < 1 := by
  have h := exists_coord_mem_Ioo hy
  simp only [i0, h, ↓reduceDIte]
  exact Nat.find_spec h

/-- `i0 y` is at most every level with an interior coordinate. -/
theorem i0_le {y : Base} {k : ℕ} (h : 0 < (y.val k : ℝ) ∧ (y.val k : ℝ) < 1) : i0 y ≤ k := by
  have h' : ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 := ⟨k, h⟩
  simp only [i0, h', ↓reduceDIte]
  exact Nat.find_min' _ h

/-- Below `i0 y` the coordinates of `y ≠ e` are not interior. -/
theorem le_i0_iff {y : Base} (hy : y ≠ e) (n : ℕ) :
    n ≤ i0 y ↔ ∀ k < n, ¬(0 < (y.val k : ℝ) ∧ (y.val k : ℝ) < 1) := by
  have h := exists_coord_mem_Ioo hy
  simp only [i0, h, ↓reduceDIte]
  exact Nat.le_find_iff h n

/-- From the level `i0 y` on, every coordinate of `y ≠ e` is interior. -/
theorem coord_mem_Ioo_of_i0_le {y : Base} (hy : y ≠ e) {j : ℕ} (hj : i0 y ≤ j) :
    0 < (y.val j : ℝ) ∧ (y.val j : ℝ) < 1 := by
  induction j, hj using Nat.le_induction with
  | base => exact i0_spec hy
  | succ k _ ih => exact coord_succ_mem_Ioo y k ih.1.ne'

/-- The level `i0` depends only on the coordinates up to it. -/
theorem i0_eq_of_coord_eq {y y' : Base} (hy : y ≠ e) (hy' : y' ≠ e)
    (h : ∀ k ≤ i0 y, (y.val k : ℝ) = y'.val k) : i0 y' = i0 y := by
  apply le_antisymm
  · apply i0_le
    rw [← h _ le_rfl]
    exact i0_spec hy
  · rw [le_i0_iff hy']
    intro k hk hP
    rw [← h k hk.le] at hP
    exact (le_i0_iff hy _).mp le_rfl k hk hP

/-- A thread of `A` lies at distance `1 / (2 N i)` from its end at level `i`, on the side given
by the parity of its lap. -/
theorem coord_sub_eEnd (a : A) (i : ℕ) :
    ((a : Base).val i : ℝ) - (eEnd a).val i = (-1) ^ (lapIdx a i) * (1 / (2 * N i)) := by
  have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  rw [coord_eq_lapPoint a.property, eEnd_coord]
  simp only [lapPoint]
  field_simp
  ring

/-- A thread of `A` lies at distance `1 / (2 N i)` from its end at level `i`. -/
theorem abs_coord_sub_eEnd (a : A) (i : ℕ) :
    |((a : Base).val i : ℝ) - (eEnd a).val i| = 1 / (2 * N i) := by
  rw [coord_sub_eEnd, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (by have := N_pos_arcs i; positivity)]

/-- The coordinates of an end, multiplied by the degree, are integers. -/
theorem exists_mul_eEnd_coord (a : A) (i : ℕ) : ∃ K : ℕ, (N i : ℝ) * (eEnd a).val i = K := by
  rw [eEnd_coord, mul_lapPoint (N_pos_arcs i)]
  rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h | h
  · exact ⟨lapIdx a i, by rw [h]; ring⟩
  · exact ⟨lapIdx a i + 1, by rw [h]; push_cast; ring⟩

/-- The fold has no turning point at a point `K / n` with value in the open unit interval: it is
not symmetric about it at distance `1 / (2 n)`. -/
private theorem fold_turn_ne {n K : ℕ} (hn : 0 < n) {c : ℝ} (hc : (n : ℝ) * c = K)
    (h0 : 0 < fold c) (h1 : fold c < 1) :
    fold (c + 1 / (2 * n)) ≠ fold (c - 1 / (2 * n)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hc0 : 0 ≤ c := by
    have : (0 : ℝ) ≤ n * c := by rw [hc]; exact Nat.cast_nonneg K
    exact nonneg_of_mul_nonneg_right (by linarith) hn'
  set k := ⌊c⌋₊ with hk
  have hk1 : (k : ℝ) ≤ c := Nat.floor_le hc0
  have hk2 : c < k + 1 := Nat.lt_floor_add_one c
  have hck : (k : ℝ) ≠ c := by
    intro hkc
    rw [fold_eq_of_mem_Icc k hk1 hk2.le, ← hkc] at h0 h1
    rcases neg_one_pow_eq_or ℝ k with h | h <;> rw [h] at h0 h1 <;> linarith
  have hlt : (k : ℝ) < c := lt_of_le_of_ne hk1 hck
  have e1 : n * k < K := by
    have : (n : ℝ) * k < K := by rw [← hc]; exact mul_lt_mul_of_pos_left hlt hn'
    exact_mod_cast this
  have e2 : K < n * (k + 1) := by
    have : (K : ℝ) < n * (k + 1) := by rw [← hc]; exact mul_lt_mul_of_pos_left hk2 hn'
    exact_mod_cast this
  have f1 : (n : ℝ) * k + 1 ≤ K := by exact_mod_cast e1
  have f2 : (K : ℝ) + 1 ≤ n * (k + 1) := by exact_mod_cast e2
  have hh : (n : ℝ) * (1 / (2 * n)) = 1 / 2 := by field_simp
  have b1 : (k : ℝ) ≤ c - 1 / (2 * n) := by
    apply le_of_mul_le_mul_left _ hn'
    rw [mul_sub, hh]
    linarith
  have b2 : c + 1 / (2 * n) ≤ k + 1 := by
    apply le_of_mul_le_mul_left _ hn'
    rw [mul_add, hh]
    linarith
  intro heq
  rw [fold_eq_of_mem_Icc k (by linarith [b1, show (0 : ℝ) < 1 / (2 * n) by positivity]) b2,
    fold_eq_of_mem_Icc k b1 (by linarith [b2, show (0 : ℝ) < 1 / (2 * n) by positivity])] at heq
  have hpos : (0 : ℝ) < 1 / (2 * n) := by positivity
  rcases neg_one_pow_eq_or ℝ k with h | h <;> rw [h] at heq <;> linarith

private theorem no_turn (j : ℕ) {Y : ℝ} {K : ℕ} (hK : (N (j + 1) : ℝ) * Y = K)
    (h0 : 0 < fold (deg j * Y)) (h1 : fold (deg j * Y) < 1) :
    fold (deg j * (Y + 1 / (2 * N (j + 1)))) ≠ fold (deg j * (Y - 1 / (2 * N (j + 1)))) := by
  have hd : (deg j : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have e1 : (deg j : ℝ) * (Y + 1 / (2 * N (j + 1))) = deg j * Y + 1 / (2 * N j) := by
    simp only [N, Nat.cast_mul]
    field_simp
  have e2 : (deg j : ℝ) * (Y - 1 / (2 * N (j + 1))) = deg j * Y - 1 / (2 * N j) := by
    simp only [N, Nat.cast_mul]
    field_simp
  rw [e1, e2]
  refine fold_turn_ne (N_pos_arcs j) (K := K) ?_ h0 h1
  rw [← hK]
  simp only [N, Nat.cast_mul]
  ring

private theorem coord_succ_eq_of_eEnd_eq {a a' : A} (h : eEnd a = eEnd a') {j : ℕ}
    (hy0 : 0 < ((eEnd a).val j : ℝ)) (hy1 : ((eEnd a).val j : ℝ) < 1)
    (hj : ((a : Base).val j : ℝ) = (a' : Base).val j) :
    ((a : Base).val (j + 1) : ℝ) = (a' : Base).val (j + 1) := by
  have d := coord_sub_eEnd a (j + 1)
  have d' := coord_sub_eEnd a' (j + 1)
  rw [← h] at d'
  obtain ⟨K, hK⟩ := exists_mul_eEnd_coord a (j + 1)
  rw [coord_eq_fold_succ (eEnd a)] at hy0 hy1
  rw [coord_eq_fold_succ, coord_eq_fold_succ (a' : Base)] at hj
  have key := no_turn j hK hy0 hy1
  rcases neg_one_pow_eq_or ℝ (lapIdx a (j + 1)) with h1 | h1 <;>
    rcases neg_one_pow_eq_or ℝ (lapIdx a' (j + 1)) with h2 | h2 <;>
    rw [h1] at d <;> rw [h2] at d'
  · linarith
  · exfalso
    apply key
    rw [show ((a : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) + 1 / (2 * N (j + 1)) by
        linarith,
      show ((a' : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) - 1 / (2 * N (j + 1)) by
        linarith] at hj
    exact hj
  · exfalso
    apply key
    rw [show ((a : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) - 1 / (2 * N (j + 1)) by
        linarith,
      show ((a' : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) + 1 / (2 * N (j + 1)) by
        linarith] at hj
    exact hj.symm
  · linarith

/-- If two distinct threads of `A` have the same end `y`, their coordinates differ at every level
from `i0 y` on (where they are the centres of the two laps adjacent to `y_i`, by
`abs_coord_sub_eEnd`). -/
theorem coord_ne_of_eEnd_eq {a a' : A} (h : eEnd a = eEnd a') (hne : a ≠ a') {i : ℕ}
    (hi : i0 (eEnd a) ≤ i) : (a : Base).val i ≠ (a' : Base).val i := by
  have hy : eEnd a ≠ e := by
    intro he
    apply hne
    have he' : eEnd a' = e := h ▸ he
    rw [eEnd_eq_e_iff.mp he, eEnd_eq_e_iff.mp he']
  intro heq
  have hall : ∀ k, i ≤ k → (a : Base).val k = (a' : Base).val k := by
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => exact heq
    | succ k hk ih =>
      have hP := coord_mem_Ioo_of_i0_le hy (hi.trans hk)
      exact Subtype.ext (coord_succ_eq_of_eEnd_eq h hP.1 hP.2 (congrArg Subtype.val ih))
  apply hne
  apply Subtype.ext
  apply Subtype.ext
  funext k
  rw [coord_eq_gfold_Nrel (a : Base) k i, coord_eq_gfold_Nrel (a' : Base) k i,
    hall (k + i) (by omega)]

/-- The side of `a` relative to its end `eEnd a`, at the level `i0 (eEnd a)`: `true` when the
coordinate of `a` lies above that of the end. -/
def side (a : A) : Bool :=
  decide (((eEnd a).val (i0 (eEnd a)) : ℝ) < ((a : Base).val (i0 (eEnd a)) : ℝ))

/-- The side is the parity of the lap index at the level `i0 (eEnd a)`. -/
theorem side_eq (a : A) : side a = decide (Even (lapIdx a (i0 (eEnd a)))) := by
  unfold side
  rw [decide_eq_decide]
  have hd := coord_sub_eEnd a (i0 (eEnd a))
  have hpos : (0 : ℝ) < 1 / (2 * N (i0 (eEnd a))) := by
    have := N_pos_arcs (i0 (eEnd a))
    positivity
  rcases Nat.even_or_odd (lapIdx a (i0 (eEnd a))) with he | ho
  · rw [he.neg_one_pow] at hd
    simp only [he, iff_true]
    linarith
  · rw [ho.neg_one_pow] at hd
    simp only [Nat.not_even_iff_odd.mpr ho, iff_false, not_lt]
    linarith

/-- Two distinct threads of `A` with the same end lie on opposite sides of it. -/
theorem side_ne {a a' : A} (_ha : a ≠ a0) (h : eEnd a = eEnd a') (hne : a ≠ a') :
    side a ≠ side a' := by
  intro hs
  rw [side_eq, side_eq, ← h, decide_eq_decide] at hs
  apply coord_ne_of_eEnd_eq h hne le_rfl
  apply Subtype.ext
  have d := coord_sub_eEnd a (i0 (eEnd a))
  have d' := coord_sub_eEnd a' (i0 (eEnd a))
  rw [← h] at d'
  have hpow : (-1 : ℝ) ^ (lapIdx a (i0 (eEnd a))) = (-1) ^ (lapIdx a' (i0 (eEnd a))) := by
    rcases Nat.even_or_odd (lapIdx a (i0 (eEnd a))) with he | ho
    · rw [he.neg_one_pow, (hs.mp he).neg_one_pow]
    · have ho' : Odd (lapIdx a' (i0 (eEnd a))) :=
        Nat.not_even_iff_odd.mp fun h' ↦ Nat.not_even_iff_odd.mpr ho (hs.mpr h')
      rw [ho.neg_one_pow, ho'.neg_one_pow]
  rw [hpow] at d
  linarith

/-- A thread of `A` other than `a0` is determined by its end and its side. -/
theorem eq_of_eEnd_eq_of_side_eq {a a' : A} (h : eEnd a = eEnd a') (hs : side a = side a')
    (ha : a ≠ a0) : a = a' := by
  by_contra hne
  exact side_ne ha h hne hs

/-- The lap index of a coordinate is locally constant on `A`. -/
theorem isLocallyConstant_lapIdx (i : ℕ) : IsLocallyConstant fun a : A ↦ lapIdx a i := by
  rw [IsLocallyConstant.iff_isOpen_fiber]
  intro m
  have hc : Continuous fun a : A ↦ (N i : ℝ) * ((a : Base).val i : ℝ) :=
    continuous_const.mul (continuous_subtypeVal.comp ((continuous_apply i).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)))
  convert (isOpen_Ioo (a := (m : ℝ)) (b := m + 1)).preimage hc using 1
  ext a
  simp only [mem_preimage, mem_singleton_iff, mem_Ioo, mul_coord_of_mem_A a.property]
  constructor
  · rintro rfl
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    have e1 : m < lapIdx a i + 1 := by
      exact_mod_cast (show (m : ℝ) < lapIdx a i + 1 by linarith)
    have e2 : lapIdx a i < m + 1 := by
      exact_mod_cast (show (lapIdx a i : ℝ) < m + 1 by linarith)
    omega

/-- Near any thread of `A`, the lap indices up to a given level are those of that thread. -/
theorem eventually_lapIdx_eq (a : A) (n : ℕ) :
    ∀ᶠ b : A in 𝓝 a, ∀ k ∈ Finset.range (n + 1), lapIdx b k = lapIdx a k :=
  (Filter.eventually_all_finset _).mpr fun k _ ↦ (isLocallyConstant_lapIdx k).eventually_eq a

/-- The first interior level of the end is locally constant away from `a0`. -/
theorem isLocallyConstant_i0 : IsLocallyConstant fun a : {a : A // a ≠ a0} ↦ i0 (eEnd a) := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro a
  have hev := eventually_lapIdx_eq (a : A) (i0 (eEnd a))
  filter_upwards [(continuous_subtypeVal.tendsto a).eventually hev] with b hb
  refine i0_eq_of_coord_eq (eEnd_ne_e a.property) (eEnd_ne_e b.property) fun k hk ↦ ?_
  rw [eEnd_coord, eEnd_coord, hb k (Finset.mem_range.mpr (by omega))]

/-- The side is locally constant away from `a0`. -/
theorem isLocallyConstant_side : IsLocallyConstant fun a : {a : A // a ≠ a0} ↦ side a := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro a
  have hev := eventually_lapIdx_eq (a : A) (i0 (eEnd a))
  filter_upwards [(continuous_subtypeVal.tendsto a).eventually hev,
    isLocallyConstant_i0.eventually_eq a] with b hb hi
  rw [side_eq, side_eq, hi, hb _ (Finset.self_mem_range_succ _)]

/-- The first interior level of the end tends to infinity at `a0`. -/
theorem eventually_le_i0 (n : ℕ) : ∀ᶠ a in 𝓝 a0, a ≠ a0 → n ≤ i0 (eEnd a) := by
  filter_upwards [eventually_lapIdx_eq a0 n] with b hb hne
  rw [le_i0_iff (eEnd_ne_e hne)]
  rintro k hk ⟨h0, -⟩
  rw [eEnd_coord, hb k (Finset.mem_range.mpr (by omega)), lapIdx_a0] at h0
  simp [lapPoint] at h0

end TopologyByExample.TreeLike.PeriodicPointFree
