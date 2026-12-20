/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Polyhedra
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# The square and the prism over the projective plane

Both the torsion-freeness and the trivial first homology conditions hold
for the square. Both fail for the prism over the projective plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped unitInterval

namespace TopologyByExample.PilotPolyhedra

open CWComplexes CWManifolds PolishSpaces

/-- Crossing the interval with itself gives the two positive signs. -/
theorem square : PrismData (I × I) true true := by
  have := unitInterval_cwComplexSpace
  have := unitInterval_contractible
  have := contractible_acyclic (X := I)
  have := contractible_simplyConnected (X := I)
  have := acyclic_rationallyAcyclic (X := I)
  exact prism (by simpa using simplyConnected_torsionFreeFundamentalGroup (X := I))
    (by simpa using acyclic_trivialFirstHomology (X := I))

/-- The projective plane has fundamental group and first homology of order two. -/
theorem projective : PrismData (I × RealProjectivePlane) false false := by
  have := RealProjectivePlane.compactSpace
  have := RealProjectivePlane.nontrivial
  have := realProjectivePlane_cwComplexSpace
  have := realProjectivePlane_rationallyAcyclic
  exact prism (by simpa using realProjectivePlane_not_torsionFreeFundamentalGroup)
    (by simpa using realProjectivePlane_not_trivialFirstHomology)

end TopologyByExample.PilotPolyhedra
