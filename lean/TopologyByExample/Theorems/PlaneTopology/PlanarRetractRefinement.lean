/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# A finite cover with connected charts

Given a neighbourhood cover of a compact locally connected metric
space, one can refine it by finitely many connected open sets so that
the union of any two intersecting sets lies in an original member.
Take components of balls of radius half a Lebesgue number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample

universe u

/-- A finite connected refinement controlling pairs of intersecting
members. The original family need only cover by neighbourhoods. -/
theorem exists_finite_connected_refinement
    {X : Type u} [PseudoMetricSpace X] [CompactSpace X] [LocallyConnectedSpace X]
    {ι : Type*} (U : ι → Set X) (h : ∀ x, ∃ i, U i ∈ 𝓝 x) :
    ∃ (I : Type u) (_ : Finite I) (V : I → Set X),
      (∀ i, IsOpen (V i)) ∧ (∀ i, IsConnected (V i)) ∧ (∀ x, ∃ i, x ∈ V i) ∧
      ∀ i j, (V i ∩ V j).Nonempty → ∃ k, V i ∪ V j ⊆ U k := by
  have hcov : univ ⊆ ⋃ i, interior (U i) := by
    intro x _
    obtain ⟨i, hi⟩ := h x
    exact mem_iUnion.mpr ⟨i, mem_interior_iff_mem_nhds.mpr hi⟩
  obtain ⟨δ, hδ, he⟩ :=
    lebesgue_number_lemma_of_metric isCompact_univ (fun _ ↦ isOpen_interior) hcov
  let V := fun x : X ↦ connectedComponentIn (ball x (δ / 2)) x
  have hp (x : X) : x ∈ ball x (δ / 2) := mem_ball_self (half_pos hδ)
  have ho (x : X) : IsOpen (V x) := isOpen_ball.connectedComponentIn
  have hc (x : X) : IsConnected (V x) := isConnected_connectedComponentIn_iff.mpr (hp x)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponentIn (hp x)⟩)
  refine ⟨s, inferInstance, fun i ↦ V i, fun i ↦ ho i, fun i ↦ hc i, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨⟨i, hi⟩, hx⟩
  · rintro i j ⟨x, hi, hj⟩
    obtain ⟨k, hk⟩ := he x (mem_univ _)
    have hsub (a : X) (ha : x ∈ V a) : V a ⊆ ball x δ := by
      intro y hy
      have hy' := mem_ball.mp (connectedComponentIn_subset _ _ hy)
      have hx' := mem_ball.mp (connectedComponentIn_subset _ _ ha)
      rw [dist_comm] at hx'
      exact mem_ball.mpr ((dist_triangle y a x).trans_lt
        ((add_lt_add hy' hx').trans_eq (add_halves δ)))
    exact ⟨k, (union_subset (hsub i hi) (hsub j hj)).trans (hk.trans interior_subset)⟩

end TopologyByExample
