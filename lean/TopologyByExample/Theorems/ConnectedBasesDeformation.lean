/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedNeighbourhoodLocus
import Mathlib.Topology.Compactness.Compact

/-!
# Connected neighbourhoods along a deformation

Suppose a deformation joins the identity to a map factoring
through another space. At any point fixed throughout, a connected
neighbourhood basis in the intermediate space gives one in the
original space. A retraction gives the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]
  {f : X → Y} {g : Y → X} {x : X}

/-- A point of a retract inherits a connected neighbourhood basis
from its image in the original space. -/
theorem HasConnectedBasisAt.of_section (h : HasConnectedBasisAt (f x))
    (hf : Continuous f) (hg : Continuous g) (he : LeftInverse g f) : HasConnectedBasisAt x := by
  intro U hu
  have hx : g ⁻¹' U ∈ 𝓝 (f x) :=
    hg.continuousAt.preimage_mem_nhds (by rwa [he x])
  obtain ⟨V, hv, hp, hs⟩ := h _ hx
  refine ⟨_, ?_, hp.image g hg.continuousOn, image_subset_iff.mpr hs⟩
  exact mem_of_superset (hf.continuousAt.preimage_mem_nhds hv)
    fun y hy ↦ ⟨f y, hy, he y⟩

/-- Lift a connected neighbourhood basis along a deformation
from a composite to the identity, at a point fixed throughout.
The parameter may be any compact connected space. -/
theorem HasConnectedBasisAt.of_deformation [CompactSpace T] [PreconnectedSpace T]
    (h : HasConnectedBasisAt (f x)) (hf : Continuous f) (hg : Continuous g)
    {H : T × X → X} (hh : Continuous H) {a b : T}
    (ha : ∀ y, H (a, y) = g (f y)) (hb : ∀ y, H (b, y) = y)
    (hx : ∀ t, H (t, x) = x) : HasConnectedBasisAt x := by
  intro U hu
  obtain ⟨V, hv, ho, hU⟩ := mem_nhds_iff.mp hu
  have hgx : g (f x) = x := (ha x).symm.trans (hx a)
  obtain ⟨W, hw, hp, hs⟩ := h (g ⁻¹' V)
    (hg.continuousAt.preimage_mem_nhds (by rw [hgx]; exact ho.mem_nhds hU))
  obtain ⟨D, F, _, hF, hD, hF', hd⟩ := generalized_tube_lemma
    (isCompact_univ (X := T)) (isCompact_singleton (x := x)) (ho.preimage hh)
    (by
      rintro ⟨t, y⟩ ⟨_, hy⟩
      obtain rfl : y = x := hy
      exact show H (t, y) ∈ V by rwa [hx])
  refine ⟨connectedComponentIn V x, ?_, isPreconnected_connectedComponentIn,
    (connectedComponentIn_subset V x).trans hv⟩
  have ht : g '' W ⊆ connectedComponentIn V x :=
    (hp.image g hg.continuousOn).subset_connectedComponentIn
      ⟨_, mem_of_mem_nhds hw, hgx⟩ (image_subset_iff.mpr hs)
  filter_upwards [hF.mem_nhds (hF' rfl), hf.continuousAt.preimage_mem_nhds hw] with y hy hy'
  have hy₀ : H (a, y) ∈ connectedComponentIn V x := by
    rw [ha]
    exact ht ⟨_, hy', rfl⟩
  rw [connectedComponentIn_eq hy₀]
  have ht' : Continuous (fun t ↦ H (t, y)) := hh.comp (continuous_id.prodMk continuous_const)
  exact (isPreconnected_range ht').subset_connectedComponentIn (mem_range_self a)
    (range_subset_iff.mpr (fun t ↦ hd ⟨hD (mem_univ t), hy⟩)) ⟨b, hb y⟩

end TopologyByExample
