/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cycles.Neighbors

/-!
# Cutting a finite cycle at a vertex

The two neighbours of a deleted vertex now have degree one. Every other vertex has
degree two, and a predicate preserved by edges need only be checked at the two ends.
Remove the first edge, proceeding until the remaining graph consists of one edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [DecidableEq V]

/-- A simple chain, built by adjoining edges meeting the previous chain just
at one end. -/
inductive EdgePath : PreAbstractSimplicialComplex V → V → V → Prop where
  /-- A single edge. -/
  | single {K : PreAbstractSimplicialComplex V} {a b : V} (hab : a ≠ b)
      (he : ({a, b} : Finset V) ∈ K) (h : ∀ s ∈ K, s ⊆ {a, b}) :
      EdgePath K a b
  /-- Attach one new edge at the initial vertex. -/
  | cons {K : PreAbstractSimplicialComplex V} {a b c : V} (hac : a ≠ c)
      (he : ({a, c} : Finset V) ∈ K) (h : ∀ s ∈ K, a ∈ s → s ⊆ {a, c})
      (tail : EdgePath (deletion K a) c b) :
      EdgePath K a b

variable [Finite V] {K : PreAbstractSimplicialComplex V} {a b c v : V}

/-- Both proposed endpoints have degree one and all other vertices have degree two.
The endpoints jointly meet every component. -/
structure ChainEnds (K : PreAbstractSimplicialComplex V) (a b : V) : Prop where
  /-- The endpoints are distinct. -/
  apart : a ≠ b
  /-- Degree at the initial endpoint. -/
  first : #(neighbors K a) = 1
  /-- Degree at the final endpoint. -/
  last : #(neighbors K b) = 1
  /-- Degrees away from the endpoints. -/
  middle : ∀ x : V, {x} ∈ K → x ≠ a → x ≠ b → #(neighbors K x) = 2
  /-- Every component contains an endpoint. -/
  reach : ∀ P : V → Prop, EdgeStable K P → P a → P b → ∀ x, {x} ∈ K → P x

/-- The two neighbours of a vertex become endpoints upon its deletion. -/
theorem SphericalCurve.chainEnds (h : SphericalCurve K) (hv : {v} ∈ K)
    (hab : a ≠ b) (hN : neighbors K v = {a, b}) :
    ChainEnds (deletion K v) a b := by
  have hmem (x : V) : x ∈ neighbors K v ↔ x = a ∨ x = b := by
    rw [hN, mem_insert, mem_singleton]
  have hend (x : V) (hx : x ∈ neighbors K v) : #(neighbors (deletion K v) x) = 1 := by
    rw [neighbors_deletion K (mem_neighbors.mp hx).1, card_erase_of_mem (neighbor_symm hx),
      h.degree x (singleton_mem_of_neighbor hx)]
  refine ⟨hab, hend a ((hmem _).mpr (.inl rfl)), hend b ((hmem _).mpr (.inr rfl)), ?_, ?_⟩
  · intro x hx hxa hxb
    have hxv : x ≠ v := fun he ↦ hx.2 (mem_singleton.mpr he.symm)
    have hvx : v ∉ neighbors K x :=
      fun hm ↦ ((hmem _).mp (neighbor_symm hm)).elim hxa hxb
    rw [neighbors_deletion K hxv, erase_eq_of_notMem hvx, h.degree x hx.1]
  · intro P hp ha hb
    refine h.connected.of_neighbors hv hp fun x hx ↦ ?_
    rcases (hmem x).mp hx with rfl | rfl
    · exact ha
    · exact hb

namespace ChainEnds

private theorem first_mem (hN : neighbors K a = {c}) : c ∈ neighbors K a := by
  rw [hN]
  exact mem_singleton_self _

private theorem not_neighbor (hN : neighbors K a = {c}) {x : V} (hxc : x ≠ c) :
    a ∉ neighbors K x := by
  intro hm
  have hm' := neighbor_symm hm
  rw [hN, mem_singleton] at hm'
  exact hxc hm'

private theorem start (hN : neighbors K a = {c}) (s : Finset V) (hs : s ∈ K)
    (has : a ∈ s) : s ⊆ {a, c} := by
  intro x hx
  by_cases hxa : x = a
  · exact mem_insert.mpr (.inl hxa)
  have hedge := face_of_subset hs (insert_subset has (singleton_subset_iff.mpr hx))
    (insert_nonempty _ _)
  have xm := mem_neighbors.mpr ⟨hxa, hedge⟩
  rw [hN] at xm
  exact mem_insert_of_mem xm

