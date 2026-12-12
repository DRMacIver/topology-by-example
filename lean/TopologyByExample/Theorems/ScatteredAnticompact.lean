/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.OpenProblems.Solutions.CompactOpenPermutations

/-!
# Compact-open homeomorphism groups of scattered anticompact spaces

Scatteredness makes each orbit discrete. Anticompactness makes every compact-open test
depend on the images of just finitely many points. The finite-test criterion for scattered
spaces therefore applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- The compact-open topology on the homeomorphisms of a scattered anticompact space
makes them a topological group. -/
theorem scattered_anticompact_compactOpenHomeoGroup {X : Type*} [TopologicalSpace X]
    [ScatteredSpace X] [AnticompactSpace X] : CompactOpenHomeoGroup X :=
  OpenProblems.Solutions.CompactOpenPermutations.of_scattered fun hK _ _ ↦
    Or.inl (AnticompactSpace.finite_of_isCompact _ hK)

end TopologyByExample.HomeoGroups
