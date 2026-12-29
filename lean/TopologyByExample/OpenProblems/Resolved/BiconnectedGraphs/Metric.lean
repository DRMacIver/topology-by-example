/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Finsupp
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# A normed group with separated directions

The real span of the coordinate unit vectors in an ℓ¹ space has
cardinality at most continuum. Unit vectors give an uncountable
family of disjoint balls.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace
open Cardinal hiding univ


namespace MetricTarget

/-- Summable families indexed by the reals. -/
abbrev E := lp (fun _ : ℝ ↦ ℝ) 1

/-- The coordinate unit vector. -/
def e (i : ℝ) : E := lp.single 1 i 1

/-- A normed space containing all unit vectors and closed under real affine lines. -/
def W : Submodule ℝ E := Submodule.span ℝ (range e)

/-- The metric target of the graph construction. -/
abbrev Z := ↥W

theorem size : #Z ≤ 𝔠 := by
  unfold Z W
  rw [← Finsupp.range_linearCombination]
  change #(range (Finsupp.linearCombination ℝ e)) ≤ _
  refine mk_range_le.trans ?_
  rw [mk_finsupp_lift_of_infinite,lift_id,mk_real,max_self]

/-- The unit vector regarded as a point of the metric target. -/
def v (i : ℝ) : Z := ⟨e i,Submodule.subset_span (mem_range_self i)⟩

theorem separated {i j : ℝ} (h : i ≠ j) : 1 ≤ dist (v i) (v j) := by
  change 1 ≤ dist (e i) (e j)
  rw [dist_eq_norm]
  have hn := lp.norm_apply_le_norm (by simp : (1 : ENNReal) ≠ 0) (e i - e j) i
  simpa [e,Pi.single_eq_of_ne h] using hn

end MetricTarget

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