/-- Removing one endpoint leaves the adjacent vertex as the new endpoint
when it differs from the other endpoint. -/
theorem peel (h : ChainEnds K a b) (hN : neighbors K a = {c}) (hcb : c ≠ b) :
    ChainEnds (deletion K a) c b := by
  have hca := (mem_neighbors.mp (first_mem hN)).1
  refine ⟨hcb, ?_, ?_, ?_, ?_⟩
  · rw [neighbors_deletion K hca, card_erase_of_mem (neighbor_symm (first_mem hN)),
      h.middle c (singleton_mem_of_neighbor (first_mem hN)) hca hcb]
  · rw [neighbors_deletion K h.apart.symm, erase_eq_of_notMem (not_neighbor hN hcb.symm),
      h.last]
  · intro x hx hxc hxb
    have hxa : x ≠ a := fun he ↦ hx.2 (mem_singleton.mpr he.symm)
    rw [neighbors_deletion K hxa, erase_eq_of_notMem (not_neighbor hN hxc),
      h.middle x hx.1 hxa hxb]
  · intro P hp hc hb x hx
    have hn (i : V) (hi : i ∈ neighbors K a) : P i := by
      rw [hN, mem_singleton] at hi
      exact hi.symm ▸ hc
    exact (h.reach _ (hp.extend_vertex hn) (.inl rfl) (.inr hb) x hx.1).resolve_left
      (fun he ↦ hx.2 (mem_singleton.mpr he.symm))

private theorem finish (h : ChainEnds K a b) (hN : neighbors K a = {b}) :
    EdgePath K a b := by
  have hstop : EdgeStable K (fun x ↦ x = a ∨ x = b) := by
    intro x y hxy hx
    rcases hx with rfl | rfl
    · exact Or.inr (mem_singleton.mp (hN ▸ hxy))
    · exact Or.inl (card_le_one.mp h.last.le _ hxy _ (neighbor_symm (first_mem hN)))
  refine .single h.apart (mem_neighbors.mp (first_mem hN)).2 ?_
  intro s hs x hx
  rw [mem_insert, mem_singleton]
  exact h.reach _ hstop (.inl rfl) (.inr rfl) x
    (face_of_subset hs (singleton_subset_iff.mpr hx) (singleton_nonempty _))

/-- Degree and connectivity data at two endpoints suffice to exhibit a chain. -/
theorem edgePath (h : ChainEnds K a b) : EdgePath K a b := by
  suffices ∀ n, #(cells K 1) ≤ n → EdgePath K a b from this _ le_rfl
  intro n hn
  induction n generalizing K a with
  | zero =>
    obtain ⟨c, hc⟩ := card_eq_one.mp h.first
    have ha := singleton_mem_of_neighbor (neighbor_symm (first_mem hc))
    have hpos := card_pos.mpr (show (cells K 1).Nonempty from
      ⟨{a}, mem_cells.mpr ⟨ha, card_singleton _⟩⟩)
    exact (hpos.not_ge hn).elim
  | succ n ih =>
    obtain ⟨c, hc⟩ := card_eq_one.mp h.first
    by_cases hcb : c = b
    · exact h.finish (hcb ▸ hc)
    have hca := mem_neighbors.mp (first_mem hc)
    refine .cons hca.1.symm hca.2 (start hc) (ih (h.peel hc hcb) ?_)
    have hlt : cells (deletion K a) 1 ⊂ cells K 1 := by
      refine ⟨fun _ hs ↦ ?_, ?_⟩
      · obtain ⟨hsK, hs1⟩ := mem_cells.mp hs
        exact mem_cells.mpr ⟨hsK.1, hs1⟩
      · intro hsub
        have ha := singleton_mem_of_neighbor (neighbor_symm (first_mem hc))
        exact (mem_cells.mp (hsub (mem_cells.mpr ⟨ha, card_singleton _⟩))).1.2
          (mem_singleton_self _)
    have := card_lt_card hlt
    omega

end ChainEnds

/-- Cutting a cycle at a vertex gives a chain joining its two neighbours. -/
theorem SphericalCurve.edgePath_deletion (h : SphericalCurve K) (hv : {v} ∈ K)
    (hab : a ≠ b) (hN : neighbors K v = {a, b}) :
    EdgePath (deletion K v) a b :=
  (h.chainEnds hv hab hN).edgePath

end TopologyByExample.PL
