/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocalStar.Euler
public import TopologyByExample.Theorems.PL.Links.Directions
public import TopologyByExample.Theorems.PL.Surface.Fans

/-!
# A local criterion for a spherical vertex link

A chart at the barycentre of a vertex or edge gives the required
connectivity at that face. Thus for a vertex link it is enough to
check charts at the barycentres in its open star. The rest of the
complex may have arbitrary dimension and topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open LocalModels Matching

variable {V : Type*} [Fintype V] [DecidableEq V]
  {K : PreAbstractSimplicialComplex V} {v : V}

/-- At a vertex or an edge, a chart of dimension at least three at
its barycentre implies connectivity of the link. -/
theorem link_connected_of_at_barycentre {n : ℕ} (p : K.faces) (hp : p.val.card ≤ 2)
    (h : At (barycentre p) (Fin (n + 3) → ℝ)) : VerticesConnected (link K p.val) := by
  let := Fintype.ofFinite ↥(Set.Iio p ∪ Set.Ioi p)
  have hsc := simplyConnected_of_sphere (directions_of_at_barycentre p h).some
  rcases hp.eq_or_lt with he | hl
  · exact VerticesConnected.edge_of_simplyConnected p he hsc
  · have := card_pos.mpr (face_nonempty p.property)
    exact VerticesConnected.vertex_of_preconnected p (by omega) inferInstance

/-- For a vertex of a finite complex it suffices to check three-dimensional
charts at the barycentres of the faces containing the vertex. -/
theorem spherical_link_of_barycentre_charts (hv : {v} ∈ K)
    (h : ∀ p : K.faces, v ∈ p.val → At (barycentre p) (Fin 3 → ℝ)) :
    SphericalSurface (link K {v}) := by
  refine SphericalSurface.of_verticesConnected ?_ ?_ ?_ ?_
    (vertex_link_euler_of_barycentre_charts hv h)
  · simpa only [card_singleton] using pure_link_of_barycentre_charts
      (p := {v}) (fun p hp _ ↦ h p (singleton_subset_iff.mp hp))
  · intro e he
    obtain ⟨⟨_, hd, ht⟩, he2⟩ := mem_cells.mp he
    rw [card_above_link K hd (by decide), card_singleton]
    have hm : {v} ∪ e ∈ cells K 3 :=
      mem_cells.mpr ⟨ht, by rw [card_union_of_disjoint hd.symm, card_singleton, he2]⟩
    exact triangle_paired_of_barycentre_charts hm
      (fun p hp ↦ h p (hp (mem_union_left _ (mem_singleton_self _))))
  · let p : K.faces := ⟨{v}, hv⟩
    have hp : p.val.card ≤ 2 := (card_singleton v).trans_le (by decide)
    exact link_connected_of_at_barycentre (n := 0) p hp (h p (mem_singleton_self _))
  · intro x hx
    obtain ⟨_, hd, hK⟩ := mem_link.mp hx
    rw [link_link hd.symm]
    let p : K.faces := ⟨{v} ∪ {x}, hK⟩
    apply link_connected_of_at_barycentre (n := 0) p
    · change #({v} ∪ ({x} : Finset V)) ≤ 2
      rw [card_union_of_disjoint hd.symm, card_singleton, card_singleton]
    · exact h p (mem_union_left _ (mem_singleton_self _))

/-- If the open star of a vertex in a finite simplicial complex consists
of three-dimensional manifold points, the link is a spherical surface. -/
theorem spherical_link_of_open_star (hv : {v} ∈ K)
    (h : ∀ x : Realization K, 0 < x.val v → At x (Fin 3 → ℝ)) :
    SphericalSurface (link K {v}) :=
  spherical_link_of_barycentre_charts hv fun p hp ↦ h _ ((barycentre_pos p v).mpr hp)

end TopologyByExample.PL
