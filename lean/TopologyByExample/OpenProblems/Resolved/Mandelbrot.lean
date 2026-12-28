/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCoordinates
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Spaces.Mandelbrot.Retractions
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Connectivity of the Mandelbrot set in real coordinates

The two recursive formulae in the questions agree coordinate by
coordinate with iteration of the complex quadratic. Restrict the
linear homeomorphism of the planes to the two bounded-orbit loci.
The complex proof uses the estimates in Kaarel Kurik's formalisation
and the case division from the audit of Manvir Jaswal's argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.Mandelbrot

open RecentProgress3Part2

private theorem coordinates : IsQuadraticCriticalOrbit quadIter where
  zero _ := rfl
  succ _ _ := rfl

/-- TBE-OP-0059. The bounded locus is locally connected. -/
public theorem locallyConnected : MandelbrotSetLocallyConnected :=
  (Homeomorph.locallyConnectedSpace_iff coordinates.homeomorph).mp
    locallyConnectedSpace_mandelbrotSet

/-- TBE-OP-0176. Any two distinct points of the bounded locus
can be joined by an arc lying in that locus. -/
public theorem arcwiseConnected : MandelbrotSetArcwiseConnected :=
  (Homeomorph.arcConnectedSpace_iff coordinates.homeomorph).mp
    TopologyByExample.MandelbrotSet.arcConnectedSpace

end TopologyByExample.OpenProblems.Solutions.Mandelbrot
