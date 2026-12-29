/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Link

/-!
# Vertices and neighbours of a finite complex

Test connectivity by propagating predicates across edges. Deleting one vertex removes
its occurrences from the neighbour sets of every remaining vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {a b v : V}

/-- The other vertices that span an edge together with the given vertex. -/
def neighbors (K : PreAbstractSimplicialComplex V) (a : V) : Finset V := by
  classical
  letI := Fintype.ofFinite V
  exact univ.filter fun b ↦ b ≠ a ∧ ({a, b} : Finset V) ∈ K

/-- Adjacent vertices are distinct and span an edge. -/
@[simp] theorem mem_neighbors : b ∈ neighbors K a ↔ b ≠ a ∧ ({a, b} : Finset V) ∈ K := by
  classical
  simp only [neighbors, mem_filter, mem_univ, true_and]

/-- Adjacent vertices lie in the complex. -/
theorem singleton_mem_of_neighbor (h : b ∈ neighbors K a) : {b} ∈ K :=
  face_of_subset (mem_neighbors.mp h).2 (singleton_subset_iff.mpr
    (mem_insert_of_mem (mem_singleton_self b))) (singleton_nonempty _)

/-- Adjacency is symmetric. -/
theorem neighbor_symm (h : b ∈ neighbors K a) : a ∈ neighbors K b :=
  mem_neighbors.mpr ⟨(mem_neighbors.mp h).1.symm, by rw [pair_comm]; exact (mem_neighbors.mp h).2⟩

/-- Neighbours are exactly the vertices of the link. -/
theorem mem_neighbors_iff_link : b ∈ neighbors K a ↔ {b} ∈ link K {a} := by
  rw [mem_neighbors, mem_link_singleton, mem_singleton, and_iff_right (singleton_nonempty _),
    ne_comm]

/-- Passing to the deletion erases exactly the deleted vertex from the neighbour list. -/
theorem neighbors_deletion (K : PreAbstractSimplicialComplex V) (h : a ≠ v) :
    neighbors (deletion K v) a = (neighbors K a).erase v := by
  ext b
  rw [mem_neighbors, mem_deletion, mem_insert, mem_singleton, not_or, mem_erase,
    mem_neighbors, and_iff_right h.symm, eq_comm (a := v)]
  exact ⟨fun g ↦ ⟨g.2.2, g.1, g.2.1⟩, fun g ↦ ⟨g.2.1, g.2.2, g.1⟩⟩

/-- The number of neighbours equals the number of vertices of the link. -/
theorem card_neighbors_link (K : PreAbstractSimplicialComplex V) (a : V) :
    #(neighbors K a) = #(cells (link K {a}) 1) := by
  refine card_bij (fun x _ ↦ {x}) ?_ ?_ ?_
  · exact fun x hx ↦ mem_cells.mpr ⟨mem_neighbors_iff_link.mp hx, card_singleton _⟩
  · exact fun _ _ _ _ h ↦ singleton_injective h
  · intro s hs
    obtain ⟨hsK, hs1⟩ := mem_cells.mp hs
    obtain ⟨x, rfl⟩ := card_eq_one.mp hs1
    exact ⟨x, mem_neighbors_iff_link.mpr hsK, rfl⟩

/-- The degree of a vertex is the number of incident edges. -/
theorem card_neighbors (K : PreAbstractSimplicialComplex V) (a : V) :
    #(neighbors K a) = #(above (cells K 2) {a}) := by
  rw [card_neighbors_link, card_cells_link K _ (by decide), card_singleton]

/-- A predicate on the vertices preserved when crossing an edge. -/
def EdgeStable (K : PreAbstractSimplicialComplex V) (P : V → Prop) : Prop :=
  ∀ a b, b ∈ neighbors K a → P a → P b

/-- Every predicate stable along edges which holds somewhere holds everywhere. -/
def VerticesConnected (K : PreAbstractSimplicialComplex V) : Prop :=
  ∀ P : V → Prop, EdgeStable K P → ∀ a b, {a} ∈ K → {b} ∈ K → P a → P b

/-- A predicate preserved by edges in a deletion and true at every neighbour
extends to the missing vertex. -/
theorem EdgeStable.extend_vertex {P : V → Prop} (hp : EdgeStable (deletion K v) P)
    (hn : ∀ x ∈ neighbors K v, P x) : EdgeStable K (fun x ↦ x = v ∨ P x) := by
  intro x y hxy hx
  by_cases hyv : y = v
  · exact Or.inl hyv
  apply Or.inr
  by_cases hxv : x = v
  · exact hn y (hxv ▸ hxy)
  apply hp x y _ (hx.resolve_left hxv)
  rw [neighbors_deletion K hxv]
  exact mem_erase.mpr ⟨hyv, hxy⟩

/-- To propagate a predicate after deleting a vertex it suffices to know it on
all the neighbours of that vertex. -/
theorem VerticesConnected.of_neighbors (h : VerticesConnected K) (hv : {v} ∈ K)
    {P : V → Prop} (hp : EdgeStable (deletion K v) P) (hn : ∀ x ∈ neighbors K v, P x)
    (b : V) (hb : {b} ∈ deletion K v) : P b := by
  exact (h _ (hp.extend_vertex hn) v b hv hb.1 (.inl rfl)).resolve_left
    (fun he ↦ hb.2 (mem_singleton.mpr he.symm))

/-- A nonempty finite simplicial graph forming one cycle. -/
structure SphericalCurve (K : PreAbstractSimplicialComplex V) : Prop where
  /-- The graph has at least one vertex. -/
  nonempty : ∃ v : V, {v} ∈ K
  /-- The graph has only vertices and edges. -/
  rank : ∀ s ∈ K, s.card ≤ 2
  /-- Exactly two edges issue from each vertex. -/
  degree : ∀ v : V, {v} ∈ K → #(neighbors K v) = 2
  /-- The vertices are connected by paths of edges. -/
  connected : VerticesConnected K

/-- A cycle has two distinct neighbours at every vertex. -/
theorem SphericalCurve.two_neighbors (h : SphericalCurve K) (hv : {v} ∈ K) :
    ∃ a b : V, a ≠ b ∧ neighbors K v = {a, b} :=
  card_eq_two.mp (h.degree v hv)

/-- The link of a vertex in a cycle consists just of its two neighbours. -/
theorem SphericalCurve.mem_link_iff (h : SphericalCurve K) (hn : neighbors K v = {a, b})
    (s : Finset V) : s ∈ link K {v} ↔ s = {a} ∨ s = {b} := by
  have hm (x : V) : {x} ∈ link K {v} ↔ x = a ∨ x = b := by
    rw [← mem_neighbors_iff_link, hn, mem_insert, mem_singleton]
  constructor
  · intro hs
    obtain ⟨hne, hvs, hface⟩ := mem_link_singleton.mp hs
    have hx := h.rank _ hface
    rw [card_insert_of_notMem hvs] at hx
    have := card_pos.mpr hne
    obtain ⟨x, rfl⟩ := card_eq_one.mp (show #s = 1 by omega)
    exact ((hm _).mp hs).imp (congrArg singleton) (congrArg singleton)
  · rintro (rfl | rfl)
    · exact (hm _).mpr (.inl rfl)
    · exact (hm _).mpr (.inr rfl)

end TopologyByExample.PL
