/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Theorems.SineInsertionFixedPoints
import TopologyByExample.Theorems.TinyBundle058

/-!
# Fixed points on the sine-insertion continuum

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SineInsertionFixedPoints

open SineInsertionConstruction SineInsertion SequentialInverseLimit

/-- The arcless hereditarily decomposable sine-insertion limit has the fixed-point property. -/
public theorem op5524 :
    FrontierMined.PartialMatchArclessHereditarilyDecomposableContinuumHasFixedPointProperty :=
  TopologyByExample.SineInsertionFixedPoints.fixedPointProperty

/-- The same continuum has countable dispersion and no nonconstant paths. -/
public theorem op11604 : FrontierMined.PolishObstructionRowMUA11604 := by
  have := SineInsertionConstruction.secondCountableTopology
  refine ⟨Space, inferInstance,
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace,
    inferInstance, inferInstance, ?_, SpaceProperties.ArclessDispersion.hasCountableDispersionSet,
    op5524⟩
  intro hp
  exact not_subsingleton Space ⟨fun a b ↦ hp.out univ isCompact_univ isPreconnected_univ
    (mem_univ a) (mem_univ b)⟩

end TopologyByExample.OpenProblems.Resolved.SineInsertionFixedPoints
