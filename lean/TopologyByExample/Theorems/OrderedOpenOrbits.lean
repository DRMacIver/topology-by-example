/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.CutPoints

/-!
# Open orbits in compact generalized ordered spaces

Each connected component lies in one orbit, hence is homogeneous. If it contained two
different points, an intermediate point would be a cut point of the component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.OpenOrbitsSpace

variable {X : Type*} [TopologicalSpace X]

/-- If every orbit is open, each orbit is also closed. -/
theorem clopen_orbit [OpenOrbitsSpace X] (x : X) :
    IsClopen {y : X | ∃ e : X ≃ₜ X, e x = y} := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_), out x⟩
  refine Filter.mem_of_superset ((out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
  rintro _ ⟨g, rfl⟩ ⟨f, hf⟩
  exact hy ⟨f.trans g.symm, by simp [hf]⟩

/-- Every connected component of a space with open orbits is homogeneous. -/
theorem homogeneous_component [OpenOrbitsSpace X] (p : X) :
    HomogeneousSpace (connectedComponent p) := by
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨e, he⟩ := (clopen_orbit x).connectedComponent_subset
    ⟨Homeomorph.refl X, rfl⟩ ((connectedComponent_eq hx) ▸ hy : y ∈ connectedComponent x)
  have hs (z : X) : z ∈ connectedComponent p ↔ e z ∈ connectedComponent p := by
    conv_lhs => rw [connectedComponent_eq hx]
    conv_rhs => rw [connectedComponent_eq hy, ← he]
    exact ⟨fun h ↦ e.continuous.mapsTo_connectedComponent x h,
      fun h ↦ by simpa using e.symm.continuous.mapsTo_connectedComponent (e x) h⟩
  exact ⟨e.subtype hs, Subtype.ext he⟩

private theorem subsingleton_of_order [LinearOrder X] [OrderClosedTopology X] [CompactSpace X]
    [PreconnectedSpace X] [HomogeneousSpace X] : Subsingleton X := by
  by_contra! ht
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨c, -, hcb, hac⟩ := isPreconnected_univ (Iio b) (Ioi a) isOpen_Iio isOpen_Ioi
    (fun x _ ↦ (lt_or_ge x b).imp_right hab.trans_le) ⟨a, mem_univ _, hab⟩ ⟨b, mem_univ _, hab⟩
  apply ForbiddenTriples.noCutPoint_of_compact_homogeneous (X := X)
  refine ⟨c, fun h ↦ ?_⟩
  obtain ⟨d, -, hdc, hcd⟩ := h (Iio c) (Ioi c) isOpen_Iio isOpen_Ioi
    (fun _ hx ↦ lt_or_gt_of_ne hx) ⟨a, ne_of_lt hac, hac⟩ ⟨b, ne_of_gt hcb, hcb⟩
  exact lt_asymm hdc hcd

/-- Open orbits on a compact GO-space force total disconnectedness. -/
theorem totallyDisconnected_of_compact_go [CompactSpace X] [GeneralizedOrderedSpace X]
    [OpenOrbitsSpace X] : TotallyDisconnectedSpace X := by
  obtain ⟨o, ho⟩ := LocalHomotopy.orderable_of_compact_go (X := X)
  refine totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr fun p ↦ ?_
  have : CompactSpace (connectedComponent p) :=
    isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  have : PreconnectedSpace (connectedComponent p) :=
    Subtype.preconnectedSpace isPreconnected_connectedComponent
  have := homogeneous_component p
  exact (subsingleton_coe _).mp subsingleton_of_order

end TopologyByExample.OpenOrbitsSpace
