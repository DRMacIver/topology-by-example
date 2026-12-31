/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneCoverNodec
public import TopologyByExample.Theorems.AlphaTypeThreeDeltaReal
import all TopologyByExample.Theorems.MetricRealcompactness
import TopologyByExample.Theorems.NodecCoveringDimension

/-!
# Realcompactness of normal nodec spaces

The countable open covers outside nonconvergent ultrafilters detect
realcompactness in the normal case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- A normal nodec T₁ space is realcompact if its closed discrete
subspaces are below every measurable cardinal. -/
theorem realcompact_of_closed_discrete [NormalSpace X] (hd : NodecSpace X)
    (h : ∀ D : Set X, IsClosed D → IsDiscrete D → BelowMeasurable D) :
    RealcompactSpace X := by
  have : T4Space X := ⟨⟩
  have := hd.countablyParacompact
  refine RealcompactSpace.of_real_ultrafilters fun p hp ↦ ?_
  by_contra! hn
  exact DeltaSetSpace.meets_cover hp
    (SubmetaCover.of_nodec hd hn (.inr ⟨inferInstance, h⟩)).enumerate

/-- It suffices for the whole space to be below every measurable cardinal. -/
theorem realcompact [NormalSpace X] [hb : BelowMeasurable X] (hd : NodecSpace X) :
    RealcompactSpace X :=
  hd.realcompact_of_closed_discrete fun _ _ _ ↦ BelowMeasurable.of_injective
    Subtype.val_injective hb

/-- It also suffices to rule out closed discrete sets of size continuum. -/
theorem realcompact_of_no_closed_discrete [NormalSpace X] (hd : NodecSpace X)
    (h : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : RealcompactSpace X := by
  refine hd.realcompact_of_closed_discrete fun D hc hd ↦ BelowMeasurable.two_continuum ?_
  exact (not_le.mp fun he ↦ h ⟨D, hc, hd, he⟩).le.trans (cantor _).le

/-- In a completely normal space apply the criterion on every subspace. -/
theorem hereditarilyRealcompact [CompletelyNormalSpace X] [hb : BelowMeasurable X]
    (hd : NodecSpace X) : HereditarilyRealcompactSpace X := by
  constructor
  intro A
  have : BelowMeasurable A := BelowMeasurable.of_injective Subtype.val_injective hb
  exact (hd.of_isEmbedding .subtypeVal).realcompact

end TopologyByExample.NodecSpace
