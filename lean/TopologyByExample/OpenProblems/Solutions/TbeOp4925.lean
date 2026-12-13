/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace

/-!
# Solution wrapper for `TbeOp4925`

The space construction and property proofs live in
`TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4925

open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- There is a compact T₁ space with discontinuous compact-open inversion. -/
theorem disproved : ¬ FrontierMined.ImplicationCompactT1CompactOpenHomeoGroup :=
  fun h ↦ inversion_fails (h Point inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4925
