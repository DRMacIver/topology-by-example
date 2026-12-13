/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5701

The construction and proof are in `TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5701

/-- The catalogue statement follows from the space calculation. -/
theorem proved :
    FrontierMined.PartialMatchRationalAffinePlaneCoLineSpaceHasCountableHomeomorphismGroup :=
  countableHomeomorphismGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp5701
