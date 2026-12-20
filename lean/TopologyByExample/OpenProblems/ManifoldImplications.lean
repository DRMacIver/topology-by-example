/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.EuclideanCharts

/-!
# CW structures on manifolds

Both problems ask for a CW decomposition of the given topological space.
The second permits a boundary without prescribing any subcomplex on it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.ManifoldImplications

/-- Must every topological manifold without boundary admit a CW structure? -/
def withoutBoundary : Prop :=
  ∀ (X : Type) [TopologicalSpace X], LocalModels.Manifold false X → CWComplexSpace X

/-- Must every topological manifold, possibly with boundary, admit a CW structure? -/
def allowingBoundary : Prop :=
  ∀ (X : Type) [TopologicalSpace X], LocalModels.Manifold true X → CWComplexSpace X

end TopologyByExample.OpenProblems.ManifoldImplications
