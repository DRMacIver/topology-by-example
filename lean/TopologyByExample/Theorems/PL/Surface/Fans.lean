/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Closed
public import TopologyByExample.Theorems.PL.Cycles.Neighbors

/-!
# Dual connectivity from the links of vertices

When the triangles around each vertex form a connected fan, every marking
preserved across edges is constant around each vertex. It is then constant
throughout a pure two-dimensional complex with connected vertex graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching Surface

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {A : Finset (Finset V)} {x y : V} {t : Finset V}

namespace Surface

private theorem other_vertex (ht : t ∈ cells K 3) (hx : x ∈ t) :
    ∃ y ∈ t, {y} ∈ link K {x} := by
  obtain ⟨htK, ht3⟩ := mem_cells.mp ht
  obtain ⟨y, hyt, hy⟩ := exists_mem_notMem_of_card_lt_card
    (show #({x} : Finset V) < #t by rw [card_singleton, ht3]; decide)
  exact ⟨y, hyt, mem_neighbors_iff_link.mp (mem_neighbors.mpr
    ⟨fun h ↦ hy (mem_singleton.mpr h),
      face_of_subset htK (insert_subset hx (singleton_subset_iff.mpr hyt))
        (insert_nonempty _ _)⟩)⟩

omit [DecidableEq V] in
private theorem marked_of_pair (hs : Saturated A (cells K 3))
    (hr : ∃ r ∈ A, x ∈ r ∧ y ∈ r) (ht : t ∈ cells K 3)
    (hx : x ∈ t) (hy : y ∈ t) (hne : x ≠ y) : t ∈ A := by
  classical
  obtain ⟨r, hr, hxr, hyr⟩ := hr
  exact hs _ hr t ht {x, y} (card_pair_eq_two_iff.mpr hne)
    (insert_subset hxr (singleton_subset_iff.mpr hyr))
    (insert_subset hx (singleton_subset_iff.mpr hy))

private theorem marked_stable (hs : Saturated A (cells K 3)) (x : V) :
    EdgeStable (link K {x}) (fun y ↦ ∃ r ∈ A, x ∈ r ∧ y ∈ r) := by
  intro y z hyz h
  obtain ⟨hzy, hlink⟩ := mem_neighbors.mp hyz
  obtain ⟨_, hx, ht⟩ := mem_link_singleton.mp hlink
  rw [mem_insert, mem_singleton, not_or] at hx
  have ht' : ({x, y, z} : Finset V) ∈ cells K 3 :=
    mem_cells.mpr ⟨ht, card_triple_eq_three_iff.mpr ⟨hx.1, hx.2, hzy.symm⟩⟩
  have hmem := marked_of_pair hs h ht' (mem_insert_self _ _)
    (mem_insert_of_mem (mem_insert_self _ _)) hx.1
  exact ⟨_, hmem, mem_insert_self _ _, mem_insert_of_mem
    (mem_insert_of_mem (mem_singleton_self _))⟩

/-- A marking stable across edges is constant on the star of a vertex
with connected link. -/
theorem Saturated.incident (hs : Saturated A (cells K 3)) (hsub : A ⊆ cells K 3)
    (hl : VerticesConnected (link K {x})) (hx : ∃ r ∈ A, x ∈ r)
    (ht : t ∈ cells K 3) (hxt : x ∈ t) : t ∈ A := by
  obtain ⟨r, hr, hxr⟩ := hx
  obtain ⟨y, hyr, hyl⟩ := other_vertex (hsub hr) hxr
  obtain ⟨z, hzt, hzl⟩ := other_vertex ht hxt
  have hz := hl _ (marked_stable hs x) y z hyl hzl ⟨_, hr, hxr, hyr⟩
  exact marked_of_pair hs hz ht hxt hzt (mem_neighbors.mp (mem_neighbors_iff_link.mpr hzl)).1.symm

end Surface

/-- A pure two-dimensional complex with connected vertex graph and
connected vertex links has connected dual graph. -/
theorem VerticesConnected.dualConnected (h : VerticesConnected K)
    (hpure : ∀ t ∈ K, ∃ s ∈ K, s.card = 3 ∧ t ⊆ s)
    (hlinks : ∀ x : V, {x} ∈ K → VerticesConnected (link K {x})) :
    DualConnected (cells K 3) := by
  intro A hsub hne hs
  obtain ⟨r, hr⟩ := hne
  obtain ⟨x, hxr⟩ := face_nonempty (mem_cells.mp (hsub hr)).1
  have hxK := face_of_subset (mem_cells.mp (hsub hr)).1
    (singleton_subset_iff.mpr hxr) (singleton_nonempty _)
  have hstable : EdgeStable K (fun y ↦ ∃ t ∈ A, y ∈ t) := by
    intro a b hab ha
    obtain ⟨t, ht, ht3, hat⟩ := hpure _ (mem_neighbors.mp hab).2
    obtain ⟨hat', hbt⟩ := insert_subset_iff.mp hat
    have hlink := hlinks a (singleton_mem_of_neighbor (neighbor_symm hab))
    exact ⟨t, hs.incident hsub hlink ha (mem_cells.mpr ⟨ht, ht3⟩) hat',
      singleton_subset_iff.mp hbt⟩
  refine Subset.antisymm hsub ?_
  intro s hs'
  obtain ⟨y, hys⟩ := face_nonempty (mem_cells.mp hs').1
  have hyK := face_of_subset (mem_cells.mp hs').1
    (singleton_subset_iff.mpr hys) (singleton_nonempty _)
  exact hs.incident hsub (hlinks y hyK) (h _ hstable x y hxK hyK ⟨r, hr, hxr⟩) hs' hys

omit [DecidableEq V] in
/-- Every proper nonempty family of triangles in a connected dual graph
with paired edges leaves some edge exposed. -/
theorem Surface.DualConnected.exposed_edge (hdual : DualConnected (cells K 3))
    (hpaired : ∀ e ∈ cells K 2, (above (cells K 3) e).card = 2) :
    ∀ A : Finset (Finset V), A ⊆ cells K 3 → A.Nonempty → A ≠ cells K 3 →
      ∃ e ∈ cells K 2, (above A e).card = 1 := by
  intro A hsub hne hn
  obtain ⟨t, ht, s, hs, e, he, het, hes, hs'⟩ :=
    hdual.cross hsub hne hn
  have heK := mem_cells.mpr ⟨face_of_subset (mem_cells.mp hs).1 hes
    (card_pos.mp (by rw [he]; decide)), he⟩
  have hss : above A e ⊂ above (cells K 3) e := by
    refine (Finset.ssubset_iff_of_subset (above_mono hsub e)).mpr ?_
    exact ⟨s, mem_above.mpr ⟨hs, hes⟩, fun g ↦ hs' (mem_above.mp g).1⟩
  have hlt := card_lt_card hss
  rw [hpaired e heK] at hlt
  have hpos : 0 < #(above A e) := card_pos.mpr ⟨t, mem_above.mpr ⟨ht, het⟩⟩
  exact ⟨e, heK, by omega⟩

/-- A formulation of the spherical surface hypotheses using vertex connectivity
both in the complex and in each vertex link. -/
theorem SphericalSurface.of_verticesConnected
    (hpure : ∀ t ∈ K, ∃ s ∈ K, s.card = 3 ∧ t ⊆ s)
    (hpaired : ∀ e ∈ cells K 2, (above (cells K 3) e).card = 2)
    (hconn : VerticesConnected K)
    (hlinks : ∀ x : V, {x} ∈ K → VerticesConnected (link K {x}))
    (heuler : (cells K 1).card + (cells K 3).card = (cells K 2).card + 2) :
    SphericalSurface K :=
  ⟨hpure, hpaired, (hconn.dualConnected hpure hlinks).exposed_edge hpaired, heuler⟩

end TopologyByExample.PL
