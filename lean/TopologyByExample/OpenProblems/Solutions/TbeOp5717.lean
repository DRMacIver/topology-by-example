/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.CWRP2Antipodal

/-!
# The real projective plane admits no H-space structure

The antipodal deck transformation of the sphere would be homotopic to the identity.
A quaternionic transport argument would then give a nonvanishing tangent vector field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5717

/-- The real projective plane does not admit an H-space structure. -/
theorem disproved : ¬FrontierMined.PartialMatchRealProjectivePlaneHasHSpace :=
  CWComplexes.realProjectivePlane_not_hSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5717
