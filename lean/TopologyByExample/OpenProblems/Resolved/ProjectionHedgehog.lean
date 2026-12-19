/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.ProjectionRadial
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A locally arc connected radial space which is not sequential

The hub of the hedgehog with countable exceptions has uncountable
tightness. An ordinal sequence suffices to witness every closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open CountableExceptionHedgehog

/-- TBE-OP-7823. The hedgehog with countable exceptions gives all three signs. -/
theorem projectionHedgehog : FrontierMined.Curated100Frontier7823 :=
  ⟨Space, inferInstance, CountableExceptionHedgehog.locallyArcConnectedSpace, radial,
    fun _ ↦ not_countablyTightSpace CompactHausdorff.sequential_countablyTight⟩

end TopologyByExample.OpenProblems.Solutions
