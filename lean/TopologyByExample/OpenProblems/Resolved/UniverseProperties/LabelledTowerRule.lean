/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
public import TopologyByExample.Theorems.LabelledTowers.Normal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.OrbitUT.Model
import TopologyByExample.Forcing.OrbitUT.Sentence
import TopologyByExample.Forcing.OrbitUT.Universe

/-!
# Labelled towers and countable tightness

The bounding number controls the countably many separation tests along
the tower. The resulting compactification has uncountable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty OrdinalCombinatorics

/-- A labelled tower refutes countable tightness when the bounding number exceeds ℵ₁. -/
theorem LT_and_Hu_imp_not_J (h : ExistsLabelledTower) (hh : Hu) : ¬J :=
  h.not_separableCompletelyNormalTightness (Hu_iff.mp hh).ne'

assert_standard_axioms LT_and_Hu_imp_not_J
assert_standard_axioms Forcing.OrbitUT.labelledIn_univ_iff
assert_standard_axioms Forcing.OrbitUT.LabelledIn.exists_sentence

end TopologyByExample.UniverseRules
