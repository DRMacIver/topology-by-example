/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Unit
public import TopologyByExample.Theorems.FibreInterpolation.Matching
public import Mathlib.Topology.ShrinkingLemma

/-!
# From topological chainability to fine taut chains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension
open SnakeDg

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Shrink a finite open cover while preserving all pairwise intersections. -/
theorem shrink_intersections {ι : Type*} [Finite ι] {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, closure (V i) ⊆ U i) ∧
      ∀ i j, (U i ∩ U j).Nonempty → (V i ∩ V j).Nonempty := by
  obtain ⟨W, hw, -, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ Set.toFinite _) hc
  let J := {p : ι × ι // (U p.1 ∩ U p.2).Nonempty}
  let P : J → X := fun p ↦ p.property.choose
  have ha (i) := exists_open_between_and_isCompact_closure
    (isClosed_closure.isCompact.union
      (((finite_range P).inter_of_left (U i)).isCompact)) (ho i)
    (union_subset (hs i) inter_subset_right)
  choose V hv hy hz _ using ha
  refine ⟨V, hv, eq_univ_of_forall fun x ↦ ?_, hz, ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hw.symm ▸ mem_univ x : x ∈ ⋃ i, W i)
    exact mem_iUnion.mpr ⟨i, hy i (Or.inl (subset_closure hi))⟩
  · intro i j h
    let p : J := ⟨(i, j), h⟩
    have hp : P p ∈ U i ∩ U j := h.choose_spec
    exact ⟨P p, hy i (Or.inr ⟨mem_range_self _, hp.1⟩), hy j (Or.inr ⟨mem_range_self _, hp.2⟩)⟩

/-- The topological refinement definition of chainability yields fine taut chains
in every compatible metric on a compact space. -/
theorem fine_of_chainable (h : Chainable X) : FineChains X := by
  intro ε hε
  let W := fun x : X ↦ Metric.ball x (ε / 2)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W (fun _ ↦ Metric.isOpen_ball)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (half_pos hε)⟩)
  let e := (Fintype.equivFin s).symm
  have hc : ⋃ i, W (e i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
    exact mem_iUnion.mpr ⟨i, by rw [hi]; exact hx⟩
  obtain ⟨m, U, hm, hu, hu', hadj⟩ := h _ _ (fun _ ↦ Metric.isOpen_ball) hc
  obtain ⟨V, hv, hv', hs, ha⟩ := shrink_intersections (fun i ↦ (hu i).1) hu'
  have ht (i j) (hij : (closure (V i) ∩ closure (V j)).Nonempty) :=
    (hadj i j).mp (hij.mono (inter_subset_inter (hs i) (hs j)))
  let C : OpenChain X := ⟨m, hm, V, hv, fun i j ↦
    ⟨fun hij ↦ ht _ _ (hij.mono (inter_subset_inter subset_closure subset_closure)),
      fun hij ↦ ha _ _ ((hadj i j).mpr hij)⟩⟩
  refine ⟨C, hv'.ge, ht, ?_⟩
  intro i x hx y hy
  obtain ⟨j, hj⟩ := (hu i).2.2
  have hsub := subset_closure.trans ((hs i).trans hj)
  apply (dist_triangle_right x y ((e j).val)).trans_lt
  exact (add_lt_add (Metric.mem_ball.mp (hsub hx)) (Metric.mem_ball.mp (hsub hy))).trans_eq
    (add_halves ε)

end TopologyByExample.ArcFibres
