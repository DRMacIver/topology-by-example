/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Covers
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Disjoint selections without compactness

An open selection assigns pairwise disjoint open subsets to the members of each cover.
The union over all covers must be the whole space. In a metrizable space the selections
on a subspace can be enlarged to disjoint open sets of the ambient space within each row.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type v}

/-- Each row covers the space, with no bound on the size of the index type. -/
def Rows (U : ∀ n, ι n → Set X) : Prop :=
  ∀ n, (∀ i, IsOpen (U n i)) ∧ ∀ x, ∃ i, x ∈ U n i

/-- An open refinement in which selections in the same row are disjoint. -/
def Screens (U : ∀ n, ι n → Set X) : Prop :=
  ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise (fun i j ↦ Disjoint (V n i) (V n j))) ∧ ∀ x, ∃ n i, x ∈ V n i

/-- Group the disjoint sets in each refinement according to a chosen parent. -/
theorem screens_of_propertyC (h : IsCSpace X) {U : ∀ n, ι n → Set X}
    (ho : Rows U) : Screens U := by
  obtain ⟨W, hw, hc⟩ := h (fun n ↦ range (U n)) fun n ↦ by
    refine ⟨?_, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact (ho n).1 i
    · obtain ⟨i, hi⟩ := (ho n).2 x
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
  have parent (n : ℕ) (w : W n) : ∃ i, w.val ⊆ U n i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hw n).1 _ w.property).2
    exact ⟨i, hi⟩
  choose p hp using parent
  refine ⟨fun n i ↦ ⋃ w : W n, ⋃ _ : p n w = i, w.val, ?_, ?_, ?_⟩
  · intro n i
    refine ⟨isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ ((hw n).1 _ w.property).1, ?_⟩
    exact iUnion₂_subset fun w e ↦ e ▸ hp n w
  · intro n i j hne
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨v, rfl, hx⟩ := mem_iUnion₂.mp hi
    obtain ⟨w, rfl, hy⟩ := mem_iUnion₂.mp hj
    exact disjoint_left.mp ((hw n).2 v.property w.property
      (fun e ↦ hne (congrArg (p n) (Subtype.ext e)))) hx hy
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ W n)
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp hn
    exact ⟨n, p n ⟨w, hw⟩, mem_iUnion₂.mpr ⟨⟨w, hw⟩, rfl, hx⟩⟩

/-- To prove property C, it suffices to handle open covers indexed in the universe
of the space. -/
theorem propertyC_of_screens
    (h : ∀ {κ : ℕ → Type u} (U : ∀ n, κ n → Set X), Rows U → Screens U) :
    IsCSpace X := by
  intro U hu
  have ho : Rows (fun n (i : U n) ↦ i.val) := by
    intro n
    refine ⟨fun i ↦ (hu n).1 _ i.property, fun x ↦ ?_⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp ((hu n).2.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
    exact ⟨⟨v, hv⟩, hx⟩
  obtain ⟨V, hv, hd, hc⟩ := h _ ho
  refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(hv n i).1, _, i.property, (hv n i).2⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hd n (fun e ↦ hne (congrArg (V n) e))
  · obtain ⟨n, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩⟩

/-- Thicken a disjoint family in a subspace by assigning a point to a member only
when it is closer to that member than to the rest of the subspace. -/
theorem extend_row [MetrizableSpace X] {I : Type v} {S : Set X}
    {U : I → Set X} (hu : ∀ i, IsOpen (U i)) (V : I → Set S)
    (hv : ∀ i, IsOpen (V i) ∧ V i ⊆ Subtype.val ⁻¹' U i)
    (hd : Pairwise fun i j ↦ Disjoint (V i) (V j)) :
    ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ W i ⊆ U i ∧ V i ⊆ Subtype.val ⁻¹' W i) ∧
      Pairwise fun i j ↦ Disjoint (W i) (W j) := by
  let := metrizableSpaceMetric X
  let A (i : I) := Subtype.val '' V i
  let B (i : I) := Subtype.val '' (V i)ᶜ
  let W (i : I) := U i ∩ {x | Metric.infEDist x (A i) < Metric.infEDist x (B i)}
  refine ⟨W, fun i ↦ ⟨(hu i).inter (isOpen_lt Metric.continuous_infEDist
    Metric.continuous_infEDist), inter_subset_left, ?_⟩, ?_⟩
  · intro x hx
    refine ⟨(hv i).2 hx, ?_⟩
    have ha := Metric.mem_closure_iff_infEDist_zero.mp
      (subset_closure (show x.val ∈ A i from ⟨x, hx, rfl⟩))
    change Metric.infEDist x.val (A i) < Metric.infEDist x.val (B i)
    rw [ha, Metric.infEDist_pos_iff_notMem_closure]
    obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp (hv i).1
    intro h
    obtain ⟨_, hO, y, hy, rfl⟩ := mem_closure_iff.mp h O ho
      (show x ∈ Subtype.val ⁻¹' O by rwa [he])
    exact hy (he ▸ (show y ∈ Subtype.val ⁻¹' O from hO))
  · have sub {i j : I} (hne : i ≠ j) : A i ⊆ B j :=
      image_mono fun _ hx ↦ disjoint_left.mp (hd hne) hx
    intro i j hne
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    exact (not_lt_of_ge (Metric.infEDist_anti (x := x) (sub hne)))
      (hx.2.trans_le ((Metric.infEDist_anti (sub hne.symm)).trans hy.2.le))

end TopologyByExample.OpenProblems.CoverTests
