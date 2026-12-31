/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Bridge
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles

/-!
# Sequential compactness from labelled crossing

Martin's axiom at `ℵ₁` and labelled crossing imply sequential compactness of
completely normal compact Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Labelled crossing together with Martin's axiom at `ℵ₁` gives `B`. -/
theorem B_of_labelledCrossing (h : MA1) (h' : LabelledCrossing) : B := fun _ _ _ _ _ ↦
  seqCompactSpace_of_maAlephOne_of_labelledCrossing h h'

/-- The internal statement of labelled crossing in the universe of all sets also suffices. -/
theorem B_of_labelledCrossingIn (h : MA1)
    (h' : Forcing.LabelledCrossingIn (Set.univ : Set ZFSet.{0})) : B :=
  B_of_labelledCrossing h (Forcing.labelledCrossingIn_univ_iff.mp h')

end TopologyByExample.UniversePrinciple
