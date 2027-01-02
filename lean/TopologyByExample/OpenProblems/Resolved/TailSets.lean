/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.PairTails

/-!
# A strongly 2-homogeneous metrizable space without a compatible group structure

The space is `TopologyByExample.PairTails`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TailSets

open PairTails

/-- **TBE-OP-11553**: some disconnected metrizable strongly 2-homogeneous space admits no
topological group structure. -/
theorem op11553 : FrontierMined.HomeomorphismObstructionRowMUA11553 :=
  ⟨PairTails, inferInstance, inferInstance, inferInstance, not_admitsTopologicalGroupStructure,
    not_preconnectedSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TailSets
