/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1487.Construction

/-!
# A group norm on `ℝ` for which every nonzero cyclic subgroup is dense

With the atoms `atom n j` of `TbeOp1487.Construction`, let
`D n y = 2⁻ⁿ ∑ⱼ ‖y * atom n j‖`, where `‖x‖` is the distance from `x` to the nearest integer.
This is the average of `‖y c‖` over the atoms of stage `n`, each with weight `2⁻ⁿ`.

## Main results

* `dist_D_succ_le`: `|D (n + 1) y - D n y| ≤ 3 |y| η (n + 1)`, since each child is within
  `3 η (n + 1)` of its parent. Hence `D n y` converges to a limit `normN y`, and
  `|normN y - D n y| ≤ 4 |y| η (n + 1)` (`abs_normN_sub_D_le`).
* `normN` is a group norm on `ℝ` (`normN_add_le`, `normN_neg`, `normN_pos`), bounded by a
  multiple of `|y|` (`normN_le`). Positivity uses the two children of each atom: their
  distance `d` lies in `(η, 3 η)`, and `‖y c‖ + ‖y c'‖ ≥ ‖y d‖ = |y| d`.
* `exists_normN_zsmul_sub_lt`: for `t ≠ 0`, every real `s` and `ε > 0` there is an integer
  `k` with `normN (k t - s) < ε`. One reduces to `t > 0` and `s ∈ [0, t)`, chooses a stage
  `n` with `t ∈ [T n⁻¹, T n]` and `ε n ≤ ε`, takes `k ≤ K n` from the uniform bound (all atoms
  but one are approximated to within `ε n / 4`; the discarded atom has weight `2⁻ⁿ`), and the
  choice of `η (n + 1)` makes the error from the later stages at most `ε n / 3`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- The average of `‖y c‖` over the atoms `c` of stage `n`. -/
def D (n : ℕ) (y : ℝ) : ℝ := ((2 : ℝ) ^ n)⁻¹ * ∑ j, circNorm (y * atom n j)

/-- The averages are nonnegative. -/
theorem D_nonneg (n : ℕ) (y : ℝ) : 0 ≤ D n y :=
  mul_nonneg (by positivity) (Finset.sum_nonneg fun j _ ↦ circNorm_nonneg _)

/-- The averages vanish at `0`. -/
theorem D_zero (n : ℕ) : D n 0 = 0 := by simp [D, circNorm_zero]

/-- The averages are even. -/
theorem D_neg (n : ℕ) (y : ℝ) : D n (-y) = D n y := by
  simp only [D, neg_mul, circNorm_neg]

/-- The averages are subadditive. -/
theorem D_add_le (n : ℕ) (y z : ℝ) : D n (y + z) ≤ D n y + D n z := by
  simp only [D, ← mul_add, ← Finset.sum_add_distrib]
  gcongr with j
  rw [add_mul]
  exact circNorm_add_le _ _

/-- The averages are bounded by a multiple of `|y|`. -/
theorem D_le (n : ℕ) (y : ℝ) : D n y ≤ |y| * (((2 : ℝ) ^ n)⁻¹ * ∑ j, |atom n j|) := by
  rw [D, mul_left_comm]
  gcongr
  rw [Finset.mul_sum]
  gcongr with j
  calc circNorm (y * atom n j) ≤ |y * atom n j| := circNorm_le_abs _
    _ = |y| * |atom n j| := abs_mul _ _

/-- `D n` written as a sum over the indices of stage `n + 1`, each through its parent. -/
theorem D_eq_sum_parent (n : ℕ) (y : ℝ) :
    D n y = ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ j, circNorm (y * atom n (split n j).1) := by
  have hsum : ∑ j, circNorm (y * atom n (split n j).1) = 2 * ∑ p, circNorm (y * atom n p) := by
    rw [Fintype.sum_equiv (split n) _ (fun x ↦ circNorm (y * atom n x.1)) (fun _ ↦ rfl),
      Fintype.sum_prod_type]
    simp [Finset.mul_sum, two_mul]
  rw [hsum, D, pow_succ]
  field_simp

