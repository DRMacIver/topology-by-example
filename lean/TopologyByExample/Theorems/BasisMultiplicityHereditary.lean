/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityRefinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.TypeStar

/-!
# Paracompact subspaces from a locally finite base

Intersecting basic opens with a subspace preserves local finiteness.
One may thus apply the star-finite refinement argument inside every subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
/-- Local finiteness of a basis implies paracompactness of every subspace. -/
theorem HasLocallyFiniteBase.hereditarilyParacompact {X : Type*} [TopologicalSpace X]
    (h : HasLocallyFiniteBase X) : HereditarilyParacompactSpace X where
  out S := by
    have hS : HasLocallyFiniteBase S :=
      BasisMultiplicity.locallyFinite.mpr ((BasisMultiplicity.locallyFinite.mp h).of_isInducing
        IsInducing.subtypeVal)
    have := hS.stronglyParacompact
    exact paracompact_of_strong

end TopologyByExample
