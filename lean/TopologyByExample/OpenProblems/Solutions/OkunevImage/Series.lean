/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.FiniteCoordinates
public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A geometric series of finite profiles

Elements of the finite-support unit cube extend continuously by zero to the one-point
compactification of the discrete coordinate set. A uniformly convergent geometric series
turns a sequence of profiles into a continuous function, with continuous evaluations in its
parameters. Every positive contraction vanishing at infinity is represented in this way.
Assign each nonzero coordinate to the unique dyadic interval containing its value. Only
finitely many coordinates are assigned to a given interval.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function _root_.OnePoint

namespace TopologyByExample.OpenProblems.Solutions.OkunevSeries

open FiniteCoordinates (Y)
variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

/-- A finite profile extends continuously by zero at infinity. -/
def toMap (v : Y D) : C(_root_.OnePoint D, ℝ) :=
  continuousMapMkDiscrete (fun d ↦ (v.val d : ℝ)) 0 (by
    apply tendsto_const_nhds.congr'
    filter_upwards [v.property.eventually_cofinite_notMem] with d hd
    simp [show v.val d = 0 from not_not.mp hd])

private theorem bounded (v : Y D) (x : _root_.OnePoint D) : ‖toMap v x‖ ≤ 1 := by
  induction x using OnePoint.rec with
  | infty => change ‖(0 : ℝ)‖ ≤ 1; norm_num
  | coe d =>
    change ‖(v.val d : ℝ)‖ ≤ 1
    simpa [Real.norm_eq_abs, abs_of_nonneg (v.val d).property.1] using (v.val d).property.2

private theorem toMap_continuous (x : _root_.OnePoint D) : Continuous fun v : Y D ↦ toMap v x := by
  induction x using OnePoint.rec with
  | infty => exact continuous_const
  | coe d => exact continuous_subtypeVal.comp ((continuous_apply d).comp continuous_subtypeVal)

/-- Weight of level n in the geometric series. -/
abbrev wt (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- A geometric series of profiles, each extended by zero at infinity. -/
def decode (v : ℕ → Y D) (x : _root_.OnePoint D) : ℝ := ∑' n, wt n * toMap (v n) x

private theorem decay : Summable wt := summable_geometric_of_lt_one (by norm_num) (by norm_num)

private theorem majorant (v : Y D) (x : _root_.OnePoint D) (n : ℕ) :
    ‖wt n * toMap v x‖ ≤ wt n := by
  rw [norm_mul, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ wt n by positivity)]
  exact mul_le_of_le_one_right (by positivity) (bounded v x)

/-- At each fixed point, the sum varies continuously with the profile parameters. -/
theorem continuous_decode_left (x : _root_.OnePoint D) : Continuous fun v : ℕ → Y D ↦ decode v x :=
  continuous_tsum (fun n ↦ continuous_const.mul ((toMap_continuous x).comp (continuous_apply n)))
    decay (fun n v ↦ majorant (v n) x n)

/-- For fixed parameters the sum is continuous on the compactification. -/
theorem continuous_decode_right (v : ℕ → Y D) : Continuous (decode v) :=
  continuous_tsum (fun n ↦ continuous_const.mul (toMap (v n)).continuous)
    decay (fun n x ↦ majorant (v n) x n)

/-- Every positive contraction tending to zero at infinity is a decoded sequence.
Each nonzero coordinate is assigned to one sufficiently large dyadic level. -/
theorem encode (h : D → ℝ) (hh : ∀ d, h d ∈ Icc (0 : ℝ) 1)
    (ht : Tendsto h cofinite (𝓝 0)) :
    ∃ v : ℕ → Y D, ∀ d : D, decode v d = h d := by
  classical
  have band (d : D) (hp : 0 < h d) : ∃ n : ℕ, wt (n + 1) < h d ∧ h d ≤ wt n :=
    exists_nat_pow_near_of_lt_one hp (hh d).2 (by norm_num) (by norm_num)
  let idx (d : D) := if hp : 0 < h d then (band d hp).choose else 0
  have bounds (d) (hp : 0 < h d) : wt (idx d + 1) < h d ∧ h d ≤ wt (idx d) := by
    simpa [idx, hp] using (band d hp).choose_spec
  let val (n : ℕ) (d : D) : unitInterval :=
    if he : idx d = n ∧ 0 < h d then ⟨h d / wt n, div_nonneg (hh d).1 (by positivity),
      (div_le_one (by positivity)).mpr (he.1 ▸ (bounds d he.2).2)⟩ else 0
  have finite (n) : {d | val n d ≠ 0}.Finite := by
    have ht' := eventually_cofinite.mp (Metric.tendsto_nhds.mp ht (wt (n + 1)) (by positivity))
    refine ht'.subset ?_
    intro d hd hsmall
    by_cases he : idx d = n ∧ 0 < h d
    · have hlt := he.1 ▸ (bounds d he.2).1
      exact hlt.not_ge (by simpa [Real.dist_eq, abs_of_nonneg (hh d).1] using hsmall.le)
    · exact hd (by simp [val, he])
  let v (n) : Y D := ⟨val n, finite n⟩
  refine ⟨v, fun d ↦ ?_⟩
  change (∑' n, wt n * (val n d : ℝ)) = h d
  rw [tsum_eq_single (idx d) (fun n hn ↦ by simp [val, Ne.symm hn])]
  by_cases hp : 0 < h d
  · simpa [val, hp] using mul_div_cancel₀ (h d) (show wt (idx d) ≠ 0 by positivity)
  · simp [val, le_antisymm (le_of_not_gt hp) (hh d).1]

/-- Every decoded series vanishes at the added point. -/
@[simp] theorem decode_infty (v : ℕ → Y D) : decode v ∞ = 0 := by
  change (∑' n, wt n * (0 : ℝ)) = 0
  simp

end TopologyByExample.OpenProblems.Solutions.OkunevSeries
