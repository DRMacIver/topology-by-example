/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.FaceDiscFinite
public import TopologyByExample.Spaces.FaceDiscFixed
public import TopologyByExample.Spaces.FaceDiscHomology
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Nonzero first homology with the fixed point property

The disc face space has infinite cyclic fundamental group. Its abelianization
therefore obstructs trivial first integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Pilot

/-- The disc face space fails subparacompactness and trivial first homology. -/
theorem faceDiscPart :
    Part FaceDisc.Space True True True True True True True True False True False True True := by
  refine finitePart (iff_true_intro FaceDisc.torsionFree) (iff_false_intro ?_)
    (Or.inr id) FaceDisc.fixedPoint
  intro h
  have := FaceDisc.abelian
  exact FaceDisc.not_simplyConnected
    pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

/-- A finite part realizing the two failures while preserving the fixed point property. -/
theorem faceDiscMix : Mix True True True True True True True True False True False True True :=
  ⟨FaceDisc.Space, inferInstance, faceDiscPart⟩

assert_standard_axioms faceDiscMix

end TopologyByExample.Pilot
