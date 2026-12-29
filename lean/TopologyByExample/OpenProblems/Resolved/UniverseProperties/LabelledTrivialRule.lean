/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.Theorems.SequentialB.LabelledCrossing
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial
import TopologyByExample.Theorems.LabelledAutomorphisms.Lift

/-!
# Trivial automorphisms from labelled crossing

Martin's axiom at ℵ₁ and labelled crossing imply that every autohomeomorphism
of the Čech–Stone remainder of the integers is induced by an almost permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open OpenProblems.Solutions.OcaTrivial

/-- Apply the completely additive lifting theorem to the automorphism on clopens. -/
theorem Tr_of_labelledCrossing (h : MA1) (h' : LabelledCrossing) : UniverseProperty.Tr := by
  intro f
  obtain ⟨g, hg, hl⟩ := Labelled.exists_addMap_lift h h' (liftedAut_phiOf f)
  exact isTrivial_of_addMap f g hg hl

assert_standard_axioms Tr_of_labelledCrossing

end TopologyByExample.UniversePrinciple
