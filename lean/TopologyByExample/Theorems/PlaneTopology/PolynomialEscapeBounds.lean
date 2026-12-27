/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Compact bounds from polynomial degree comparisons

When the polynomial on the left has greater degree, a bound
by the maximum of a constant and the modulus of the polynomial
on the right confines the variable to a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Set Filter Bornology

namespace TopologyByExample

/-- A polynomial of higher degree eventually dominates a lower
degree polynomial in modulus and exceeds any fixed threshold. -/
theorem eventually_lt_norm_eval_of_natDegree_lt {P Q : ℂ[X]}
    (hd : P.natDegree < Q.natDegree) (R : ℝ) :
    ∀ᶠ z in cobounded ℂ, max R ‖P.eval z‖ < ‖Q.eval z‖ := by
  have hQ : 0 < Q.degree := natDegree_pos_iff_degree_pos.mp (Nat.zero_le _ |>.trans_lt hd)
  have h := Q.tendsto_norm_atTop hQ tendsto_norm_cobounded_atTop
  have he := isLittleO_cobounded_of_degree_lt (degree_lt_degree hd)
  filter_upwards [h.eventually_gt_atTop R, h.eventually_gt_atTop 0,
    he.bound (show (0 : ℝ) < 1 / 2 by norm_num)] with z hz hz' hh
  exact max_lt hz (by linarith)

/-- Polynomial inequalities of strictly unequal degree have
compact sublevel sets when the higher degree is on the left. -/
theorem isCompact_setOf_norm_eval_le_max {P Q : ℂ[X]}
    (hd : P.natDegree < Q.natDegree) (R : ℝ) :
    IsCompact {z | ‖Q.eval z‖ ≤ max R ‖P.eval z‖} := by
  apply Metric.isCompact_of_isClosed_isBounded
  · exact isClosed_le Q.continuous.norm (continuous_const.max P.continuous.norm)
  exact isBounded_def.mpr ((eventually_lt_norm_eval_of_natDegree_lt hd R).mono
    fun _ h ↦ h.not_ge)

end TopologyByExample
