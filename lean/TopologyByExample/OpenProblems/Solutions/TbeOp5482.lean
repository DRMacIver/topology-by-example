/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.CombSpace

/-!
# TBE-OP-5482: path-connected, not locally connected, nowhere locally compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1`
using `(ℕ → ℝ) × CombSpace`. Both factors are path-connected Polish spaces; `ℕ → ℝ` is nowhere
locally compact, while `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5482

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

/-- TBE-OP-5482: `(ℕ → ℝ) × CombSpace` is a path-connected, nowhere locally compact, not locally
connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have hpath : PathPreconnectedSpace ((ℕ → ℝ) × CombSpace) :=
    ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  exact ⟨(ℕ → ℝ) × CombSpace, inferInstance, inferInstance,
    not_locallyConnected_prod_right CombSpace.not_locallyConnectedSpace,
    prod_nowhereLocallyCompact_of_left, hpath, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5482
