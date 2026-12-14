/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.CWSphereObstruction

/-!
# The two-sphere admits no H-space structure

A multiplication would pull the rational fundamental class back to a
two-class with nonzero square on the product, contradicting naturality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5756

/-- The two-sphere does not admit an H-space structure. -/
theorem disproved : ¬FrontierMined.PartialMatchSphereHasHSpace :=
  CWComplexes.sphere_not_hSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5756
