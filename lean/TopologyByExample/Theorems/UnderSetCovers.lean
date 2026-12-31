/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnderSet

/-!
# Compact intersections and disjoint covers after adjoining a point

In the presence of isolated points off the prescribed subset, any
saturated set containing the new point has open complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UnderSet

open Point

variable {X : Type*} [TopologicalSpace X] {D : Set X}

theorem dispersion [TotallyDisconnectedSpace X] : HasCountableDispersionSet (Point D) := by
  refine ⟨{root}, countable_singleton _, ?_⟩
  have hr : ({root}ᶜ : Set (Point D)) = old '' (univ : Set X) := by
    ext p
    cases p <;> simp
  rw [hr]
  exact embedding.isEmbedding.isTotallyDisconnected_image.mpr
    TotallyDisconnectedSpace.isTotallyDisconnected_univ

theorem compact_old {K : Set (Point D)} (hk : IsCompact K) (hn : root ∉ K) :
    IsCompact (old ⁻¹' K) := by
  rw [embedding.isEmbedding.isCompact_iff]
  rwa [image_preimage_eq_of_subset (show K ⊆ range old by
    rintro (x | _) hx
    · exact mem_range_self _
    exact (hn hx).elim)]

variable (hi : ∀ x ∉ D, IsOpen ({x} : Set X))

include hi

theorem isolated {p : Point D} {U : Set (Point D)}
    (hr : root ∈ U) (hd : D ⊆ old ⁻¹' U) (hp : p ∉ U) : IsOpen ({p} : Set (Point D)) := by
  cases p with
  | root => exact (hp hr).elim
  | old x => simpa using (embedding (D := D)).isOpenMap {x} (hi x fun hx ↦ hp (hd hx))

theorem closed_of_root {K : Set (Point D)} (hr : root ∈ K) (hs : IsSaturated K) :
    IsClosed K := by
  have hd : D ⊆ old ⁻¹' K := fun _ hx ↦ isSaturated_iff_forall_specLE.mp hs _
    hr _ (specLE_iff_specializes.mpr (below hx))
  exact isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦
    ⟨{p}, singleton_subset_iff.mpr hp, isolated hi hr hd hp, rfl⟩)

theorem coherent [T2Space X] : CoherentSpace (Point D) := by
  constructor
  intro K L hk hs hl ht
  by_cases hK : root ∈ K
  · exact hl.inter_left (closed_of_root hi hK hs)
  by_cases hL : root ∈ L
  · exact hk.inter_right (closed_of_root hi hL ht)
  have hc := ((compact_old hk hK).inter_right (compact_old hl hL).isClosed).image
    (embedding (D := D)).continuous
  rw [← preimage_inter, image_preimage_eq_of_subset] at hc
  · exact hc
  rintro (x | _) h
  · exact mem_range_self _
  exact (hK h.1).elim

theorem ultra : UltraparacompactSpace (Point D) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hr⟩ := mem_sUnion.mp (show (root : Point D) ∈ ⋃₀ U by rw [hc]; trivial)
  let W := insert V ((fun x ↦ {x}) '' Vᶜ)
  refine ⟨fun _ ↦ W, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hv
    exact isolated hi hr ((ho _ hv).2 hr) hx
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases h : x ∈ V
    · exact ⟨V, mem_insert _ _, h⟩
    exact ⟨{x}, Or.inr ⟨x, h, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, _, rfl⟩)
    · exact ⟨_, hv, Subset.rfl⟩
    obtain ⟨T, ht, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
    exact ⟨T, ht, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨(rfl | ⟨y, hy, rfl⟩), h⟩ _ ⟨(rfl | ⟨z, hz, rfl⟩), k⟩
    · rfl
    · exact (hz ((mem_singleton_iff.mp k) ▸ h)).elim
    · exact (hy ((mem_singleton_iff.mp h) ▸ k)).elim
    rw [← mem_singleton_iff.mp h, ← mem_singleton_iff.mp k]

end TopologyByExample.UnderSet
