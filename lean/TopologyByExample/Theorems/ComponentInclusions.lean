/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Regular

/-!
# Which subspaces give the same space of connected components?

A continuous map induces a bijection on components exactly when
the preimage of each component is nonempty and connected. For
compact Hausdorff spaces this is a homeomorphism on component
spaces. An inclusion can be checked by intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {S K : Set X}

/-- Characterise maps giving bijections on connected components. -/
theorem bijective_connectedComponentsMap_iff (hf : Continuous f) :
    Bijective hf.connectedComponentsMap ↔
      ∀ y : Y, IsConnected (f ⁻¹' connectedComponent y) := by
  constructor
  · rintro ⟨hi, hs⟩ y
    obtain ⟨a, ha⟩ := hs (ConnectedComponents.mk y)
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
    have he : f ⁻¹' connectedComponent y = connectedComponent x := by
      ext z
      rw [mem_preimage, ← ConnectedComponents.coe_eq_coe', ← ConnectedComponents.coe_eq_coe',
        ← ha, ← hf.connectedComponentsMap_mk, hi.eq_iff]
    rw [he]
    exact isConnected_connectedComponent
  intro h
  constructor
  · intro a b
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
    obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe b
    simp only [hf.connectedComponentsMap_mk, ConnectedComponents.coe_eq_coe']
    exact fun hz ↦ (h (f y)).subset_connectedComponent (show y ∈ f ⁻¹' connectedComponent (f y)
      from mem_connectedComponent) hz
  intro a
  obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe a
  obtain ⟨x, hx⟩ := (h y).nonempty
  exact ⟨ConnectedComponents.mk x, ConnectedComponents.coe_eq_coe'.mpr hx⟩

/-- A component bijection between compact Hausdorff spaces preserves
the topology of the component quotient. -/
theorem isHomeomorph_connectedComponentsMap_iff [CompactSpace X] [CompactSpace Y]
    [T2Space Y] (hf : Continuous f) :
    IsHomeomorph hf.connectedComponentsMap ↔ ∀ y : Y, IsConnected (f ⁻¹' connectedComponent y) := by
  rw [isHomeomorph_iff_continuous_bijective, bijective_connectedComponentsMap_iff,
    and_iff_right hf.connectedComponentsMap_continuous]

/-- A compact subspace has the same component space by inclusion iff
it meets every component in a connected nonempty subset. -/
theorem isHomeomorph_connectedComponentsMap_inclusion_iff [T2Space X]
    (hs : IsCompact S) (hk : IsCompact K) (h : S ⊆ K) :
    IsHomeomorph (continuous_inclusion h).connectedComponentsMap ↔
      ∀ x ∈ K, IsConnected (connectedComponentIn K x ∩ S) := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  rw [isHomeomorph_connectedComponentsMap_iff, Subtype.forall]
  refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
  have he : Subtype.val '' (inclusion h ⁻¹' connectedComponent (⟨x, hx⟩ : K)) =
      connectedComponentIn K x ∩ S := by
    rw [connectedComponentIn_eq_image hx]
    ext y
    refine ⟨?_, ?_⟩
    · rintro ⟨z, hz, rfl⟩
      exact ⟨⟨inclusion h z, hz, rfl⟩, z.property⟩
    rintro ⟨⟨z, hz, rfl⟩, hy⟩
    exact ⟨⟨z.val, hy⟩, hz, rfl⟩
  rw [← he, IsConnected, IsConnected, image_nonempty, IsInducing.subtypeVal.isPreconnected_image]

end TopologyByExample
