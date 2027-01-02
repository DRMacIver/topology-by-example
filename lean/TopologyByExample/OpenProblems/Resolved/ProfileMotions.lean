/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.AlmostDisjointMotion.Spaces
import TopologyByExample.Theorems.HomeomorphismGroupBoost

/-!
# A strongly locally homogeneous space with a countably infinite, locally finite group

The compact almost disjoint motion space of the group constructed from one point, whose
homeomorphisms are the elements of this group, answers two questions without the continuum
hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.Motion

open TopologyByExample.AlmostDisjointMotion MotionSpace

/-- The space for both questions. -/
private abbrev Z := MotionSpace false false .trivial

private theorem not_finite : ¬FiniteHomeomorphismGroup Z := by
  intro _
  have : BihomogeneousSpace Z := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Z := PolishSpaces.bihomogeneous_homogeneous
  have : OpenOrbitsSpace Z := HomeoGroups.homogeneous_openOrbits
  have : DiscreteTopology Z := HomeoGroups.finiteHomeo_t1_openOrbits_discrete
  exact not_t2Space (free := false) (many := false) (k := .trivial) inferInstance

/-- **TBE-OP-11501.** A strongly locally homogeneous T₀ space can have a countably
infinite group of homeomorphisms. -/
public theorem op11501_zfc : FrontierMined.HomeomorphismObstructionRowMUA11501 :=
  ⟨Z, inferInstance, inferInstance, not_finite, countableHomeomorphismGroup rfl, inferInstance⟩

assert_standard_axioms op11501_zfc

/-- **TBE-OP-11646.** The group can also be periodic and a topological group in the
compact-open topology. -/
public theorem op11646_zfc : FrontierMined.HomeomorphismObstructionRowMUA11646 :=
  ⟨Z, inferInstance, inferInstance, not_finite, inferInstance,
    compactOpenHomeoGroup ReserveFilter.noConfusion, inferInstance⟩

assert_standard_axioms op11646_zfc

end TopologyByExample.OpenProblems.Resolved.Motion
