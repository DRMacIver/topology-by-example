/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCoverings
import Mathlib.Tactic.TypeStar

/-!
# Two disjoint families and low-order covers

Two disjoint families have order at most two. Normality permits the
families to be shrunk to locally finite families by shrinking their
two total open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X ι : Type*}

private theorem subsingleton_at {V : ι → Set X}
    (hd : Pairwise (fun i j ↦ Disjoint (V i) (V j))) (x : X) :
    {i | x ∈ V i}.Subsingleton := by
  intro i hi j hj
  exact by_contra fun h ↦ disjoint_left.mp (hd h) hi hj

private theorem order_two {V W : ι → Set X} (hv : Pairwise (fun i j ↦ Disjoint (V i) (V j)))
    (hw : Pairwise (fun i j ↦ Disjoint (W i) (W j))) (x : X) :
    {i | x ∈ V i ∪ W i}.Finite ∧ {i | x ∈ V i ∪ W i}.ncard ≤ 1 + 1 := by
  have a := subsingleton_at hv x
  have b := subsingleton_at hw x
  exact ⟨a.finite.union b.finite, (ncard_union_le _ _).trans
    (Nat.add_le_add ((ncard_le_one a.finite).mpr fun _ hi _ hj ↦ a hi hj)
      ((ncard_le_one b.finite).mpr fun _ hi _ hj ↦ b hi hj))⟩

private theorem indexed_cover {V W : ι → Set X}
    (hc : (⋃ i, V i) ∪ (⋃ i, W i) = univ) : ⋃ i, V i ∪ W i = univ := by
  rw [iUnion_union_distrib, hc]

variable [TopologicalSpace X]

/-- Countable disjoint refinements bound the covering dimension in a normal nodec space. -/
theorem dimAtMostOne_of_normal [NormalSpace X] (h : NodecSpace X) : DimAtMostOneSpace X := by
  constructor
  intro m U ho hc
  obtain ⟨V, W, hv, hw, hs, hd, he, ha⟩ := h.countable_disjoint_refinement U ho hc
  exact ⟨fun i ↦ V i ∪ W i, fun i ↦ (hv i).union (hw i), hs, indexed_cover ha,
    fun x ↦ (order_two hd he x).2⟩

/-- A collectionwise Hausdorff nodec space has covering dimension at most one. -/
theorem dimAtMostOne_of_collectionwiseHausdorff [CollectionwiseHausdorffSpace X]
    (h : NodecSpace X) : DimAtMostOneSpace X := by
  constructor
  intro m U ho hc
  obtain ⟨V, W, hv, hw, hs, hd, he, ha⟩ := h.disjoint_refinement U ho hc
  exact ⟨fun i ↦ V i ∪ W i, fun i ↦ (hv i).union (hw i), hs, indexed_cover ha,
    fun x ↦ (order_two hd he x).2⟩

private theorem point_finite {U : Set (Set X)} {V W : U → Set X} (hv : ∀ i, IsOpen (V i))
    (hw : ∀ i, IsOpen (W i)) (hs : ∀ i : U, V i ∪ W i ⊆ i.val)
    (hd : Pairwise (fun i j ↦ Disjoint (V i) (V j)))
    (he : Pairwise (fun i j ↦ Disjoint (W i) (W j))) (ha : (⋃ i, V i) ∪ (⋃ i, W i) = univ) :
    ∃ T : Set (Set X), (∀ t ∈ T, IsOpen t) ∧ ⋃₀ T = univ ∧
      (∀ x, {t : T | x ∈ (t : Set X)}.Finite) ∧ ∀ t ∈ T, ∃ u ∈ U, t ⊆ u := by
  let A (i : U) := V i ∪ W i
  refine ⟨range A, forall_mem_range.mpr fun i ↦ (hv i).union (hw i),
    by rw [sUnion_range]; exact indexed_cover ha, ?_, ?_⟩
  · intro x
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((order_two hd he x).1.image A).subset
    rintro _ ⟨⟨_, i, rfl⟩, hx, rfl⟩
    exact ⟨i, hx, rfl⟩
  rintro _ ⟨i, rfl⟩
  exact ⟨_, i.property, hs i⟩

