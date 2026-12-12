/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Complete regularity of spaces supporting a topological group structure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure supplies a compatible right uniformity. -/
theorem completelyRegularSpace_of_admitsGroup {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] : CompletelyRegularSpace X := by
  obtain ⟨g, h⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let := IsTopologicalGroup.rightUniformSpace X
  exact UniformSpace.toCompletelyRegularSpace

end TopologyByExample
