/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTails
public import TopologyByExample.Theorems.ArtinianAttachmentCovers

/-!
# Covering tests for tails on a finite space

The extension is a finite union of closed copies of the tail and a finite
remainder. The same observation computes compactness of arbitrary sets,
and hence gives a coherence criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.UpperTails

universe u

variable {X ι T : Type u} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

omit [TopologicalSpace X] [TopologicalSpace T] in
private theorem split (S : Set (UpperTails a T)) :
    S = old '' (old ⁻¹' S) ∪ ⋃ i, tip i '' (tip i ⁻¹' S) := by
  apply Subset.antisymm
  · rintro (x | ⟨i, t⟩) hs
    · exact Or.inl (mem_image_of_mem _ hs)
    exact Or.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ hs⟩)
  exact union_subset (image_preimage_subset _ _) (iUnion_subset fun _ ↦ image_preimage_subset _ _)

private theorem lift_nhds (i : ι) {t : T} {U : Set T} (hu : U ∈ 𝓝 t) :
    (tip i '' U ∪ range old : Set (UpperTails a T)) ∈ 𝓝 (tip i t) := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have h : IsOpen ((tip i '' V ∪ range old) : Set (UpperTails a T)) := by
    refine ⟨?_, fun j ↦ ?_, fun _ _ _ ↦ Or.inr (mem_range_self _)⟩
    · rw [show old ⁻¹' (tip i '' V ∪ range old : Set (UpperTails a T)) = univ by ext; simp]
      exact isOpen_univ
    by_cases he : i = j
    · subst j
      rw [show tip i ⁻¹' (tip i '' V ∪ range old : Set (UpperTails a T)) = V by ext; simp]
      exact ho
    rw [show tip j ⁻¹' (tip i '' V ∪ range old : Set (UpperTails a T)) = ∅ by ext; simp [he]]
    exact isOpen_empty
  exact Filter.mem_of_superset (h.mem_nhds (Or.inl (mem_image_of_mem _ hx)))
    (union_subset_union_left _ (image_mono hv))

variable [Finite X] [Finite ι] [Nonempty ι]

/-- The extension has the cardinality of the infinite tail. -/
theorem cardinality [Infinite T] : #(UpperTails a T) = #T := by
  refine le_antisymm ?_ (mk_le_of_injective (tip_closed (Classical.arbitrary ι)).injective)
  have ht := aleph0_le_mk T
  have hi : #ι ≤ #T := (mk_lt_aleph0_iff.mpr inferInstance).le.trans ht
  have hx : #X ≤ #T := (mk_lt_aleph0_iff.mpr inferInstance).le.trans ht
  rw [mk_congr equivSum, mk_sum, mk_prod]
  simp only [lift_id]
  apply (add_le_add hx ((Cardinal.mul_le_max _ _).trans
    (max_le (max_le hi le_rfl) ht))).trans
  exact (Cardinal.add_eq_left ht le_rfl).le

omit [Finite ι] in
/-- Neighbourhood sizes reduce to the corresponding test on the tails. -/
theorem local_tests :
    (LocallyFiniteSpace (UpperTails a T) ↔ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace (UpperTails a T) ↔ LocallyCountableSpace T) := by
  let i := Classical.arbitrary ι
  have hi := (tip_closed (a := a) (T := T) i).isEmbedding
  refine ⟨⟨fun _ ↦ LocallyFiniteSpace.of_embedding hi, fun h ↦ ⟨?_⟩⟩,
    ⟨fun _ ↦ LocallyCountableSpace.of_embedding hi, fun h ↦ ⟨?_⟩⟩⟩
  · rintro (x | ⟨j, t⟩)
    · exact ⟨_, old_open.isOpen_range.mem_nhds (mem_range_self _), finite_range _⟩
    obtain ⟨U, hu, ht⟩ := h.out t
    exact ⟨_, lift_nhds j hu, (ht.image _).union (finite_range _)⟩
  rintro (x | ⟨j, t⟩)
  · exact ⟨_, old_open.isOpen_range.mem_nhds (mem_range_self _), countable_range _⟩
  obtain ⟨U, hu, ht⟩ := h.out t
  exact ⟨_, lift_nhds j hu, (ht.image _).union (countable_range _)⟩

omit [Nonempty ι] in
/-- Check compactness of a subset on its traces on each tail. -/
theorem compact_iff (S : Set (UpperTails a T)) :
    IsCompact S ↔ ∀ i, IsCompact (tip i ⁻¹' S) := by
  refine ⟨fun h i ↦ (tip_closed i).isCompact_preimage h, fun h ↦ ?_⟩
  rw [split S]
  exact ((toFinite _).image _).isCompact.union
    (isCompact_iUnion fun i ↦ (h i).image (tip_closed i).continuous)

omit [Nonempty ι] in
/-- Coherence passes from the tails to the extension. -/
theorem coherent [CoherentSpace T] : CoherentSpace (UpperTails a T) := by
  refine ⟨fun U V hu su hv sv ↦ (compact_iff _).mpr fun i ↦ ?_⟩
  have hi := tip_closed (a := a) (T := T) i
  rw [preimage_inter]
  exact CoherentSpace.isCompact_inter _ _ (hi.isCompact_preimage hu)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp su _ hx _ (hy.map hi.continuous))
    (hi.isCompact_preimage hv)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp sv _ hx _ (hy.map hi.continuous))

/-- The covering properties of the extension are exactly those of the tail. -/
theorem cover_tests :
    (CompactSpace (UpperTails a T) ↔ CompactSpace T) ∧
    (CountablyCompactSpace (UpperTails a T) ↔ CountablyCompactSpace T) ∧
    (LindelofSpace (UpperTails a T) ↔ LindelofSpace T) := by
  let i := Classical.arbitrary ι
  have he : (univ : Set (UpperTails a T)) = range old ∪ (⋃ j, range (tip j)) := by
    simpa only [preimage_univ, image_univ] using split (univ : Set (UpperTails a T))
  have ht := tip_closed (a := a) (T := T) i
  refine ⟨?_, ?_, ?_⟩
  · rw [← isCompact_univ_iff, compact_iff]
    simp only [preimage_univ, isCompact_univ_iff]
    exact ⟨fun h ↦ h i, fun h _ ↦ h⟩
  · constructor
    · intro _
      rw [← isCountablyCompact_univ_iff, ht.isEmbedding.isCountablyCompact_iff, image_univ]
      exact ht.isClosed_range.isCountablyCompact
    intro h
    rw [← isCountablyCompact_univ_iff, he]
    refine (finite_range _).isCompact.isCountablyCompact.union (isCountablyCompact_iUnion ?_)
    intro j
    rw [← image_univ]
    exact (isCountablyCompact_univ_iff.mpr h).image (tip_closed j).continuous
  constructor
  · intro _
    rw [← isLindelof_univ_iff, ht.isEmbedding.isLindelof_iff, image_univ]
    exact ht.isClosed_range.isLindelof
  intro h
  rw [← isLindelof_univ_iff, he]
  exact (finite_range _).isCompact.isLindelof.union
    (isLindelof_iUnion fun j ↦ isLindelof_range (tip_closed j).continuous)

end TopologyByExample.UpperTails
