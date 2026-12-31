/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Surface.Fans
public import TopologyByExample.Theorems.PL.Links.Local
public import TopologyByExample.Theorems.PL.Cycles.Segments
public import Mathlib.Topology.Connected.Basic

/-!
# From preconnected realizations to connected vertex graphs

A two-coloring constant along edges is constant on every face. The sets
of points carrying positive mass on either color therefore give disjoint
open sets covering the realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}

omit [DecidableEq V] in
private theorem isOpen_charged (P : V → Prop) :
    IsOpen {x : Realization K | ∃ i, P i ∧ i ∈ x.support} := by
  have heq : {x : Realization K | ∃ i, P i ∧ i ∈ x.support} =
      ⋃ i, ⋃ _ : P i, {x : Realization K | 0 < x.val i} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, Realization.mem_support, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    isOpen_lt continuous_const (Realization.continuous_coord K i)

/-- Preconnectedness of the realization implies connectivity across edges. -/
theorem VerticesConnected.of_preconnected (h : PreconnectedSpace (Realization K)) :
    VerticesConnected K := by
  intro P hp a b ha hb hpa
  by_contra hpb
  let U := {x : Realization K | ∃ i, P i ∧ i ∈ x.support}
  let W := {x : Realization K | ∃ i, ¬P i ∧ i ∈ x.support}
  have hu : Set.univ ⊆ U ∪ W := by
    intro x _
    obtain ⟨i, hi⟩ := x.support_nonempty
    by_cases hpi : P i
    · exact Or.inl ⟨i, hpi, hi⟩
    · exact Or.inr ⟨i, hpi, hi⟩
  obtain ⟨x, _, ⟨i, hi, hix⟩, j, hj, hjx⟩ :=
    h.isPreconnected_univ U W (isOpen_charged P) (isOpen_charged (fun i ↦ ¬P i)) hu
      ⟨vertexPoint ha, Set.mem_univ _, a, hpa,
        by rw [support_vertexPoint]; exact mem_singleton_self _⟩
      ⟨vertexPoint hb, Set.mem_univ _, b, hpb,
        by rw [support_vertexPoint]; exact mem_singleton_self _⟩
  exact hj (hp.across_face x.support_mem hix hjx hi)

/-- To verify the connectivity hypotheses of a spherical surface it suffices to
check preconnectedness of the realization and of all realized vertex links. -/
theorem SphericalSurface.of_preconnected
    (hpure : ∀ t ∈ K, ∃ s ∈ K, s.card = 3 ∧ t ⊆ s)
    (hpaired : ∀ e ∈ cells K 2, (above (cells K 3) e).card = 2)
    (hconn : PreconnectedSpace (Realization K))
    (hlinks : ∀ x : V, {x} ∈ K → PreconnectedSpace (Realization (link K {x})))
    (heuler : (cells K 1).card + (cells K 3).card = (cells K 2).card + 2) :
    SphericalSurface K :=
  .of_verticesConnected hpure hpaired (.of_preconnected hconn)
    (fun x hx ↦ .of_preconnected (hlinks x hx)) heuler

end TopologyByExample.PL
