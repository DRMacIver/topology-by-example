/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RealDirectSumWedge

/-!
# A meagre CW-complex that is not countable dense homogeneous (TBE-OP-11142)

The wedge of two copies of `ℝ^∞` at a cut point (`TopologyByExample.RealDirectSumWedge.W`) is a
CW-complex that is meagre in itself and not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11142

/-- TBE-OP-11142: the wedge of two copies of `ℝ^∞` is a CW-complex that is meagre in itself and
not countable dense homogeneous. -/
theorem curated100Frontier11142 : Curated100Frontier11142 :=
  ⟨RealDirectSumWedge.W, inferInstance, RealDirectSumWedge.cwComplexSpace,
    RealDirectSumWedge.notCountableDenseHomogeneousSpace,
    not_not.2 RealDirectSumWedge.isMeagreUniv⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11142
