/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace

/-!
# Solution wrapper for `TbeOp4909`

The space construction and property proofs live in
`TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4909

open TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace in
/-- There is a space of homeomorphism exponent six with discontinuous compact-open composition. -/
theorem proved : FrontierMined.HomeoGroupsFrontierTorsionNotCompactOpenHomeoGroup :=
  ⟨Point, inferInstance, torsion, composition_fails⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4909
