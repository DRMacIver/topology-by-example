/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Links.Directions
public import TopologyByExample.Theorems.PL.Surface.Fans

/-!
# Connectivity and purity of vertex links in dimension three

Simple connectivity of the spaces of directions at vertices and edges
supplies the graph connectivity needed to propagate a marking of triangles
throughout a vertex link. In a pure three-dimensional complex with paired
triangles, this leaves only the Euler formula to check for sphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

namespace Surface

variable {V : Type*} [Finite V] [DecidableEq V] (K : PreAbstractSimplicialComplex V)

/-- A vertex link has connected vertex graph when all spaces of directions are
simply connected. -/
theorem vertex_link_connected
    (hsc : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p)))
    (v : V) (hv : {v} ∈ K) : VerticesConnected (link K {v}) := by
  let p : K.faces := ⟨{v}, hv⟩
  let := Fintype.ofFinite ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)
  have := hsc p
  exact VerticesConnected.vertex_of_preconnected p (card_singleton _) inferInstance

/-- An edge link has connected vertex graph when all spaces of directions are
simply connected. -/
theorem edge_link_connected
    (hsc : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p)))
    (e : Finset V) (he : e ∈ cells K 2) : VerticesConnected (link K e) := by
  let p : K.faces := ⟨e, (mem_cells.mp he).1⟩
  let := Fintype.ofFinite ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)
  exact VerticesConnected.edge_of_simplyConnected p (mem_cells.mp he).2 (hsc p)

/-- The link of each vertex has connected dual graph. -/
theorem link_dualConnected
    (hpure : ∀ s ∈ K, ∃ t ∈ K, t.card = 4 ∧ s ⊆ t)
    (hsc : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p)))
    (v : V) (hv : {v} ∈ K) : DualConnected (cells (link K {v}) 3) := by
  apply (vertex_link_connected K hsc v hv).dualConnected (pure_link K hpure v)
  intro x hx
  obtain ⟨_, hd, hK⟩ := mem_link.mp hx
  rw [link_link hd.symm]
  apply edge_link_connected K hsc
  exact mem_cells.mpr ⟨hK, by rw [card_union_of_disjoint hd.symm, card_singleton, card_singleton]⟩

/-- The connectivity test for a spherical surface holds on each vertex link
of a pure three-dimensional complex with paired triangles and simply connected
spaces of directions. -/
theorem link_connected
    (hpure : ∀ s ∈ K, ∃ t ∈ K, t.card = 4 ∧ s ⊆ t)
    (hpair : ∀ s ∈ cells K 3, (above (cells K 4) s).card = 2)
    (hsc : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p)))
    (v : V) (hv : {v} ∈ K) :
    ∀ A : Finset (Finset V), A ⊆ cells (link K {v}) 3 → A.Nonempty →
      A ≠ cells (link K {v}) 3 → ∃ e ∈ cells (link K {v}) 2, (above A e).card = 1 :=
  (link_dualConnected K hpure hsc v hv).exposed_edge (paired_link K hpair v)

end Surface

/-- In dimension three, purity, paired triangles, simple connectivity of all
spaces of directions and the Euler characteristic of the vertex link suffice
for the link to be a spherical surface. -/
theorem SphericalSurface.of_directions {V : Type*} [Finite V] [DecidableEq V]
    (K : PreAbstractSimplicialComplex V)
    (hpure : ∀ s ∈ K, ∃ t ∈ K, t.card = 4 ∧ s ⊆ t)
    (hpair : ∀ s ∈ cells K 3, (above (cells K 4) s).card = 2)
    (hsc : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p)))
    (v : V) (hv : {v} ∈ K)
    (heuler : #(cells (link K {v}) 1) + #(cells (link K {v}) 3) =
      #(cells (link K {v}) 2) + 2) : SphericalSurface (link K {v}) :=
  ⟨Surface.pure_link K hpure v, Surface.paired_link K hpair v,
    Surface.link_connected K hpure hpair hsc v hv, heuler⟩

end TopologyByExample.PL
