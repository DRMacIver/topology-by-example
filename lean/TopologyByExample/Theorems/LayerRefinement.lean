/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.LocallyCountableLayers

/-!
# Subparacompactness from locally finite closed refinements

Iterate the closed refinement property on successively trimmed covers.
Each parent-child pair gives a disjoint closed family. At a given point,
the least label occurring anywhere in the iteration must repeat at a child.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Burke

universe u

variable {X : Type u} [TopologicalSpace X]

private abbrev Layer (U : Set (Set X)) :=
  {F : U → Set X // (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ i.val) ∧ LocallyFinite F}

private def avoid {U : Set (Set X)} (F : Layer U) (i : U) : Set X :=
  i.val \ ⋃ j : {j : U // WellOrderingRel j i}, F.val j.val

private theorem avoid_cover {U : Set (Set X)} (hc : ⋃₀ U = univ) (F : Layer U) (x : X) :
    ∃ i, x ∈ avoid F i := by
  by_cases hx : ∃ i, x ∈ F.val i
  · obtain ⟨i, hi, hm⟩ := (WellOrderingRel.isWellOrder (α := U)).wf.has_min
      {i | x ∈ F.val i} hx
    refine ⟨i, F.property.2.1 i hi, ?_⟩
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hm _ hj j.property
  obtain ⟨s, hs, hxs⟩ := Refinements.member hc x
  refine ⟨⟨s, hs⟩, hxs, ?_⟩
  intro h
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  exact hx ⟨j.val, hj⟩

private theorem edge {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (F B : Layer U) (h : ∀ i, B.val i ⊆ avoid F i) :
    ∃ V, OpenRefinement U V ∧ ∀ x ∈ ⋃ i, F.val i ∩ B.val i,
      {v ∈ V | x ∈ v}.Subsingleton := by
  apply NetworkPairs.isolate ho hc (fun i ↦ F.val i ∩ B.val i)
    (fun i ↦ (F.property.1 i).inter (B.property.1 i))
    (F.property.2.2.subset fun _ ↦ inter_subset_left) _
    (fun i ↦ ⟨_, i.property, inter_subset_left.trans (F.property.2.1 i)⟩)
  intro i j hne
  apply disjoint_left.mpr
  intro x hi hj
  rcases trichotomous_of WellOrderingRel i j with hij | hij | hij
  · exact (h j hj.2).2 (mem_iUnion.mpr ⟨⟨i, hij⟩, hi.1⟩)
  · exact hne hij
  exact (h i hi.2).2 (mem_iUnion.mpr ⟨⟨j, hij⟩, hj.1⟩)

/-- A countable union of locally finite closed families refining each open cover
suffices for subparacompactness. -/
theorem subparacompact_of_layers
    (h : ClosedLayers X) :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨R, hr, hs, hl, hrx⟩ := h (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) fun x ↦ by
    obtain ⟨s, hu, hx⟩ := Refinements.member hc x
    exact ⟨⟨s, hu⟩, hx⟩
  let root : ℕ → Layer U := fun n ↦ ⟨R n, hr n, hs n, hl n⟩
  have hop (F : Layer U) (i : U) : IsOpen (avoid F i) :=
    (ho _ i.property).sdiff ((F.property.2.2.comp_injective Subtype.val_injective).isClosed_iUnion
      fun _ ↦ F.property.1 _)
  choose B hb hsub hlf hcov using fun F : Layer U ↦ h (avoid F) (hop F) (avoid_cover hc F)
  let child (n : ℕ) (F : Layer U) : Layer U :=
    ⟨B F n, hb F n, fun i ↦ (hsub F n i).trans sdiff_subset, hlf F n⟩
  let node (p : List ℕ × ℕ) := p.1.foldr child (root p.2)
  choose V hv hone using fun p n ↦ edge ho hc (node p) (child n (node p)) (hsub _ n)
  obtain ⟨e, he⟩ := exists_surjective_nat ((List ℕ × ℕ) × ℕ)
  refine ⟨fun n ↦ V (e n).1 (e n).2, fun n ↦ hv _ _, fun x ↦ ?_⟩
  let S := {i : U | ∃ p, x ∈ (node p).val i}
  obtain ⟨k, a, hx⟩ := hrx x
  have hne : S.Nonempty := ⟨a, ([], k), hx⟩
  obtain ⟨i, ⟨p, hi⟩, hm⟩ := (WellOrderingRel.isWellOrder (α := U)).wf.has_min S hne
  obtain ⟨n, j, hj⟩ := hcov (node p) x
  have hij : i = j := by
    rcases trichotomous_of WellOrderingRel i j with ht | ht | ht
    · exact ((hsub _ n j hj).2 (mem_iUnion.mpr ⟨⟨i, ht⟩, hi⟩)).elim
    · exact ht
    exact (hm j ⟨(n :: p.1, p.2), hj⟩ ht).elim
  subst j
  obtain ⟨m, heq⟩ := he (p, n)
  refine ⟨m, ?_⟩
  simpa only [heq] using hone p n x (mem_iUnion.mpr ⟨i, hi, hj⟩)

end TopologyByExample.Burke
