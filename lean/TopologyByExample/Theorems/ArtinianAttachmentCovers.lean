/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Tactic.TypeStar

/-!
# Finite complements of closed subspaces

A closed embedding with finite complement detects compactness of every
subset via the inverse image. This also gives a test for coherence, since
adjoining the complement to a saturated subset gives a saturated subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample

namespace ClosedFiniteExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  (hf : IsClosedEmbedding f) (hc : (range f)ᶜ.Finite)

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem split (S : Set Y) : S = f '' (f ⁻¹' S) ∪ (S \ range f) := by
  rw [image_preimage_eq_inter_range, inter_union_sdiff]

omit [TopologicalSpace X] [TopologicalSpace Y] in
include hc in
private theorem remainder (S : Set Y) : (S \ range f).Finite :=
  hc.subset fun _ h ↦ h.2

include hf hc

/-- A closed embedding with finite complement detects compactness. -/
theorem isCompact_iff (S : Set Y) : IsCompact S ↔ IsCompact (f ⁻¹' S) := by
  refine ⟨hf.isCompact_preimage, fun h ↦ ?_⟩
  rw [split (f := f) S]
  exact (h.image hf.continuous).union (remainder hc S).isCompact

omit hc in
private theorem lift_saturated {U : Set X} (hs : IsSaturated U) :
    IsSaturated (f '' Uᶜ)ᶜ := by
  refine isSaturated_iff_forall_specLE.mpr ?_
  rintro y hy _ hs' ⟨x, hx, rfl⟩
  have h : f x ⤳ y := specLE_iff_specializes.mp hs'
  obtain ⟨z, rfl⟩ := h.mem_closed hf.isClosed_range (mem_range_self x)
  exact hx (isSaturated_iff_forall_specLE.mp hs z
    (by_contra fun hn ↦ hy (mem_image_of_mem f hn)) x
    (specLE_iff_specializes.mpr (hf.isEmbedding.isInducing.specializes_iff.mp h)))

/-- Coherence is equivalent on a space and a closed subspace with finite complement. -/
theorem coherent_iff : CoherentSpace Y ↔ CoherentSpace X := by
  have he (S : Set X) : f ⁻¹' (f '' Sᶜ)ᶜ = S := by
    rw [preimage_compl, preimage_image_eq _ hf.injective, compl_compl]
  constructor
  · refine fun h ↦ ⟨fun U V hu su hv sv ↦ ?_⟩
    have hi := h.isCompact_inter _ _ ((isCompact_iff hf hc _).mpr (by rwa [he]))
      (lift_saturated hf su) ((isCompact_iff hf hc _).mpr (by rwa [he]))
      (lift_saturated hf sv)
    simpa only [preimage_inter, he] using hf.isCompact_preimage hi
  refine fun h ↦ ⟨fun U V hu su hv sv ↦ (isCompact_iff hf hc _).mpr ?_⟩
  rw [preimage_inter]
  exact h.isCompact_inter _ _ (hf.isCompact_preimage hu)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp su _ hx _ (hy.map hf.continuous))
    (hf.isCompact_preimage hv)
    (isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦
      isSaturated_iff_forall_specLE.mp sv _ hx _ (hy.map hf.continuous))

omit hc in
private theorem lift_open {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    (f '' Uᶜ)ᶜ ∈ 𝓝 (f x) := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  refine Filter.mem_of_superset ((hf.isClosedMap _ ho.isClosed_compl).isOpen_compl.mem_nhds ?_)
    (compl_subset_compl.mpr (image_mono (compl_subset_compl.mpr hv)))
  rintro ⟨y, hy, he⟩
  exact hy (hf.injective he ▸ hx)

/-- A finite complement of a closed subspace preserves both local size bounds. -/
theorem local_iff :
    (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X) ∧
    (LocallyCountableSpace Y ↔ LocallyCountableSpace X) := by
  have hs (U : Set X) : (f '' Uᶜ)ᶜ ⊆ f '' U ∪ (range f)ᶜ := by
    refine fun y hy ↦ or_iff_not_imp_right.mpr fun hn ↦ ?_
    obtain ⟨x, rfl⟩ := not_not.mp hn
    exact mem_image_of_mem _ (by_contra fun h ↦ hy (mem_image_of_mem _ h))
  refine ⟨⟨fun _ ↦ LocallyFiniteSpace.of_embedding hf.isEmbedding, ?_⟩,
    ⟨fun _ ↦ LocallyCountableSpace.of_embedding hf.isEmbedding, ?_⟩⟩
  · refine fun h ↦ ⟨fun y ↦ ?_⟩
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨U, hu, ht⟩ := h.out x
      exact ⟨_, lift_open hf hu, ((ht.image _).union hc).subset (hs U)⟩
    exact ⟨_, hf.isClosed_range.isOpen_compl.mem_nhds hy, hc⟩
  refine fun h ↦ ⟨fun y ↦ ?_⟩
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    obtain ⟨U, hu, ht⟩ := h.out x
    exact ⟨_, lift_open hf hu, ((ht.image _).union hc.countable).mono (hs U)⟩
  exact ⟨_, hf.isClosed_range.isOpen_compl.mem_nhds hy, hc.countable⟩

/-- Three covering properties, two local size bounds and coherence are unchanged
by adjoining finitely many points while keeping the original subspace closed. -/
theorem covers :
    (CompactSpace Y ↔ CompactSpace X) ∧
    (CountablyCompactSpace Y ↔ CountablyCompactSpace X) ∧
    (LindelofSpace Y ↔ LindelofSpace X) ∧
    (CoherentSpace Y ↔ CoherentSpace X) ∧
    (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X) ∧
    (LocallyCountableSpace Y ↔ LocallyCountableSpace X) := by
  refine ⟨?_, ?_, ?_, coherent_iff hf hc, local_iff hf hc⟩
  · rw [← isCompact_univ_iff, ← isCompact_univ_iff, isCompact_iff hf hc, preimage_univ]
  · constructor
    · intro _
      rw [← isCountablyCompact_univ_iff, hf.isEmbedding.isCountablyCompact_iff, image_univ]
      exact hf.isClosed_range.isCountablyCompact
    intro h
    rw [← isCountablyCompact_univ_iff, ← union_compl_self (range f), ← image_univ]
    exact ((isCountablyCompact_univ_iff.mpr h).image hf.continuous).union
      (by rw [image_univ]; exact hc.isCompact.isCountablyCompact)
  constructor
  · intro _
    rw [← isLindelof_univ_iff, hf.isEmbedding.isLindelof_iff, image_univ]
    exact hf.isClosed_range.isLindelof
  intro _
  rw [← isLindelof_univ_iff, ← union_compl_self (range f), ← image_univ]
  exact (isLindelof_univ.image hf.continuous).union (by
    rw [image_univ]; exact hc.isCompact.isLindelof)

end ClosedFiniteExtension

namespace ChainAttachment

universe u
variable {X ι : Type u} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [Finite ι]

/-- The attachment preserves the cardinality of an infinite space. -/
theorem cardinality [Infinite X] : #(ChainAttachment a m) = #X := by
  rw [mk_congr equivSum, mk_sum, lift_id, lift_id]
  exact Cardinal.add_eq_left (aleph0_le_mk X)
    ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk X))

/-- All six covering and local properties are preserved by a finite family of attachments. -/
theorem covers [TopologicalSpace X] :
    (CompactSpace (ChainAttachment a m) ↔ CompactSpace X) ∧
    (CountablyCompactSpace (ChainAttachment a m) ↔ CountablyCompactSpace X) ∧
    (LindelofSpace (ChainAttachment a m) ↔ LindelofSpace X) ∧
    (CoherentSpace (ChainAttachment a m) ↔ CoherentSpace X) ∧
    (LocallyFiniteSpace (ChainAttachment a m) ↔ LocallyFiniteSpace X) ∧
    (LocallyCountableSpace (ChainAttachment a m) ↔ LocallyCountableSpace X) :=
  ClosedFiniteExtension.covers old_closed finite_compl

end ChainAttachment

end TopologyByExample
