/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWManifoldMotion
import TopologyByExample.Theorems.CWFixedCategoryManifold
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points on homogeneous CW-complexes

The fixed-point property already implies compactness and connectedness
for a homogeneous CW-complex. The Euler characteristic must then be nonzero
by the manifold calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology

namespace TopologyByExample.CWComplexes

/-- No homogeneous CW-complex of Euler characteristic zero has the
fixed-point property. -/
theorem cw_homogeneous_eulerCharacteristicZero_not_fixedPointProperty {X : Type*}
    [TopologicalSpace X] [CWComplexSpace X] [HomogeneousSpace X]
    [hχ : EulerCharacteristicZeroSpace X] : ¬ FixedPointProperty X := by
  intro h
  obtain ⟨x, _⟩ := h.out id continuous_id
  have : PreconnectedSpace X := PolishSpaces.fixedPointProperty_preconnected
  have : ConnectedSpace X := ⟨⟨x⟩⟩
  have : CompactSpace X := cw_homogeneous_fixedPointProperty_compact
  obtain ⟨f, -, hf⟩ := FixedPointIndex.exists_fixedPointFree_homotopic_id hχ
  obtain ⟨y, hy⟩ := h.out f f.continuous
  exact hf y hy

assert_standard_axioms cw_homogeneous_eulerCharacteristicZero_not_fixedPointProperty

end TopologyByExample.CWComplexes
