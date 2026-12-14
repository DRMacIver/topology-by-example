/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.CWWild

/-!
# Infinitely many homeomorphism orbits on a compact connected CW-complex

The oscillating mapping cylinder is a contractible finite example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4963

/-- A compact connected CW-complex with infinitely many homeomorphism orbits. -/
theorem proved : FrontierMined.CompactConnectedCwComplexesRowMUA1x002NotFinitelyManyOrbits := by
  have := OscillatingCylinder.contractible
  exact ⟨OscillatingCylinder, inferInstance, OscillatingCylinder.compact, inferInstance,
    OscillatingCylinder.cw, OscillatingCylinder.infinite_orbits⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4963
