/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cycles.Chain
public import TopologyByExample.Theorems.PL.Cycles.Segments
public import TopologyByExample.Theorems.PL.Cycles.Interval
import TopologyByExample.Theorems.SparseTwin014

/-!
# Deleting a vertex from a finite cycle gives an arc

Concatenate the straight traversals of the successive edges of a chain.
Its first edge meets the remaining chain only at their common vertex,
as the weight at the starting vertex vanishes on the remaining chain.
The resulting arc is a cone on the link of the deleted vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open scoped unitInterval

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {a b v : V}

/-- Traversing the edges in order yields a bijective path from one endpoint
of the chain to the other. -/
theorem EdgePath.exists_bijective_path (h : EdgePath K a b) :
    ∃ (ha : {a} ∈ K) (hb : {b} ∈ K), ∃ p : Path (vertexPoint ha) (vertexPoint hb),
      Function.Bijective p := by
  induction h with
  | @single K a b hab he hall =>
    exact ⟨_, _, edgeSegment he, edgeSegment_injective he hab,
      fun x ↦ mem_range_edgeSegment he hab x (hall x.support x.support_mem)⟩
  | @cons K a b c hac he hall _ ih =>
    obtain ⟨hc, hb, p, hp, ho⟩ := ih
    let q : Path (vertexPoint (edge_endpoints he).2) (vertexPoint hb.1) :=
      p.map (continuous_incl (deletion_le K a))
    let r := edgeSegment he
    have hq : Function.Injective q := (incl_injective (deletion_le K a)).comp hp
    have hi : Function.Injective r := edgeSegment_injective he hac
    refine ⟨(edge_endpoints he).1, hb.1, r.trans q, ?_, ?_⟩
    · refine TopologyByExample.injective_trans hi hq ?_
      intro s t hst
      have hz : (r s).val a = 0 := by rw [hst]; exact deletion_coord_zero (p t)
      rw [show r = edgeSegment he from rfl, edgeSegment_left he hac] at hz
      have hs : s = 1 := Subtype.ext (sub_eq_zero.mp hz).symm
      rw [hs]
      exact r.target
    · intro x
      change x ∈ Set.range (r.trans q)
      rw [Path.trans_range]
      by_cases ha : a ∈ x.support
      · exact Or.inl (mem_range_edgeSegment he hac x (hall x.support x.support_mem ha))
      · obtain ⟨y, hy⟩ := (mem_range_incl_deletion x).mpr ((x.notMem_support_iff a).mp ha)
        obtain ⟨t, rfl⟩ := ho y
        exact Or.inr ⟨t, hy⟩

/-- The realization of an edge path is a cone on its two endpoints. -/
theorem EdgePath.isCone (h : EdgePath K a b) (ha : {a} ∈ K) (hb : {b} ∈ K) :
    IsCone ({vertexPoint ha, vertexPoint hb} : Set (Realization K)) := by
  obtain ⟨_, _, p, hp⟩ := h.exists_bijective_path
  exact isCone_of_bijective_path p hp

namespace SphericalCurve

/-- In the realization of a finite cycle, the deletion of every vertex is the
cone on its link, with the two points of the link as endpoints. -/
theorem isCone_deletion (h : SphericalCurve K) (hv : {v} ∈ K) :
    IsCone (Set.range (incl (link_singleton_le_deletion K v))) := by
  obtain ⟨a, b, hab, hn⟩ := h.two_neighbors hv
  have hp := h.edgePath_deletion hv hab hn
  have ha := link_singleton_le_deletion K v ((h.mem_link_iff hn {a}).mpr (.inl rfl))
  have hb := link_singleton_le_deletion K v ((h.mem_link_iff hn {b}).mpr (.inr rfl))
  have he : Set.range (incl (link_singleton_le_deletion K v)) =
      {vertexPoint ha, vertexPoint hb} := by
    ext x
    rw [mem_range_incl, h.mem_link_iff hn, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · exact fun g ↦ g.imp (fun hx ↦ eq_vertexPoint ha x hx.le)
        (fun hx ↦ eq_vertexPoint hb x hx.le)
    · rintro (rfl | rfl)
      · exact Or.inl (support_vertexPoint ha)
      · exact Or.inr (support_vertexPoint hb)
  rw [he]
  exact hp.isCone ha hb

end SphericalCurve

end TopologyByExample.PL
