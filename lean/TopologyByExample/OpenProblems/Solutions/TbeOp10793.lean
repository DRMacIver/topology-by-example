/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CocountableLevelsSpace

/-!
# TBE-OP-10793

TBE-OP-10793 has a positive answer: `CocountableLevelsSpace` is perfectly normal, has weight at most
`𝔠`, and does not have countable tightness. The proof uses
`TopologyByExample.Spaces.CocountableLevelsSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10793

/-- TBE-OP-10793 has a positive answer: `CocountableLevelsSpace` is perfectly normal, has
weight at most `𝔠`, and does not have countable tightness. -/
theorem curated100Frontier10793 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10793 :=
  ⟨CocountableLevelsSpace, inferInstance, inferInstance, inferInstance,
    CocountableLevelsSpace.notCountablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10793
