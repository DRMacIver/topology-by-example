/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.LineTwoTops

/-!
# Locally injectively path connected, countable dispersion set, not sober (TBE-OP-10595)

The real line with two indistinguishable points whose only neighbourhood is the whole space
(`TopologyByExample.LineTwoTops.Sp`) is locally injectively path connected and has a countable
dispersion set;
it is not `T₀`, hence not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10595

/-- TBE-OP-10595 has a positive answer. -/
theorem curated100Frontier10595 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10595 :=
  ⟨LineTwoTops.Sp, inferInstance, LineTwoTops.hasCountableDispersionSet,
    LineTwoTops.locallyInjectivelyPathConnectedSpace, fun h ↦ LineTwoTops.notT0Space h.toT0Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10595
