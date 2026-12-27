/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteIncidence
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Common specializations for finite sets of vertices

Admitting all finite faces gives superconnectedness. With just three vertices
and faces of size at most two, pairs of nonempty open sets have intersecting
closures while triples can have disjoint total intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteIncidence
open Point

/-- Include every nonempty finite set of vertices as a face. -/
abbrev Full (X : Type*) := Point X fun _ ↦ True

/-- Include only the singleton and two-element faces. -/
abbrev Pairs (X : Type*) := Point X fun s ↦ s.card ≤ 2

/-- The pair incidence space on three vertices. -/
abbrev Triangle := Pairs (Fin 3)

/-- One vertex per open set determines a face common to all the closures. -/
theorem superconnected {X : Type*} : SuperconnectedSpace (Full X) := by
  classical
  constructor
  intro S hf hn ho
  choose v hv using fun U : S ↦ exists_vertex (ho U U.property).1 (ho U U.property).2
  have : Finite S := hf.to_subtype
  let V := (finite_range v).toFinset
  have hV (U : S) : v U ∈ V := (finite_range v).mem_toFinset.mpr (mem_range_self _)
  obtain ⟨W, hw⟩ := hn
  refine ⟨face ⟨V, ⟨_, hV ⟨W, hw⟩⟩, trivial⟩, fun U hu ↦ ?_⟩
  exact mem_closure_of_incident (hV ⟨U, hu⟩) (hv ⟨U, hu⟩)

/-- Two chosen vertices always fit in a face in the pair incidence space. -/
theorem antiUrysohn {X : Type*} : AntiUrysohnSpace (Pairs X) := by
  classical
  constructor
  intro U V ho hn ho' hn'
  obtain ⟨x, hx⟩ := exists_vertex ho hn
  obtain ⟨y, hy⟩ := exists_vertex ho' hn'
  have h : ({x, y} : Finset X).card ≤ 2 :=
    (Finset.card_insert_le _ _).trans (by simp)
  refine ⟨face ⟨{x, y}, by simp, h⟩, mem_closure_of_incident ?_ hx,
    mem_closure_of_incident ?_ hy⟩ <;> simp

/-- The three vertex singletons have no common point of their closures. -/
theorem not_superconnected : ¬ SuperconnectedSpace Triangle := by
  intro h
  obtain ⟨a, ha⟩ := SuperconnectedSpace.elim (fun x : Fin 3 ↦ ({vertex x} : Set Triangle))
    open_vertex (fun _ ↦ singleton_nonempty _)
  have hle (x : Fin 3) : a ≤ vertex x := by
    simpa only [Topology.IsUpperSet.closure_singleton, mem_Iic] using ha x
  cases a with
  | vertex y =>
    have hy (x : Fin 3) : x = y :=
      vertex.inj (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (open_vertex y) (hle x) rfl)
    exact zero_ne_one ((hy 0).trans (hy 1).symm)
  | face s =>
    have hs : s.val = Finset.univ := by
      refine Finset.eq_univ_iff_forall.mpr fun x ↦ ?_
      rcases hle x with h | h
      · contradiction
      exact h
    have hc : s.val.card ≤ 2 := s.property.2
    simp [hs] at hc

end TopologyByExample.FiniteIncidence
