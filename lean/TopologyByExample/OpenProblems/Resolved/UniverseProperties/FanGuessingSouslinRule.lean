/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.FanGuessing.SouslinTree

/-!
# Topological properties of universes: fan guessing gives a Souslin tree

The rule `FG => ~O`: the fan guessing principle refutes Souslin's hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniversePrinciple UniverseProperty

/-- Rule `FG => ~O`: the fan guessing principle gives a Souslin tree. -/
theorem FG_imp_not_O (h : FG) : ¬O := SouslinTree_imp_not_O h.existsBinarySouslinTree

end TopologyByExample.UniverseRules
