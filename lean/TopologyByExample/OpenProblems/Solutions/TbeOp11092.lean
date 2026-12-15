/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RationalComb

/-!
# An arc connected space with a countable dispersion set that is not Baire (TBE-OP-11092)

The rational comb `(ℝ × ℚ) ∪ ({0} × ℝ)` in the plane (`TopologyByExample.RationalComb`) is arc
connected, its rational points form a countable dispersion set, and it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11092

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11092: the rational comb is arc connected, has a countable dispersion set and is not
Baire. -/
theorem curated100Frontier11092 : Curated100Frontier11092 :=
  ⟨RationalComb, inferInstance, (haveI := RationalComb.injectivelyPathConnectedSpace
    .of_injectivelyPathConnectedSpace),
    RationalComb.hasCountableDispersionSet, RationalComb.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11092