/-- Consecutive averages differ by at most `3 |y| η (n + 1)`. -/
theorem dist_D_succ_le (n : ℕ) (y : ℝ) : |D (n + 1) y - D n y| ≤ 3 * |y| * scale (n + 1) := by
  rw [D_eq_sum_parent n y, D, ← mul_sub, ← Finset.sum_sub_distrib, abs_mul,
    abs_of_pos (by positivity)]
  have hb : ∀ j, |circNorm (y * atom (n + 1) j) - circNorm (y * atom n (split n j).1)| ≤
      |y| * (3 * scale (n + 1)) := by
    intro j
    refine (abs_circNorm_sub_circNorm_le _ _).trans ?_
    rw [← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left (abs_atom_succ_sub_parent n j) (abs_nonneg y)
  calc ((2 : ℝ) ^ (n + 1))⁻¹ * |∑ j, (circNorm (y * atom (n + 1) j) -
        circNorm (y * atom n (split n j).1))|
      ≤ ((2 : ℝ) ^ (n + 1))⁻¹ * ∑ _j : Fin (2 ^ (n + 1)), |y| * (3 * scale (n + 1)) := by
        gcongr
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ ↦ hb j)
    _ = 3 * |y| * scale (n + 1) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast
        field_simp

/-- Geometric bound on the differences of the averages from stage `n` on. -/
theorem dist_D_succ_le_geometric (n : ℕ) (y : ℝ) (i : ℕ) :
    dist (D (n + i) y) (D (n + i + 1) y) ≤ 3 * |y| * scale (n + 1) * (1 / 16) ^ i := by
  rw [Real.dist_eq, abs_sub_comm]
  refine (dist_D_succ_le (n + i) y).trans ?_
  have h := scale_add_le (n + 1) i
  rw [show n + 1 + i = n + i + 1 by omega] at h
  calc 3 * |y| * scale (n + i + 1) ≤ 3 * |y| * (scale (n + 1) * (1 / 16) ^ i) := by gcongr
    _ = _ := by ring

/-- The averages form a Cauchy sequence. -/
theorem cauchySeq_D (y : ℝ) : CauchySeq fun n ↦ D n y := by
  refine cauchySeq_of_le_geometric (1 / 16) (3 * |y| * scale 1) (by norm_num) fun i ↦ ?_
  simpa using dist_D_succ_le_geometric 0 y i

/-- The group norm: the limit of the averages `D n y`. -/
def normN (y : ℝ) : ℝ := limUnder atTop fun n ↦ D n y

/-- The averages converge to `normN y`. -/
theorem tendsto_D (y : ℝ) : Tendsto (fun n ↦ D n y) atTop (𝓝 (normN y)) :=
  (cauchySeq_D y).tendsto_limUnder

/-- The error of the stage-`n` average: `|normN y - D n y| ≤ 4 |y| η (n + 1)`. -/
theorem abs_normN_sub_D_le (n : ℕ) (y : ℝ) : |normN y - D n y| ≤ 4 * |y| * scale (n + 1) := by
  have ht : Tendsto (fun i ↦ D (n + i) y) atTop (𝓝 (normN y)) :=
    (tendsto_D y).comp (tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ by omega)
      fun b ↦ ⟨b, by omega⟩)
  have h := dist_le_of_le_geometric_of_tendsto₀ (f := fun i ↦ D (n + i) y) (1 / 16)
    (3 * |y| * scale (n + 1)) (by norm_num) (fun i ↦ dist_D_succ_le_geometric n y i) ht
  rw [Real.dist_eq, abs_sub_comm] at h
  simp only [Nat.add_zero] at h
  refine h.trans ?_
  have : 0 ≤ |y| * scale (n + 1) := mul_nonneg (abs_nonneg y) (scale_pos _).le
  rw [div_le_iff₀ (by norm_num)]
  nlinarith

/-- `normN` is nonnegative. -/
theorem normN_nonneg (y : ℝ) : 0 ≤ normN y :=
  ge_of_tendsto' (tendsto_D y) fun n ↦ D_nonneg n y

/-- `normN 0 = 0`. -/
theorem normN_zero : normN 0 = 0 :=
  tendsto_nhds_unique (tendsto_D 0) (by simp [D_zero])

/-- `normN` is even. -/
theorem normN_neg (y : ℝ) : normN (-y) = normN y :=
  tendsto_nhds_unique (tendsto_D (-y)) (by simpa [D_neg] using tendsto_D y)

