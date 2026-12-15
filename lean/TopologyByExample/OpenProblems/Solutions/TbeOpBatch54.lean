/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.OpenProblems.CompactOpenQuestions
import TopologyByExample.Theorems.HomeomorphismGroupExamples4
import TopologyByExample.Theorems.RadialIntervalHomeo

/-!
# Open-problem solutions (Batch 54)

Resolves two compact-open homeomorphism group open problems in ZFC:

* `TBE-OP-5985` (`CompactOpenGroupInfiniteBroom`): disproved via
  `TopologyByExample.infiniteBroom_not_compactOpenHomeoGroup`.
* `TBE-OP-6004` (`CompactOpenGroupRadialInterval`): proved via
  `TopologyByExample.radialInterval_compactOpenHomeoGroup`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- `TBE-OP-5985`: `Homeo(InfiniteBroom)` is not a topological group in the compact-open
topology. -/
theorem tbe_op_5985 :
    ¬ TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupInfiniteBroom :=
  TopologyByExample.infiniteBroom_not_compactOpenHomeoGroup

/-- `TBE-OP-6004`: `Homeo(RadialInterval)` is a topological group in the compact-open
topology. -/
theorem tbe_op_6004 :
    TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupRadialInterval :=
  TopologyByExample.radialInterval_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions
