/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraph
import TopologyByExample.Theorems.TinyBundle050

/-!
# Recognising the incidence structure of a marked graph

Marks and local topology jointly recover all vertices, provided any
vertex of degree zero or two is marked. Each homeomorphism then acts
on the vertices and open edges of the marked multigraph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G H : FinGraph} {M : Set G.V} {N : Set H.V}

/-- Any unmarked vertex is a leaf or a branch point. -/
def Recognizable (G : FinGraph) (M : Set G.V) : Prop :=
  ∀ v, v ∉ M → G.deg v = 1 ∨ 3 ≤ G.deg v

/-- All vertices are identifiable in the full marking. -/
theorem recognizable_full (G : FinGraph) : Recognizable G univ :=
  fun _ h ↦ (h trivial).elim

/-- An unsigned isomorphism of marked multigraphs preserves marks and
the incidence relation. -/
def Matches (M : Set G.V) (N : Set H.V) (p : G.V ≃ H.V) (q : G.E ≃ H.E) : Prop :=
  (∀ v, p v ∈ N ↔ v ∈ M) ∧ ∀ e v, Incident H (q e) (p v) ↔ Incident G e v

/-- An isomorphism sends endpoints to endpoints in one of the two orders. -/
theorem Matches.endpoints {p : G.V ≃ H.V} {q : G.E ≃ H.E} (h : Matches M N p q) (e : G.E) :
    (p (G.src e) = H.src (q e) ∧ p (G.tgt e) = H.tgt (q e)) ∨
    (p (G.src e) = H.tgt (q e) ∧ p (G.tgt e) = H.src (q e)) := by
  have hs := (h.2 e (G.src e)).mpr (Or.inl rfl)
  have ht := (h.2 e (G.tgt e)).mpr (Or.inr rfl)
  have hr (v) (hv : Incident H (q e) v) : p (G.src e) = v ∨ p (G.tgt e) = v := by
    have hi := (h.2 e (p.symm v)).mp (by rwa [p.apply_symm_apply])
    exact hi.imp (fun h ↦ p.eq_symm_apply.mp h) (fun h ↦ p.eq_symm_apply.mp h)
  have hs' := hr (H.src (q e)) (Or.inl rfl)
  have ht' := hr (H.tgt (q e)) (Or.inr rfl)
  unfold Incident at hs ht
  grind

/-- Restore the original graph homeomorphism. -/
def unmark (e : Realize G M ≃ₜ Realize H N) : G.Space ≃ₜ H.Space :=
  have := metrizable G
  have := metrizable H
  have := kcSpace_of_t2Space (X := G.Space)
  have := kcSpace_of_t2Space (X := H.Space)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := G.Space)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := H.Space)
  restore e

/-- The restored homeomorphism preserves the marks in both directions. -/
theorem unmark_marks [Nonempty G.E] [Nonempty H.E] (e : Realize G M ≃ₜ Realize H N)
    (x : G.Space) : unmark e x ∈ vertices H N ↔ x ∈ vertices G M := by
  have := metrizable G
  have := metrizable H
  have := uncountable G
  have := uncountable H
  have := kcSpace_of_t2Space (X := G.Space)
  have := kcSpace_of_t2Space (X := H.Space)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := G.Space)
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := H.Space)
  have h := restore_closure (fun _ ↦ isClosed_singleton.isGδ) (fun _ ↦ isClosed_singleton.isGδ) e x
  rwa [(closed_vertices G M).closure_eq, (closed_vertices H N).closure_eq] at h

private theorem on_vertex [Nonempty G.E] [Nonempty H.E] (hm : Recognizable G M)
    (e : Realize G M ≃ₜ Realize H N) (v : G.V) :
    ∃ w, unmark e (.vtx v) = .vtx w := by
  by_cases hv : v ∈ M
  · obtain ⟨w, _, hw⟩ := (unmark_marks e (Space.vtx v)).mpr (mem_vertices.mpr hv)
    exact ⟨w, hw.symm⟩
  cases he : unmark e (.vtx v) with
  | vtx w => exact ⟨w, rfl⟩
  | edgePt d r =>
    rcases hm v hv with hd | hd
    · have h := (hasLocalConnectedPuncturedNbhd_vtx_of_deg_eq_one hd).of_homeomorph (unmark e)
      rw [he] at h
      exact (not_hasLocalConnectedPuncturedNbhd_edgePt d r h).elim
    have h := (hasThreeWaySplit_vtx_of_three_le_deg hd).of_homeomorph (unmark e)
    rw [he] at h
    exact (not_hasThreeWaySplit_edgePt d r h).elim

private theorem on_edge [Nonempty G.E] [Nonempty H.E] (hn : Recognizable H N)
    (f : Realize G M ≃ₜ Realize H N) (e : G.E) :
    ∃ d, MapsTo (unmark f) (G.openEdge e) (H.openEdge d) := by
  let h := unmark f
  have hi : IsConnected (G.openEdge e) := by
    convert isConnected_openEdgeInterval e le_rfl zero_lt_one le_rfl using 1
    ext x
    exact ⟨fun ⟨r, hr⟩ ↦ ⟨r, r.property.1, r.property.2, hr⟩,
      fun ⟨r, _, _, hr⟩ ↦ ⟨r, hr⟩⟩
  let S := h '' G.openEdge e
  have hs : IsConnected S := hi.image _ h.continuous.continuousOn
  have hv (v : H.V) : Space.vtx v ∉ S := by
    rintro ⟨x, ⟨r, rfl⟩, hx⟩
    obtain ⟨w, hw⟩ := on_vertex hn f.symm v
    change h.symm (.vtx v) = .vtx w at hw
    rw [← hx, h.symm_apply_apply] at hw
    cases hw
  obtain ⟨x, hx⟩ := hs.nonempty
  cases x with
  | vtx v => exact (hv v hx).elim
  | edgePt d r =>
    refine ⟨d, mapsTo_iff_image_subset.mpr ?_⟩
    have hc := (isCompact_range (continuous_edge d)).isClosed
    refine hs.isPreconnected.subset_left_of_subset_union (isOpen_openEdge d)
      hc.isOpen_compl ?_ ?_ ⟨_, hx, r, rfl⟩
    · apply disjoint_left.mpr
      rintro _ ⟨s, rfl⟩ hn
      exact hn ⟨coord s, edge_coord d s⟩
    · intro y hy
      by_cases hr : y ∈ range (H.edge d)
      · obtain ⟨t, rfl⟩ := hr
        rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
        · rw [edge_zero] at hy
          exact (hv _ hy).elim
        · rw [edge_one] at hy
          exact (hv _ hy).elim
        · exact Or.inl ⟨_, edge_of_mem_Ioo d ht ht'⟩
      exact Or.inr hr

private theorem inverse_vertices (h : G.Space ≃ₜ H.Space) {p : G.V → H.V} {p' : H.V → G.V}
    (hp : ∀ v, h (.vtx v) = .vtx (p v)) (hp' : ∀ w, h.symm (.vtx w) = .vtx (p' w)) :
    LeftInverse p' p := fun v ↦ Space.vtx.inj (by rw [← hp', ← hp, h.symm_apply_apply])

private theorem inverse_edges (h : G.Space ≃ₜ H.Space) {q : G.E → H.E} {q' : H.E → G.E}
    (hq : ∀ e, MapsTo h (G.openEdge e) (H.openEdge (q e)))
    (hq' : ∀ d, MapsTo h.symm (H.openEdge d) (G.openEdge (q' d))) :
    LeftInverse q' q := by
  intro e
  let r : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  have hx := hq' (q e) (hq e (show Space.edgePt e r ∈ G.openEdge e from ⟨r, rfl⟩))
  rw [h.symm_apply_apply] at hx
  obtain ⟨s, he⟩ := hx
  exact (Space.edgePt.inj he).1.symm

/-- Images of open edges control images of both endpoints by taking closures. -/
theorem closed_edge {e : G.E} {d : H.E} {h : G.Space ≃ₜ H.Space}
    (he : MapsTo h (G.openEdge e) (H.openEdge d)) :
    MapsTo h (range (G.edge e)) (range (H.edge d)) := by
  have ht : MapsTo (h ∘ G.edge e) (Ioo (0 : I) 1) (range (H.edge d)) := by
    intro t hmem
    obtain ⟨s, hs⟩ := he (show G.edge e t ∈ G.openEdge e from
      ⟨_, edge_of_mem_Ioo e hmem.1 hmem.2⟩)
    exact ⟨coord s, (edge_coord d s).trans hs.symm⟩
  rintro _ ⟨t, rfl⟩
  have hmem : t ∈ closure (Ioo (0 : I) 1) := by
    rw [closure_Ioo zero_ne_one]
    exact ⟨unitInterval.nonneg t, unitInterval.le_one t⟩
  exact ht.closure_left (h.continuous.comp (continuous_edge e))
    (isCompact_range (continuous_edge d)).isClosed hmem

/-- Every homeomorphism induces an isomorphism of the marked multigraphs. -/
theorem induced [Nonempty G.E] [Nonempty H.E] (hm : Recognizable G M) (hn : Recognizable H N)
    (f : Realize G M ≃ₜ Realize H N) :
    ∃ (p : G.V ≃ H.V) (q : G.E ≃ H.E), Matches M N p q ∧
      (∀ v, unmark f (.vtx v) = .vtx (p v)) ∧
      ∀ e, MapsTo (unmark f) (G.openEdge e) (H.openEdge (q e)) := by
  choose p hp using on_vertex hm f
  choose p' hp' using on_vertex hn f.symm
  choose q hq using on_edge hn f
  choose q' hq' using on_edge hm f.symm
  let h := unmark f
  let P : G.V ≃ H.V := ⟨p, p', inverse_vertices h hp hp', inverse_vertices h.symm hp' hp⟩
  let Q : G.E ≃ H.E := ⟨q, q', inverse_edges h hq hq', inverse_edges h.symm hq' hq⟩
  refine ⟨P, Q, ⟨fun v ↦ ?_, fun e v ↦ ?_⟩, hp, hq⟩
  · have hv := unmark_marks f (.vtx v)
    rwa [hp, mem_vertices, mem_vertices] at hv
  change Incident H (q e) (p v) ↔ _
  rw [← mem_edge_iff, ← mem_edge_iff, ← hp]
  refine ⟨fun he ↦ ?_, fun he ↦ closed_edge (hq e) he⟩
  have hr := closed_edge (hq' (q e)) he
  change h.symm (h (.vtx v)) ∈ range (G.edge (Q.symm (Q e))) at hr
  rwa [h.symm_apply_apply, Q.symm_apply_apply] at hr

end TopologyByExample.MarkedGraph