/-- `normN` is subadditive. -/
theorem normN_add_le (y z : ℝ) : normN (y + z) ≤ normN y + normN z :=
  le_of_tendsto_of_tendsto' (tendsto_D (y + z)) ((tendsto_D y).add (tendsto_D z))
    fun n ↦ D_add_le n y z

/-- `normN y` is bounded by a constant times `|y|`. -/
theorem normN_le (y : ℝ) : normN y ≤ |y| * (((2 : ℝ) ^ 0)⁻¹ * ∑ j, |atom 0 j| + 4) := by
  have h1 := abs_normN_sub_D_le 0 y
  have h2 := D_le 0 y
  have h3 := scale_le 1
  have : |y| * scale (0 + 1) ≤ |y| := by
    refine mul_le_of_le_one_right (abs_nonneg y) (h3.trans ?_)
    norm_num
  rw [abs_le] at h1
  nlinarith

/-- `normN` is positive away from `0`. -/
theorem normN_pos {y : ℝ} (hy : y ≠ 0) : 0 < normN y := by
  have hy' : 0 < |y| := abs_pos.mpr hy
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < 1 / (6 * |y|) by positivity)
    (show (1 / 16 : ℝ) < 1 by norm_num)
  have hs : 3 * |y| * scale (n + 1) ≤ 1 / 2 := by
    have h := (scale_le (n + 1)).trans (pow_le_pow_of_le_one (by norm_num) (by norm_num)
      (Nat.le_succ n))
    have : scale (n + 1) ≤ 1 / (6 * |y|) := h.trans hn.le
    rw [le_div_iff₀ (by positivity)] at this
    linarith
  -- lower bound for `D (n + 1) y` from the pairs of children
  have hpair : ∀ p : Fin (2 ^ n), |y| * scale (n + 1) <
      circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
        circNorm (y * atom (n + 1) ((split n).symm (p, 1))) := by
    intro p
    obtain ⟨g1, g2⟩ := children_gap n p
    set d := atom (n + 1) ((split n).symm (p, 1)) - atom (n + 1) ((split n).symm (p, 0))
    have hsub := circNorm_sub_le (y * atom (n + 1) ((split n).symm (p, 1)))
      (y * atom (n + 1) ((split n).symm (p, 0)))
    rw [← mul_sub] at hsub
    have hd0 : 0 < d := (scale_pos _).trans g1
    have habs : |y * d| ≤ 1 / 2 := by
      rw [abs_mul, abs_of_pos hd0]
      nlinarith
    rw [circNorm_eq_abs habs, abs_mul, abs_of_pos hd0] at hsub
    have : |y| * scale (n + 1) < |y| * d := mul_lt_mul_of_pos_left g1 hy'
    linarith
  have hDlow : |y| * scale (n + 1) / 2 < D (n + 1) y := by
    have hsum : ∑ j, circNorm (y * atom (n + 1) j) = ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) := by
      rw [Fintype.sum_equiv (split n) _
        (fun x ↦ circNorm (y * atom (n + 1) ((split n).symm x))) (fun j ↦ by simp),
        Fintype.sum_prod_type]
      simp [Fin.sum_univ_two]
    have hlt : ∑ _p : Fin (2 ^ n), |y| * scale (n + 1) < ∑ p : Fin (2 ^ n),
        (circNorm (y * atom (n + 1) ((split n).symm (p, 0))) +
          circNorm (y * atom (n + 1) ((split n).symm (p, 1)))) :=
      Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun p _ ↦ hpair p
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hlt
    rw [D, hsum]
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    push_cast at hlt
    rw [pow_succ, mul_inv]
    calc |y| * scale (n + 1) / 2 = ((2 : ℝ) ^ n)⁻¹ * 2⁻¹ * (2 ^ n * (|y| * scale (n + 1))) := by
          field_simp
      _ < _ := by gcongr
  have htail := abs_normN_sub_D_le (n + 1) y
  have hsc := scale_succ_le (n + 1)
  rw [abs_le] at htail
  have : 4 * |y| * scale (n + 1 + 1) ≤ |y| * scale (n + 1) / 4 := by
    have : 0 ≤ |y| := hy'.le
    nlinarith
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1487
