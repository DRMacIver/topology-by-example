/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-!
# Solution wrapper for `TbeOp4948`

The space construction and property proofs live in
`TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4948

open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace in
/-- The rational affine plane with the complements of lines as a subbasis is strongly
two-homogeneous and fails strong local homogeneity. -/
public theorem proved : FrontierMined.HomeomorphismGroupsFrontierStrongly2HomNotSlh :=
  let := t1Space
  ⟨Space, inferInstance, inferInstance, stronglyTwoHomogeneousSpace,
    not_stronglyLocallyHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4948
