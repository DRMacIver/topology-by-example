/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranches
public import TopologyByExample.Theorems.ArtinianAttachmentCovers
import Mathlib.Tactic.TypeStar

/-!
# Compactness with finitely many attached branches

A subset is compact exactly when its traces on the original space and
on each copy of the branch are compact. The analogous local size tests
use the fact that an open subset of any of these pieces becomes open
in the whole space on adjoining the finitely many joining points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u
variable {X ι T : Type u} {a : ι → X}

/-- Finitely many branches no larger than an infinite space preserve its cardinality. -/
theorem cardinality [Infinite X] [Finite ι] (ht : #T ≤ #X) : #(Branches a T) = #X := by
  have hx := aleph0_le_mk X
  have hi : #ι ≤ #X := (mk_lt_aleph0_iff.mpr inferInstance).le.trans hx
  rw [mk_congr equivSum, mk_sum, mk_sum, mk_prod]
  simp only [lift_id]
  apply Cardinal.add_eq_left hx
  refine (add_le_add hi ((Cardinal.mul_le_max _ _).trans
    (max_le (max_le hi ht) hx))).trans ?_
  exact (Cardinal.add_eq_left hx le_rfl).le

private theorem split (S : Set (Branches a T)) :
    S = old '' (old ⁻¹' S) ∪ (⋃ i, tip i '' (tip i ⁻¹' S)) ∪ (S ∩ range joint) := by
  apply Subset.antisymm
  · rintro (x | i | ⟨i, t⟩) hs
    · exact .inl (.inl (mem_image_of_mem _ hs))
    · exact .inr ⟨hs, mem_range_self i⟩
    exact .inl (.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hs⟩))
  exact union_subset (union_subset (image_preimage_subset _ _)
    (iUnion_subset fun _ ↦ image_preimage_subset _ _)) inter_subset_left

variable [TopologicalSpace X] [TopologicalSpace T]

