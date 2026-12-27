/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Projection

/-!
# Closed chain refinements on the quotient

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X B : Type*} [MetricSpace X] [MetricSpace B] (d : Projection X B)
  (C : TautCoverChain X)

/-- The ith closed piece consists of fibres hitting some closed link through i
while missing all open links strictly before i. -/
def piece (i : ℕ) : Set B :=
  (d.q '' (⋃ j : Fin C.length, ⋃ (_ : j.val ≤ i), closure (C.link j))) \
    (d.q '' (⋃ j : Fin C.length, ⋃ (_ : j.val < i), C.link j))

theorem closed_piece [CompactSpace X] (i : ℕ) : IsClosed (piece d C i) := by
  refine IsClosed.sdiff (IsCompact.isClosed (IsCompact.image ?_ d.cont))
    (d.openMap _ (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ C.isOpen_link j))
  exact (isClosed_iUnion_of_finite fun j ↦
    isClosed_iUnion_of_finite fun _ ↦ isClosed_closure).isCompact

theorem cover_piece (b : B) : ∃ i ≤ C.length, b ∈ piece d C i := by
  classical
  have exists_hit : ∃ i : ℕ, ∃ j : Fin C.length, j.val = i ∧ b ∈ d.q '' C.link j := by
    obtain ⟨x, rfl⟩ := d.surjective b
    obtain ⟨j, hj⟩ := C.exists_mem x
    exact ⟨j.val, j, rfl, x, hj, rfl⟩
  obtain ⟨j, hj, x, hx, e⟩ := Nat.find_spec exists_hit
  refine ⟨Nat.find exists_hit, by omega, ⟨x, mem_iUnion₂.mpr
    ⟨j, hj.le, subset_closure hx⟩, e⟩, ?_⟩
  rintro ⟨y, hy, ey⟩
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hy
  exact Nat.find_min exists_hit hk ⟨k, rfl, y, hyk, ey⟩

theorem hit_of_piece {i : ℕ} {b : B} (hb : b ∈ piece d C i) :
    ∃ j : Fin C.length, i ≤ j.val ∧ j.val ≤ i + 1 ∧ b ∈ d.q '' C.link j := by
  obtain ⟨⟨x, hx, e⟩, hm⟩ := hb
  obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
  obtain ⟨j, hj⟩ := C.exists_mem x
  have := (C.taut k j ⟨x, hxk, subset_closure hj⟩).2
  refine ⟨j, ?_, by omega, x, hj, e⟩
  exact le_of_not_gt fun h ↦ hm ⟨x, mem_iUnion₂.mpr ⟨j, h, hj⟩, e⟩

theorem disjoint_piece {i j : ℕ} (h : i + 1 < j) :
    Disjoint (piece d C i) (piece d C j) := by
  refine disjoint_left.mpr fun b hi hj ↦ ?_
  obtain ⟨k, -, hk, x, hx, e⟩ := hit_of_piece d C hi
  exact hj.2 ⟨x, mem_iUnion₂.mpr ⟨k, hk.trans_lt h, hx⟩, e⟩

theorem piece_small {δ : ℝ}
    (hm : ∀ j, ∀ x ∈ C.link j, ∀ y ∈ C.link j, dist (d.q x) (d.q y) < δ / 2)
    {i : ℕ} {a b : B} (ha : a ∈ piece d C i) (hb : b ∈ piece d C i) :
    dist a b < δ := by
  obtain ⟨j, hj, hj', x, hx, rfl⟩ := hit_of_piece d C ha
  obtain ⟨k, hk, hk', y, hy, rfl⟩ := hit_of_piece d C hb
  obtain ⟨z, hz, hz'⟩ := (C.inter_nonempty j k).mpr (by omega)
  exact (dist_triangle _ (d.q z) _).trans_lt
    ((add_lt_add (hm _ x hx z hz) (hm _ z hz' y hy)).trans_eq (add_halves δ))

include d in
/-- Every open cover indexed by its centres admits a closed chain refinement on the quotient.
The list is padded by empty sets to allow indexing by natural numbers. -/
theorem Projection.closed_chain [CompactSpace X] [CompactSpace B] [Nonempty B]
    (hf : FineChains X) (U : B → Set B) (ho : ∀ b, IsOpen (U b)) (hu : ∀ b, b ∈ U b) :
    ∃ (A : ℕ → Set B) (m : ℕ), (∀ i, IsClosed (A i)) ∧ (∀ b, ∃ i ≤ m, b ∈ A i) ∧
      (∀ i j, i + 1 < j → Disjoint (A i) (A j)) ∧ ∀ i, ∃ b, A i ⊆ U b := by
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho
    (fun b _ ↦ mem_iUnion.mpr ⟨b, hu b⟩)
  obtain ⟨ε, hε, hc⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous d.cont) _ (half_pos hδ)
  obtain ⟨D, hd⟩ := taut_chains hf ε hε
  refine ⟨piece d D, D.length, closed_piece d D, cover_piece d D,
    fun _ _ ↦ disjoint_piece d D, fun i ↦ ?_⟩
  rcases (piece d D i).eq_empty_or_nonempty with e | ⟨a, ha⟩
  · exact ⟨Classical.arbitrary B, e ▸ empty_subset _⟩
  obtain ⟨b, hb⟩ := hleb a (mem_univ a)
  refine ⟨b, fun c hc' ↦ hb (Metric.mem_ball.mpr ?_)⟩
  exact piece_small d D (fun j x hx y hy ↦ hc (hd j x hx y hy)) hc' ha

end TopologyByExample.FibreInterpolation
