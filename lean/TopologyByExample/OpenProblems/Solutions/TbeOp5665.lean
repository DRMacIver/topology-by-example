/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.OpenProblems.Solutions.TbeOp5591
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Local homogeneity of Misra's E₀

A strongly locally homogeneous space has open homeomorphism orbits. In a scattered space
this makes every point isolated. Misra's E₀ is scattered and fails the Urysohn separation
axiom, whereas a discrete space satisfies it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5665

/-- Misra's E₀ is not strongly locally homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchMisraE0HasStronglyLocallyHomogeneous := by
  intro h
  let _ : StronglyLocallyHomogeneousSpace MisraE0 := h
  let _ : OpenOrbitsSpace MisraE0 := HomeoGroups.slh_openOrbits
  let _ : DiscreteTopology MisraE0 := TbeOp5591.discrete_of_scattered_open_orbits
  exact MisraE0.not_t25Space inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5665
