/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCuts
public import TopologyByExample.Theorems.Collectionwise

/-!
# Separating closed discrete sets

Once the selected vertices have disjoint stars, it suffices to remove
the selected isolated points and give each of them a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Topology Space

variable {V : Type} {A : Data V} {Y : Set A.Space}

private def expand (Y : Set A.Space) (f : V → ℕ) : A.Space → Set A.Space
  | vertex x => A.star x (f x) \ (Y \ A.vertices)
  | edge e => {edge e}

private theorem expand_open (hc : IsClosed Y) (hd : IsDiscrete Y) (f : V → ℕ)
    (p : A.Space) : IsOpen (expand Y f p) ∧ p ∈ expand Y f p := by
  cases p with
  | vertex x =>
    exact ⟨(A.isOpen_star _ _).sdiff (isClosed_of_subset_discrete_closed sdiff_subset hd hc),
      vertex_mem_star.mpr rfl, fun h ↦ h.2 (A.vertex_mem_vertices x)⟩
  | edge e => exact ⟨A.isOpen_edge e, rfl⟩

private theorem expand_disjoint {f : V → ℕ} (h : A.Cuts (A.labels Y) f) :
    Pairwise (fun p q : Y ↦ Disjoint (expand Y f p.val) (expand Y f q.val)) := by
  rintro ⟨x | e, hx⟩ ⟨y | d, hy⟩ hn
  · exact (h.disjoint hx hy (fun he ↦ hn (Subtype.ext (congrArg vertex he)))).mono
      sdiff_subset sdiff_subset
  · exact disjoint_singleton_right.mpr fun hm ↦ hm.2 ⟨hy, A.edge_notMem_vertices d⟩
  · exact disjoint_singleton_left.mpr fun hm ↦ hm.2 ⟨hx, A.edge_notMem_vertices e⟩
  exact disjoint_singleton.mpr fun he ↦ hn (Subtype.ext he)

/-- Disjoint expansions of closed discrete sets are decided by their vertices. -/
theorem expands_iff (hc : IsClosed Y) (hd : IsDiscrete Y) :
    Expands Y ↔ A.Separated (A.labels Y) := by
  refine ⟨separated_of_expands, ?_⟩
  rintro ⟨f, hf⟩
  exact ⟨fun p ↦ expand Y f p.val, fun p ↦ expand_open hc hd f p.val, expand_disjoint hf⟩

variable (A)

/-- Disjoint expansions of any subfamily of vertices. -/
theorem expands_vertices_iff (S : Set V) :
    Expands ((vertex : V → A.Space) '' S) ↔ A.Separated S := by
  rw [expands_iff (A.isClosed_vertex_image S)
    (A.isDiscrete_vertices.mono (image_subset_range _ _)), labels_image]

/-- A single cutoff assignment for all vertices suffices for every closed discrete set. -/
theorem collectionwiseHausdorff_iff :
    CollectionwiseHausdorffSpace A.Space ↔ A.Separated univ := by
  constructor
  · intro hc
    obtain ⟨U, hu, hv, hd⟩ := hc.expand _ A.isClosed_vertices A.isDiscrete_vertices
    rw [← A.labels_vertices]
    exact separated_of_expands ⟨U, fun i ↦ ⟨hu i, hv i⟩, hd⟩
  intro hs
  refine ⟨fun Y hc hd ↦ ?_⟩
  obtain ⟨U, hu, hh⟩ := (expands_iff hc hd).mpr (hs.mono (subset_univ _))
  exact ⟨U, fun p ↦ (hu p).1, fun p ↦ (hu p).2, hh⟩

end TopologyByExample.MooreGraphs.Data
