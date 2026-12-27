/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarFixedPoints
public import TopologyByExample.Theorems.DendriteFixed
public import TopologyByExample.Theorems.CompactPlaneDimension
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.Circle

/-!
# Dendrites in the plane

Local connectedness, the absence of bounded complementary domains and
empty interior characterise the planar dendrites among continua. For
a locally connected full continuum, a circle in the boundary is the
obstruction both to being a dendrite and to the fixed-point property
of the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {K : Set ℂ}

/-- A locally connected compact subset of the plane has the fixed-point
property exactly when it is simply connected. -/
theorem fixedPointProperty_iff_simplyConnectedSpace_of_isCompact (hk : IsCompact K)
    [LocallyConnectedSpace K] : FixedPointProperty K ↔ SimplyConnectedSpace K := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  rw [fixedPointProperty_iff_contractibleSpace_of_isCompact hk]
  exact ⟨fun _ ↦ inferInstance, fun _ ↦ contractibleSpace_of_simplyConnectedSpace hk⟩

/-- A locally connected full planar continuum has the fixed-point property
on its boundary precisely when it has empty interior. -/
theorem fixedPointProperty_frontier_iff_interior_eq_empty (hk : IsCompact K) (hc : IsConnected K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] :
    FixedPointProperty (frontier K) ↔ interior K = ∅ := by
  have := locallyPathConnectedSpace_frontier_of_isPreconnected_compl hk hc.isPreconnected hu
  exact (fixedPointProperty_iff_contractibleSpace_of_isCompact
    (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset)).trans
    (contractibleSpace_frontier_iff_interior_eq_empty hk hc hu)

/-- A set containing an open disc contains an embedded circle. -/
theorem interior_eq_empty_of_noSimpleClosedCurve (hn : NoSimpleClosedCurve K) : interior K = ∅ := by
  refine not_nonempty_iff_eq_empty.mp fun hi ↦ ?_
  let hC : CompactSpace Circle := Circle.compactSpace
  obtain ⟨g, hg⟩ := @exists_closedEmbedding_of_nonempty_interior Circle ℂ _ hC _ _ _ hi
    (f := fun z : Circle ↦ (z : ℂ)) continuous_subtypeVal Circle.coe_injective
  exact hn ⟨g, hg.continuous⟩ hg.injective

/-- A compact plane set is a dendrite precisely when it is a locally
connected continuum with empty interior and connected complement. -/
theorem dendriteSpace_iff_of_isCompact (hk : IsCompact K) :
    DendriteSpace K ↔ IsConnected K ∧ LocallyConnectedSpace K ∧
      IsPreconnected Kᶜ ∧ interior K = ∅ := by
  have := isCompact_iff_compactSpace.mp hk
  constructor
  · intro h
    have := h.2.2.2.1
    obtain ⟨hc, hu⟩ := (fixedPointProperty_iff_isConnected_and_compl hk).mp h.fixedPointProperty
    exact ⟨hc, inferInstance, hu, interior_eq_empty_of_noSimpleClosedCurve h.2.2.2.2⟩
  · rintro ⟨hc, hl, hu, hi⟩
    have := isConnected_iff_connectedSpace.mp hc
    have := (dimAtMostOneSpace_iff_interior_eq_empty hk).mpr hi
    exact ⟨inferInstance, inferInstance, inferInstance, hl,
      PolishSpaces.fixedPointProperty_iff_noSimpleClosedCurve.mp
        (fixedPointProperty_of_isPreconnected_compl hk hc hu)⟩

/-- A full locally connected continuum and its boundary are dendrites
under exactly the same condition. -/
theorem dendriteSpace_frontier_iff_interior_eq_empty (hk : IsCompact K) (hc : IsConnected K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] :
    DendriteSpace (frontier K) ↔ interior K = ∅ := by
  refine ⟨fun h ↦ (fixedPointProperty_frontier_iff_interior_eq_empty hk hc hu).mp
    h.fixedPointProperty, fun hi ↦ ?_⟩
  rw [frontier, hk.isClosed.closure_eq, hi, sdiff_empty]
  exact (dendriteSpace_iff_of_isCompact hk).mpr ⟨hc, inferInstance, hu, hi⟩

end TopologyByExample
