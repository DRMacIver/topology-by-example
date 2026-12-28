/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.CompactLSpaces.Principle

/-!
# A compact L-space refutes property `L`

The principle `CompactLSpacePrinciple` gives a perfectly normal compact Hausdorff space which is not
separable, so property `L` of universes fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

/-- Rule `CL => ~L`: the compact L-space principle refutes `L`. -/
theorem compactLSpacePrinciple_imp_not_L (h : CompactLSpaces.CompactLSpacePrinciple) :
    ¬UniverseProperty.L :=
  h.not_forall_separableSpace

end TopologyByExample.UniverseRules
