/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Normed.Group.Uniform

/-!
# An oscillating subspace of the sequence grid

Use the grid of converging real sequences from the counterexample to TBE-OP-4281.
Restrict to the sequences visiting both sides of their limit arbitrarily late. This
additional condition is a countable intersection of open sets and will give a clopen basis.

The mesh constraint, the coordinate gap and the separation of points are adapted from Lucas
Wiman's solution of TBE-OP-4281 in `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2`,
written by Claude (Anthropic's AI model) with a construction and proof by Codex (OpenAI's AI
model). The oscillation condition is added here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillatingGrid

open TopologicalSpace

open scoped _root_.OnePoint
open RecentProgress3Part2

/-- Convergent sequences with their limiting values. -/
abbrev Ambient := C(OnePoint ℕ, ℝ)

/-- At position n the mesh is the reciprocal of this scale. -/
def weight (n : ℕ) : ℝ := n + 1

/-- The denominator is positive even at the initial position. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- Integer multiples of the mesh at each coordinate. -/
def Mesh (x : Ambient) : Prop :=
  ∀ n : ℕ, ∃ k : ℤ, weight n * x n = k

/-- No tail stays on a single side of the limit. -/
def Swings (x : Ambient) : Prop :=
  ∀ N : ℕ, (∃ i : ℕ, N ≤ i ∧ x i < x ∞) ∧ (∃ j : ℕ, N ≤ j ∧ x ∞ < x j)

/-- Our metric subspace. -/
abbrev Path := {x : Ambient // Mesh x ∧ Swings x}

/-- The mesh constraints are closed. -/
theorem mesh_closed : IsClosed {x | Mesh x} := by
  let G (n : ℕ) (x : Ambient) := weight n * x n
  have e : {x | Mesh x} = ⋂ n, (G n) ⁻¹' range ((↑) : ℤ → ℝ) := by
    ext x
    simp [G, Mesh, eq_comm]
  rw [e]
  refine isClosed_iInter fun n => IsClosed.preimage ?_ Real.isClosed_range_intCast
  exact continuous_const.mul (continuous_eval_const (n : OnePoint ℕ))

/-- The requirement of oscillation is a countable intersection of open sets. -/
theorem swings_gdelta : IsGδ {x | Swings x} := by
  have he (i : OnePoint ℕ) : Continuous (fun x : Ambient => x i) := continuous_eval_const _
  let A (n : ℕ) := {x : Ambient | ∃ i : ℕ, n ≤ i ∧ x i < x ∞}
  let B (n : ℕ) := {x : Ambient | ∃ i : ℕ, n ≤ i ∧ x ∞ < x i}
  have ha (n : ℕ) : IsOpen (A n) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hx⟩
    have h := isOpen_lt (he i) (he ∞)
    filter_upwards [h.mem_nhds hx] with y hy using ⟨i, hi, hy⟩
  have hb (n : ℕ) : IsOpen (B n) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hx⟩
    have h := isOpen_lt (he ∞) (he i)
    filter_upwards [h.mem_nhds hx] with y hy using ⟨i, hi, hy⟩
  have e : {x | Swings x} = ⋂ n, A n ∩ B n := by ext x; simp [Swings, A, B]
  rw [e]
  exact IsGδ.iInter_of_isOpen fun n => (ha n).inter (hb n)

/-- The subspace topology has a complete compatible metric. -/
theorem completely_metrizable : IsCompletelyMetrizableSpace Path :=
  (mesh_closed.isGδ.inter swings_gdelta).isCompletelyMetrizableSpace

/-- Evaluation at the limit. -/
def value (x : Path) : ℝ := x.val ∞

/-- The limiting value varies continuously. -/
theorem value_cont : Continuous value :=
  (continuous_eval_const ∞).comp continuous_subtypeVal

/-- Convergence of the actual coordinates. -/
theorem converge (x : Path) : Tendsto (fun n : ℕ => x.val n) atTop (𝓝 (value x)) :=
  (OnePoint.continuous_iff_from_nat x.val).mp x.val.continuous

/-- Distinct values at a coordinate have uniformly positive distance. -/
theorem gap (x y : Path) (n : ℕ) (h : x.val n ≠ y.val n) :
    1 / weight n ≤ dist x y := by
  obtain ⟨k, hk⟩ := x.property.1 n
  obtain ⟨j, hj⟩ := y.property.1 n
  have hn : k ≠ j := fun e => h (mul_left_cancel₀ (weight_pos n).ne'
    (hk.trans ((congrArg ((↑) : ℤ → ℝ) e).trans hj.symm)))
  have hi : (1 : ℤ) ≤ |k - j| := by
    have hpos := abs_pos.mpr (sub_ne_zero.mpr hn)
    omega
  have hr : (1 : ℝ) ≤ |(k : ℝ) - (j : ℝ)| := by exact_mod_cast hi
  apply le_trans _ (ContinuousMap.dist_apply_le_dist (n : OnePoint ℕ) (f := x.val) (g := y.val))
  rw [Real.dist_eq, div_le_iff₀ (weight_pos n), mul_comm, ← abs_of_pos (weight_pos n),
    ← abs_mul, mul_sub, hk, hj]
  exact hr

/-- Distinct points can be separated by a single mesh coordinate. -/
theorem separated : IsTotallyDDisconnected Path := by
  intro x y h
  have he : ∃ n : ℕ, x.val n ≠ y.val n := by
    by_contra! hn
    exact h (Subtype.ext (ContinuousMap.ext (congrFun
      (OnePoint.denseRange_coe.equalizer x.val.continuous y.val.continuous (funext hn)))))
  obtain ⟨n, hn⟩ := he
  exact ⟨{z | z.val n = x.val n},
    ⟨_, one_div_pos.mpr (weight_pos n), fun p hp q hq =>
      gap p q n (fun e => hq (e.symm.trans hp))⟩, rfl, fun h => hn h.symm⟩

end TopologyByExample.OpenProblems.Resolved.OscillatingGrid
