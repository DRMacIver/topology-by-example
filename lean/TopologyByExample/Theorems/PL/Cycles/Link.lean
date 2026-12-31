/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cycles.Neighbors
public import TopologyByExample.Theorems.PL.Surface.Sphere
import TopologyByExample.Theorems.PL.Cycles.Rim
import TopologyByExample.Theorems.PL.Surface.Puncture

/-!
# Links on spherical triangulations

Each vertex of the link of a surface vertex has degree two by edge pairing.
Shelling the punctured disk shows that these vertices form a single cycle.
Applying this inside vertex links also determines the edge links of a
triangulated three-manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {v : V} {e : Finset V}

/-- The link of any vertex in a spherical surface consists of a single cycle. -/
theorem SphericalSurface.sphericalCurve_link (h : SphericalSurface K) (hv : {v} ∈ K) :
    SphericalCurve (link K {v}) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨s, hs⟩ := h.deletion_boundary hv
    obtain ⟨x, hx⟩ := card_pos.mp (show 0 < #s by rw [hs.1]; decide)
    exact ⟨x, face_of_subset (mem_cells.mp (h.exposed_iff_link.mp hs)).1
      (singleton_subset_iff.mpr hx) (singleton_nonempty _)⟩
  · intro s hs
    obtain ⟨_, hv, hvs⟩ := mem_link_singleton.mp hs
    obtain ⟨t, _, ht3, hst⟩ := h.pure _ hvs
    have hle := card_le_card hst
    rw [card_insert_of_notMem hv] at hle
    omega
  · intro x hx
    obtain ⟨_, hxv, he⟩ := mem_link.mp hx
    have hm : {v} ∪ ({x} : Finset V) ∈ cells K 2 := by
      refine mem_cells.mpr ⟨he, ?_⟩
      rw [card_union_of_disjoint hxv.symm, card_singleton, card_singleton]
    rw [card_neighbors, card_above_link K hxv (by decide), card_singleton]
    exact h.paired _ hm
  · rw [← h.spanned_rim v]
    exact (h.deletion_shelling hv).rim_connected

/-- If vertex links are spherical surfaces, edge links are cycles. -/
theorem sphericalCurve_of_links (h : ∀ v : V, {v} ∈ K → SphericalSurface (link K {v}))
    (he : e ∈ cells K 2) : SphericalCurve (link K e) := by
  obtain ⟨heK, he2⟩ := mem_cells.mp he
  obtain ⟨x, y, hxy, rfl⟩ := card_eq_two.mp he2
  have hx := face_of_subset heK (singleton_subset_iff.mpr (mem_insert_self _ _))
    (singleton_nonempty _)
  have hy : {y} ∈ link K {x} := mem_link_singleton.mpr
    ⟨singleton_nonempty _, fun hm ↦ hxy (mem_singleton.mp hm), heK⟩
  have hcurve := (h x hx).sphericalCurve_link hy
  have hd : Disjoint ({x} : Finset V) {y} :=
    disjoint_singleton_left.mpr (fun hm ↦ hxy (mem_singleton.mp hm))
  rwa [link_link hd, singleton_union] at hcurve

end TopologyByExample.PL
