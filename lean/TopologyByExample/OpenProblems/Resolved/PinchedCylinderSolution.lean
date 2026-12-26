/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.PinchedCylinderExamples

/-!
# A normal connected separable locally compact space without perfect normality or σ-compactness

Pinch the cylinder over the initial Franklin–Rajagopalan space at its natural points.
The marked vertical lines have dense connected union. A closed horizontal copy of
the initial space witnesses the two failures. No hypothesis on the tower number is
needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PinchedCylinderSolution

open FranklinRajagopalanInitial

/-- The pinched cylinder over the first ω₁ levels gives the requested space in ZFC. -/
theorem op11693 : FrontierMined.GeneralObstructionRowMUA11693 :=
  ⟨PinchedCylinder.Space natPoint, inferInstance, PinchedCylinder.regularSpace natPoint,
    PinchedCylinder.normalSpace natPoint,
    PinchedCylinder.not_perfectlyNormalSpace natPoint
      FranklinRajagopalanInitial.not_perfectlyNormalSpace,
    PinchedCylinder.preconnectedSpace natPoint PinchedCylinder.denseRange_natPoint,
    PinchedCylinder.separableSpace natPoint PinchedCylinder.denseRange_natPoint,
    PinchedCylinder.not_sigmaCompactSpace natPoint PinchedCylinder.not_sigmaCompactSpace_initial,
    PinchedCylinder.weaklyLocallyCompactSpace natPoint⟩

end TopologyByExample.OpenProblems.Resolved.PinchedCylinderSolution