private theorem old_open {U : Set X} (hu : IsOpen U) :
    IsOpen ((old '' U ∪ range joint) : Set (Branches a T)) := by
  refine ⟨?_, fun i ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' (old '' U ∪ range joint : Set (Branches a T)) = U by ext; simp]
    exact hu
  rw [show tip i ⁻¹' (old '' U ∪ range joint : Set (Branches a T)) = ∅ by ext; simp]
  exact isOpen_empty

private theorem tip_open (i : ι) {U : Set T} (hu : IsOpen U) :
    IsOpen ((tip i '' U ∪ range joint) : Set (Branches a T)) := by
  refine ⟨?_, fun j ↦ ?_, by simp, by simp⟩
  · rw [show old ⁻¹' (tip i '' U ∪ range joint : Set (Branches a T)) = ∅ by ext; simp]
    exact isOpen_empty
  by_cases h : i = j
  · subst j
    rw [show tip i ⁻¹' (tip i '' U ∪ range joint : Set (Branches a T)) = U by ext; simp]
    exact hu
  rw [show tip j ⁻¹' (tip i '' U ∪ range joint : Set (Branches a T)) = ∅ by ext; simp [h]]
  exact isOpen_empty

private theorem lift_nhds {B : Type u} [TopologicalSpace B] {b : B}
    {f : B → Branches a T} (hf : ∀ {U}, IsOpen U → IsOpen (f '' U ∪ range joint))
    {U : Set B} (hu : U ∈ 𝓝 b) : f '' U ∪ range joint ∈ 𝓝 (f b) := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact Filter.mem_of_superset ((hf ho).mem_nhds (Or.inl (mem_image_of_mem _ hx)))
    (union_subset_union_left _ (image_mono hv))

variable [Finite ι]

/-- Test compactness on all closed pieces. -/
theorem compact_iff (S : Set (Branches a T)) :
    IsCompact S ↔ IsCompact (old ⁻¹' S) ∧ ∀ i, IsCompact (tip i ⁻¹' S) := by
  refine ⟨fun h ↦ ⟨old_closed.isCompact_preimage h,
    fun i ↦ (tip_closed i).isCompact_preimage h⟩, fun h ↦ ?_⟩
  rw [split S]
  exact ((h.1.image old_closed.continuous).union
    (isCompact_iUnion fun i ↦ (h.2 i).image (tip_closed i).continuous)).union
    ((finite_range joint).subset inter_subset_right).isCompact

omit [Finite ι] in
private theorem lift_saturated {U : Set X} (hs : IsSaturated U) :
    IsSaturated ((old '' U ∪ range joint) : Set (Branches a T)) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro y (⟨x, hx, rfl⟩ | ⟨i, rfl⟩) z hz
  · have h : z ⤳ old x := specLE_iff_specializes.mp hz
    cases z with
    | old t =>
      exact Or.inl (mem_image_of_mem _
        (isSaturated_iff_forall_specLE.mp hs _ hx _ (hz.map continuous_project)))
    | joint i => exact Or.inr (mem_range_self i)
    | tip i t =>
      obtain ⟨z, he⟩ := h.mem_closed (tip_closed i).isClosed_range (mem_range_self t)
      contradiction
  have h : z = joint i :=
    (specLE_iff_specializes.mp hz).mem_open (open_joint i) (mem_singleton _)
  exact Or.inr ⟨i, h.symm⟩

omit [Finite ι] in
private theorem compact_inter {B : Type u} [TopologicalSpace B] [CoherentSpace B]
    {f : B → Branches a T} (hf : IsClosedEmbedding f)
    {U V : Set (Branches a T)} (hu : IsCompact U) (su : IsSaturated U)
    (hv : IsCompact V) (sv : IsSaturated V) : IsCompact (f ⁻¹' (U ∩ V)) := by
  rw [preimage_inter]
  exact CoherentSpace.isCompact_inter _ _ (hf.isCompact_preimage hu)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp su _ hx _ (hy.map hf.continuous))
    (hf.isCompact_preimage hv)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp sv _ hx _ (hy.map hf.continuous))

/-- Coherent branches preserve and reflect coherence. -/
theorem coherent_iff [CoherentSpace T] : CoherentSpace (Branches a T) ↔ CoherentSpace X := by
  constructor
  · refine fun h ↦ ⟨fun U V hu su hv sv ↦ ?_⟩
    have hi := h.isCompact_inter _ _
      ((hu.image old_closed.continuous).union (finite_range joint).isCompact)
      (lift_saturated su)
      ((hv.image old_closed.continuous).union (finite_range joint).isCompact)
      (lift_saturated sv)
    have he (S : Set X) : old ⁻¹' (old '' S ∪ range joint : Set (Branches a T)) = S := by
      ext; simp
    simpa only [preimage_inter, he] using old_closed.isCompact_preimage hi
  exact fun _ ↦ ⟨fun _ _ hu su hv sv ↦ (compact_iff _).mpr
    ⟨compact_inter old_closed hu su hv sv, fun i ↦ compact_inter (tip_closed i) hu su hv sv⟩⟩

/-- Local size bounds are unchanged when the branches satisfy the corresponding bounds. -/
theorem local_iff (hf : LocallyFiniteSpace X → LocallyFiniteSpace T)
    (hc : LocallyCountableSpace X → LocallyCountableSpace T) :
    (LocallyFiniteSpace (Branches a T) ↔ LocallyFiniteSpace X) ∧
    (LocallyCountableSpace (Branches a T) ↔ LocallyCountableSpace X) := by
  refine ⟨⟨fun _ ↦ LocallyFiniteSpace.of_embedding (old_closed (a := a) (T := T)).isEmbedding, ?_⟩,
    ⟨fun _ ↦ LocallyCountableSpace.of_embedding (old_closed (a := a) (T := T)).isEmbedding, ?_⟩⟩
  · refine fun h ↦ ⟨?_⟩
    rintro (x | i | ⟨i, t⟩)
    · obtain ⟨U, hu, ht⟩ := h.out x
      exact ⟨_, lift_nhds old_open hu, (ht.image _).union (finite_range joint)⟩
    · exact ⟨_, (open_joint i).mem_nhds (mem_singleton _), finite_singleton _⟩
    obtain ⟨U, hu, ht⟩ := (hf h).out t
    exact ⟨_, lift_nhds (tip_open i) hu, (ht.image _).union (finite_range joint)⟩
  refine fun h ↦ ⟨?_⟩
  rintro (x | i | ⟨i, t⟩)
  · obtain ⟨U, hu, ht⟩ := h.out x
    exact ⟨_, lift_nhds old_open hu, (ht.image _).union (countable_range joint)⟩
  · exact ⟨_, (open_joint i).mem_nhds (mem_singleton _), countable_singleton _⟩
  obtain ⟨U, hu, ht⟩ := (hc h).out t
  exact ⟨_, lift_nhds (tip_open i) hu, (ht.image _).union (countable_range joint)⟩

/-- Covering properties are unchanged when each passes from the space to the branch. -/
theorem covers (hk : CompactSpace X → CompactSpace T)
    (hc : CountablyCompactSpace X → CountablyCompactSpace T)
    (hl : LindelofSpace X → LindelofSpace T) :
    (CompactSpace (Branches a T) ↔ CompactSpace X) ∧
    (CountablyCompactSpace (Branches a T) ↔ CountablyCompactSpace X) ∧
    (LindelofSpace (Branches a T) ↔ LindelofSpace X) := by
  have he : (univ : Set (Branches a T)) =
      range old ∪ (⋃ i, range (tip i)) ∪ range joint := by
    simpa only [preimage_univ, image_univ, univ_inter] using split (univ : Set (Branches a T))
  have ho := old_closed (a := a) (T := T)
  refine ⟨?_, ?_, ?_⟩
  · rw [← isCompact_univ_iff, compact_iff]
    simp only [preimage_univ, isCompact_univ_iff]
    exact ⟨And.left, fun h ↦ ⟨h, fun _ ↦ hk h⟩⟩
  · constructor
    · intro _
      rw [← isCountablyCompact_univ_iff, ho.isEmbedding.isCountablyCompact_iff, image_univ]
      exact ho.isClosed_range.isCountablyCompact
    intro h
    rw [← isCountablyCompact_univ_iff, he]
    simp only [← image_univ]
    exact (((isCountablyCompact_univ_iff.mpr h).image ho.continuous).union
      (isCountablyCompact_iUnion fun i ↦
        (isCountablyCompact_univ_iff.mpr (hc h)).image (tip_closed i).continuous)).union
      (by rw [image_univ]; exact (finite_range _).isCompact.isCountablyCompact)
  constructor
  · intro _
    rw [← isLindelof_univ_iff, ho.isEmbedding.isLindelof_iff, image_univ]
    exact ho.isClosed_range.isLindelof
  intro h
  have := hl h
  rw [← isLindelof_univ_iff, he]
  exact ((isLindelof_range ho.continuous).union
    (isLindelof_iUnion fun i ↦ isLindelof_range (tip_closed i).continuous)).union
    (finite_range _).isCompact.isLindelof

end TopologyByExample.Branches
