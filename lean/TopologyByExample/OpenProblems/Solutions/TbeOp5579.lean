/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5579: the countable metric hedgehog is contractible

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasContractible`. The hedgehog is the
set of points of `ℓ¹(ℕ)` with all coordinates in `[0, 1]` and at most one nonzero coordinate. It
is star-shaped about the origin: scaling a point by a factor in `[0, 1]` keeps it in the set. The
straight-line homotopy to the origin therefore contracts it. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5579

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.CountableMetricHedgehog

/-- The carrier of the countable metric hedgehog is star-convex about the origin. -/
theorem starConvex_carrier : StarConvex ℝ (0 : E) carrier := by
  intro x hx a b ha hb hab
  simp only [smul_zero, zero_add]
  refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · obtain ⟨h0, h1⟩ := hx.1 i
    rw [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul]
    exact ⟨mul_nonneg hb h0, by nlinarith⟩
  · rcases hx.2 i j hij with h | h
    · left; rw [lp.coeFn_smul, Pi.smul_apply, h, smul_zero]
    · right; rw [lp.coeFn_smul, Pi.smul_apply, h, smul_zero]

/-- TBE-OP-5579 holds: the countable metric hedgehog is contractible. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasContractible :=
  starConvex_carrier.contractibleSpace ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5579
