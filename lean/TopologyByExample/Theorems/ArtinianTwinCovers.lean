/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchCovers
import all TopologyByExample.Theorems.ArtinianBranchCovers

/-!
# Covering properties supplied by large branches

When a finite family of branches is attached to a smaller compact space, the branches
determine the cardinal and covering bounds. Repeated attachment points are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X ι T : Type u} {a : ι → X} [Finite ι] [Nonempty ι]

omit [Nonempty ι] in
private theorem cardinality_le [Infinite T] (ht : #X ≤ #T) : #(Branches a T) ≤ #T := by
  have hx := aleph0_le_mk T
  have hi : #ι ≤ #T := (mk_lt_aleph0_iff.mpr inferInstance).le.trans hx
  rw [mk_congr equivSum, mk_sum, mk_sum, mk_prod]
  simp only [lift_id]
  apply (add_le_add ht (add_le_add hi ((Cardinal.mul_le_max _ _).trans
    (max_le (max_le hi le_rfl) hx)))).trans
  rw [Cardinal.add_eq_left hx le_rfl, Cardinal.add_eq_left hx le_rfl]

variable [TopologicalSpace X] [TopologicalSpace T]

/-- Large branches determine the cardinality. -/
theorem cardinality_right [Infinite T] (ht : #X ≤ #T) : #(Branches a T) = #T :=
  le_antisymm (cardinality_le ht)
    (mk_le_of_injective (tip_closed (Classical.arbitrary ι)).injective)

omit [Finite ι] [Nonempty ι] in
private theorem tip_saturated (i : ι) {U : Set T} (hs : IsSaturated U) :
    IsSaturated ((tip i '' U ∪ range joint) : Set (Branches a T)) := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro y (⟨x, hx, rfl⟩ | ⟨j, rfl⟩) z hz
  · have h : z ⤳ tip i x := specLE_iff_specializes.mp hz
    rcases h.mem_open (open_branch i) (Or.inr (mem_range_self _)) with he | ⟨t, rfl⟩
    · exact Or.inr ⟨i, he.symm⟩
    have ht := (tip_closed i).isEmbedding.isInducing.specializes_iff.mp h
    exact Or.inl (mem_image_of_mem _ (isSaturated_iff_forall_specLE.mp hs _ hx _
      (specLE_iff_specializes.mpr ht)))
  exact Or.inr ⟨j, ((specLE_iff_specializes.mp hz).mem_open (open_joint j)
    (mem_singleton _)).symm⟩

/-- A coherent original space leaves coherence to be tested on a branch. -/
theorem coherent_right [CoherentSpace X] : CoherentSpace (Branches a T) ↔ CoherentSpace T := by
  refine ⟨fun h ↦ ⟨fun U V hu su hv sv ↦ ?_⟩, fun _ ↦ coherent_iff.mpr inferInstance⟩
  let i := Classical.arbitrary ι
  have hi := h.isCompact_inter _ _
    ((hu.image (tip_closed i).continuous).union (finite_range joint).isCompact)
    (tip_saturated i su)
    ((hv.image (tip_closed i).continuous).union (finite_range joint).isCompact)
    (tip_saturated i sv)
  have he (S : Set T) : tip i ⁻¹' (tip i '' S ∪ range joint : Set (Branches a T)) = S := by
    ext; simp
  simpa only [preimage_inter, he] using (tip_closed i).isCompact_preimage hi

/-- Local size bounds when the old space is countable. -/
theorem local_right [Countable X] :
    (LocallyFiniteSpace (Branches a T) ↔ LocallyFiniteSpace X ∧ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace (Branches a T) ↔ LocallyCountableSpace T) := by
  let i := Classical.arbitrary ι
  refine ⟨⟨fun _ ↦
    ⟨LocallyFiniteSpace.of_embedding (old_closed (a := a) (T := T)).isEmbedding,
    LocallyFiniteSpace.of_embedding (tip_closed (a := a) (T := T) i).isEmbedding⟩, fun h ↦ ?_⟩,
    ⟨fun _ ↦
      LocallyCountableSpace.of_embedding (tip_closed (a := a) (T := T) i).isEmbedding, fun h ↦ ?_⟩⟩
  · exact (local_iff (fun _ ↦ h.2) (fun _ ↦ ⟨fun t ↦ by
      obtain ⟨U, hu, ht⟩ := h.2.out t
      exact ⟨U, hu, ht.countable⟩⟩)).1.mpr h.1
  constructor
  rintro (x | j | ⟨j, t⟩)
  · exact ⟨_, lift_nhds old_open (Filter.univ_mem),
      (countable_univ.image _).union (countable_range joint)⟩
  · exact ⟨_, (open_joint j).mem_nhds (mem_singleton _), countable_singleton _⟩
  obtain ⟨U, hu, ht⟩ := h.out t
  exact ⟨_, lift_nhds (tip_open j) hu, (ht.image _).union (countable_range joint)⟩

/-- Compactness, countable compactness and Lindelöfness are determined by a branch
when the original space is compact. -/
theorem covers_right [CompactSpace X] :
    (CompactSpace (Branches a T) ↔ CompactSpace T) ∧
    (CountablyCompactSpace (Branches a T) ↔ CountablyCompactSpace T) ∧
    (LindelofSpace (Branches a T) ↔ LindelofSpace T) := by
  let i := Classical.arbitrary ι
  have he : (univ : Set (Branches a T)) =
      range old ∪ (⋃ j, range (tip j)) ∪ range joint := by
    simpa only [preimage_univ, image_univ, univ_inter] using split (univ : Set (Branches a T))
  have ht := tip_closed (a := a) (T := T) i
  refine ⟨?_, ?_, ?_⟩
  · rw [← isCompact_univ_iff, compact_iff]
    simp only [preimage_univ, isCompact_univ_iff]
    exact ⟨fun h ↦ h.2 i, fun h ↦ ⟨inferInstance, fun _ ↦ h⟩⟩
  · constructor
    · intro _
      rw [← isCountablyCompact_univ_iff, ht.isEmbedding.isCountablyCompact_iff, image_univ]
      exact ht.isClosed_range.isCountablyCompact
    intro h
    rw [← isCountablyCompact_univ_iff, he]
    simp only [← image_univ]
    exact ((isCompact_univ.isCountablyCompact.image old_closed.continuous).union
      (isCountablyCompact_iUnion fun j ↦
        (isCountablyCompact_univ_iff.mpr h).image (tip_closed j).continuous)).union
      (by rw [image_univ]; exact (finite_range _).isCompact.isCountablyCompact)
  constructor
  · intro _
    rw [← isLindelof_univ_iff, ht.isEmbedding.isLindelof_iff, image_univ]
    exact ht.isClosed_range.isLindelof
  intro h
  rw [← isLindelof_univ_iff, he]
  exact ((isLindelof_range old_closed.continuous).union
    (isLindelof_iUnion fun j ↦ isLindelof_range (tip_closed j).continuous)).union
    (finite_range _).isCompact.isLindelof

end TopologyByExample.Branches
