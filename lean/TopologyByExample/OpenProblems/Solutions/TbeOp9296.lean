/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.CountableClosureRefinedLine

/-!
# An anticompact hereditarily separable space of size continuum (TBE-OP-9296)

The real line refined by deleting countable sets with countable closure
(`TopologyByExample.CountableClosureRefinedLine.Space`) is anticompact, hereditarily separable
and of size continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9296

open TopologyByExample.CountableClosureRefinedLine

/-- TBE-OP-9296 holds. -/
theorem curated100Frontier9296 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9296 :=
  ⟨Space, inferInstance, anticompactSpace, hereditarilySeparableSpace,
    fun h => (lt_irrefl Cardinal.continuum) (by
      have h' : Cardinal.mk ℝ < Cardinal.continuum := h
      rwa [Cardinal.mk_real] at h')⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp9296
