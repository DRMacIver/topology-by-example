/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.PlaneApex

/-!
# A sequentially discrete fixed-point space with no countable dispersion set (TBE-OP-10436)

The refined plane with an apex (`TopologyByExample.PlaneApex`) is sequentially discrete, has
the fixed-point property and has no countable dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10436

/-- TBE-OP-10436 holds: a sequentially discrete space with the fixed-point property and no
countable dispersion set. -/
theorem curated100Frontier10436 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10436 :=
  ⟨PlaneApex, inferInstance, PlaneApex.fixedPointProperty, PlaneApex.sequentiallyDiscreteSpace,
    PlaneApex.not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10436
