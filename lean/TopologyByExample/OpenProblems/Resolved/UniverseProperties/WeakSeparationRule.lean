/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orthogonal.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Forcing.Orthogonal.Normal

/-!
# Weak separation and countable tightness

A σ-centred NSV tower yields a counterexample to countable tightness when the bounding
number exceeds ℵ₁ and orthogonal families of size at most ℵ₁ admit weak separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple

/-- Under weak separation and a large bounding number, the compactification built from
a σ-centred NSV tower is completely normal. -/
theorem WO_and_NS_and_Hu_imp_not_J (hw : WeakSeparation) (hs : NS) (hh : Hu) : ¬J :=
  hw.not_separableCompletelyNormalTightness hs (Hu_iff.mp hh).ne'

end TopologyByExample.UniverseRules
