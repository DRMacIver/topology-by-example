/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.HomeomorphismGroupExamples3
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# Batch 53 open-problem solutions (`TBE-OP-6000`, `TBE-OP-6010`, `TBE-OP-6016`)

Disproves `CompactOpenHomeoGroup` for three spaces (`NestedAngles`, `TopologistsSineCurve`, and
`WheelWithoutHub`) in ZFC using `TopologyByExample.Theorems.HomeomorphismGroupExamples3`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Batch53

/-- `TBE-OP-6000`: `NestedAngles` does not have a compact-open topological homeomorphism group. -/
theorem tbe_op_6000 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupNestedAngles :=
  TopologyByExample.nestedAngles_not_compactOpenHomeoGroup

/-- `TBE-OP-6010`: `TopologistsSineCurve` does not have a compact-open topological homeomorphism
group. -/
theorem tbe_op_6010 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupTopologistsSineCurve :=
  TopologyByExample.topologistsSineCurve_not_compactOpenHomeoGroup

/-- `TBE-OP-6016`: `WheelWithoutHub` does not have a compact-open topological homeomorphism
group. -/
theorem tbe_op_6016 :
    ¬TopologyByExample.OpenProblems.CompactOpenQuestions.CompactOpenGroupWheelWithoutHub :=
  TopologyByExample.wheelWithoutHub_not_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.Batch53
