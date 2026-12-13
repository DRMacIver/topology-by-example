/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.RealDirectSumCountability
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.LinearHomeomorphisms

/-!
# TBE-OP-5708: the countable direct sum of real lines is not metrizable

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable`: the direct sum `ℝ^(∞)` of
countably many real lines, with the inductive-limit topology, is not first countable at `0`, so
it is not metrizable. Given neighbourhoods `U₀, U₁, …` of `0`, continuity of `t ↦ t eₙ` gives
`tₙ > 0` with `tₙ eₙ ∈ Uₙ`. The box `{x : |x k| < t k for all k}` is open, since its trace on
each finite-dimensional stage is open, and it contains `0`; but it contains no `Uₙ`, since
`tₙ eₙ` lies outside it. So no countable family of neighbourhoods is a base at `0`. The
classical diagonal argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5708

open TopologyByExample TopologyByExample.OpenProblems Filter Topology

/-- TBE-OP-5708 fails: the countable direct sum of real lines is not first countable, hence not
metrizable. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasMetrizable := by
  intro (_ : TopologicalSpace.MetrizableSpace RealDirectSum)
  exact not_isCountablyGenerated_nhds_zero inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5708