/-- Normal nodec spaces are countably paracompact. -/
theorem countablyParacompact [NormalSpace X] (h : NodecSpace X) :
    CountablyParacompactSpace X := by
  have : CountablyMetacompactSpace X := by
    constructor
    intro U hu ho hc
    have := hu.to_subtype
    obtain ⟨V, W, hv, hw, hs, hd, he, ha⟩ := h.countable_disjoint_refinement
      (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by rwa [← sUnion_eq_iUnion])
    exact point_finite hv hw hs hd he ha
  exact countablyParacompactSpace_of_normal_countablyMetacompact

/-- Collectionwise Hausdorff nodec spaces are metacompact. -/
theorem metacompact [CollectionwiseHausdorffSpace X] (h : NodecSpace X) :
    MetacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨V, W, hv, hw, hs, hd, he, ha⟩ := h.disjoint_refinement
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by rwa [← sUnion_eq_iUnion])
  exact point_finite hv hw hs hd he ha

private theorem restrict_locallyFinite {V : ι → Set X} (hv : ∀ i, IsOpen (V i))
    (hd : Pairwise (fun i j ↦ Disjoint (V i) (V j))) {G : Set X}
    (hs : closure G ⊆ ⋃ i, V i) : LocallyFinite (fun i ↦ V i ∩ G) := by
  intro x
  by_cases h : x ∈ closure G
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hs h)
    refine ⟨_, (hv _).mem_nhds hi, (finite_singleton i).subset ?_⟩
    rintro j ⟨y, hy, hyi⟩
    exact by_contra fun h ↦ disjoint_left.mp (hd h) hy.1 hyi
  refine ⟨_, isClosed_closure.isOpen_compl.mem_nhds h, finite_empty.subset ?_⟩
  rintro j ⟨y, hy, hy'⟩
  exact (hy' (subset_closure hy.2)).elim

/-- With both separation hypotheses, the two disjoint families shrink to a
locally finite open refinement. -/
theorem paracompact [NormalSpace X] [CollectionwiseHausdorffSpace X] (h : NodecSpace X) :
    ParacompactSpace X := by
  apply paracompactSpace_iff_sets.mpr
  intro U ho hc
  obtain ⟨V, W, hv, hw, hs, hd, he, ha⟩ := h.disjoint_refinement
    (fun i : U ↦ i.val) (fun i ↦ ho _ i.property) (by rwa [← sUnion_eq_iUnion])
  have hs' : (⋃ i, W i)ᶜ ⊆ ⋃ i, V i := fun x hx ↦
    (show x ∈ (⋃ i, V i) ∪ (⋃ i, W i) from ha.symm ▸ mem_univ x).resolve_right hx
  obtain ⟨G, hg, hsg, hgv⟩ := normal_exists_closure_subset
    (isOpen_iUnion hw).isClosed_compl (isOpen_iUnion hv) hs'
  obtain ⟨H, hh, hsh, hhw⟩ := normal_exists_closure_subset hg.isClosed_compl (isOpen_iUnion hw)
    (show Gᶜ ⊆ ⋃ i, W i from fun x hx ↦ by_contra fun h ↦ hx (hsg h))
  let A := Sum.elim (fun i ↦ V i ∩ G) (fun i ↦ W i ∩ H)
  have hl : LocallyFinite A := (restrict_locallyFinite hv hd hgv).sumElim
    (restrict_locallyFinite hw he hhw)
  refine ⟨range A, forall_mem_range.mpr ?_, ?_, hl.on_range, ?_⟩
  · rintro (i | i)
    · exact (hv i).inter hg
    exact (hw i).inter hh
  · rw [sUnion_range]
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    by_cases hx : x ∈ G
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hgv (subset_closure hx))
      exact ⟨.inl i, hi, hx⟩
    have h := hsh hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hhw (subset_closure h))
    exact ⟨.inr i, hi, h⟩
  rintro _ ⟨(i | i), rfl⟩
  · exact ⟨_, i.property, fun _ hx ↦ hs i (.inl hx.1)⟩
  exact ⟨_, i.property, fun _ hx ↦ hs i (.inr hx.1)⟩

end TopologyByExample.NodecSpace
