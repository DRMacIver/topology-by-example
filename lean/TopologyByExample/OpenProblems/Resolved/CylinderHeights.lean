/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.CylinderSelections

/-!
# A core-compact k-Menger space without a winning Markov strategy

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11273. The lower-ray strip with retained cylinders witnesses the triple. -/
theorem cylinderHeights : FrontierMined.RankedTriple0051 :=
  ⟨CylinderHeights.Space, inferInstance, CylinderHeights.core, CylinderHeights.kMenger,
    CylinderHeights.not_markovK⟩

end TopologyByExample.OpenProblems.Resolved
