/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Links.Cofaces

/-!
# Links at vertices and edges

At a vertex the strict cofaces form its whole order of directions. At an edge
the two endpoints determine principal upper sets covering that order. Their
intersection consists of precisely the strict cofaces of the edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

variable {V : Type*} {K : PreAbstractSimplicialComplex V} (p : K.faces)

private theorem endpoint (hp : p.val.card = 2) {x : V} (hx : x ∈ p.val) :
    ∃ a : ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces), ∀ d, a ≤ d ↔ x ∈ d.val.val := by
  have hsub := singleton_subset_iff.mpr hx
  have hf := face_of_subset p.property hsub (singleton_nonempty _)
  have hlt : ({x} : Finset V) ⊂ p.val := by
    refine ⟨hsub, fun h ↦ ?_⟩
    have hle := card_le_card h
    rw [hp, card_singleton] at hle
    contradiction
  exact ⟨⟨⟨{x}, hf⟩, Or.inl hlt⟩, fun _ ↦ singleton_subset_iff⟩

private theorem directions_edge (hp : p.val.card = 2) :
    ∃ a b : ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces),
      (∀ z, a ≤ z ∨ b ≤ z) ∧ (∀ z, p < z.val ↔ a ≤ z ∧ b ≤ z) := by
  classical
  obtain ⟨x, y, _, he⟩ := card_eq_two.mp hp
  have hx : x ∈ p.val := he.symm ▸ mem_insert_self _ _
  have hy : y ∈ p.val := he.symm ▸ mem_insert_of_mem (mem_singleton_self _)
  obtain ⟨a, ha⟩ := endpoint p hp hx
  obtain ⟨b, hb⟩ := endpoint p hp hy
  refine ⟨a, b, ?_, ?_⟩
  · intro z
    rw [ha, hb]
    rcases z.property with hz | hz
    · obtain ⟨i, hi⟩ := face_nonempty z.val.property
      have h : i ∈ p.val := (le_of_lt hz : z.val.val ⊆ p.val) hi
      rw [he, mem_insert, mem_singleton] at h
      rcases h with rfl | rfl
      · exact Or.inl hi
      · exact Or.inr hi
    · exact Or.inl ((le_of_lt hz : p.val ⊆ z.val.val) hx)
  · intro z
    rw [ha, hb]
    constructor
    · intro hz
      have hle : p.val ⊆ z.val.val := hz.le
      exact ⟨hle hx, hle hy⟩
    · rintro ⟨hx', hy'⟩
      have hle : p.val ⊆ z.val.val := by
        rw [he]
        exact insert_subset hx' (singleton_subset_iff.mpr hy')
      exact z.property.resolve_left (not_lt_of_ge (show p ≤ z.val from hle))

variable [Finite V] [DecidableEq V] [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)]

/-- A vertex with preconnected space of directions has connected link. -/
theorem VerticesConnected.vertex_of_preconnected (hp : p.val.card = 1)
    (h : PreconnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p))) :
    VerticesConnected (link K p.val) := by
  apply VerticesConnected.of_preconnected_cofaces p
  have he : {w : McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p) | p < w.greatestVertex.val} =
      Set.univ := by
    apply Set.eq_univ_of_forall
    intro w
    refine w.greatestVertex.property.resolve_left fun hlt ↦ ?_
    have hpos := card_pos.mpr (face_nonempty w.greatestVertex.val.property)
    have hcard := card_lt_card (show w.greatestVertex.val.val ⊂ p.val from hlt)
    omega
  rw [he]
  exact h.isPreconnected_univ

/-- An edge with simply connected space of directions has connected link. -/
theorem VerticesConnected.edge_of_simplyConnected (hp : p.val.card = 2)
    (h : SimplyConnectedSpace (McCord.Realization ↥(Set.Iio p ∪ Set.Ioi p))) :
    VerticesConnected (link K p.val) := by
  apply VerticesConnected.of_preconnected_cofaces p
  obtain ⟨a, b, hc, he⟩ := directions_edge p hp
  simpa only [he] using isPreconnected_greatestVertex_overlap a b hc

end TopologyByExample.PL
