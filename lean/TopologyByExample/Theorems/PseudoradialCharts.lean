/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Compact Hausdorff images in locally Hausdorff pseudoradial spaces

Inside a Hausdorff neighbourhood the compact image of a small part of the
domain is closed. This suffices to keep a subsequential limit inside the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.RadialMore.Pseudo

variable {X : Type*} [TopologicalSpace X] [Pseudo X]

private theorem isSeqCompact_in_chart {C U : Set X} (hc : IsCompact C)
    (hu : IsOpen U) [T2Space U] (hs : C ⊆ U) : IsSeqCompact C := by
  intro u h
  obtain ⟨p, hp, hcl⟩ := hc.isCountablyCompact.seq_clusterPt u (Eventually.of_forall h)
  obtain ⟨y, hy, φ, hφ, ht⟩ := subsequence_in_open hu (hs hp) hcl
  refine ⟨y, ?_, φ, hφ, ht⟩
  have he : (Subtype.val : U → X) '' (Subtype.val ⁻¹' C) = C :=
    image_preimage_eq_of_subset fun x hx ↦ ⟨⟨x, hs hx⟩, rfl⟩
  have hk : IsCompact (Subtype.val ⁻¹' C : Set U) :=
    IsEmbedding.subtypeVal.isCompact_iff.mpr (by rwa [he])
  change (⟨y, hy⟩ : U) ∈ Subtype.val ⁻¹' C
  rw [← hk.isClosed.closure_eq, IsEmbedding.subtypeVal.isInducing.closure_eq_preimage_closure_image,
    he]
  exact mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ h _)

variable [LocallyHausdorffSpace X]

/-- Compact Hausdorff spaces have sequentially compact images in locally Hausdorff
pseudoradial spaces. -/
theorem isSeqCompact_range {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : Continuous f) : IsSeqCompact (range f) := by
  intro u hu
  choose v hv using hu
  obtain ⟨p, -, hp⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt v
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨U, hu, ht⟩ := LocallyHausdorffSpace.out (f p)
  have : T2Space (interior U) := (IsEmbedding.inclusion interior_subset).t2Space
  obtain ⟨C, hc, hpc, hs⟩ := exists_compact_subset (isOpen_interior.preimage hf)
    (show p ∈ f ⁻¹' interior U from mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨φ, hφ, hC⟩ := extraction_of_frequently_atTop
    (mapClusterPt_iff_frequently.mp hp C (mem_interior_iff_mem_nhds.mp hpc))
  have hseq := isSeqCompact_in_chart (hc.image hf) isOpen_interior (image_subset_iff.mpr hs)
  obtain ⟨y, hy, ψ, hψ, hlim⟩ := hseq (x := u ∘ φ) fun n ↦ ⟨v (φ n), hC n, hv _⟩
  exact ⟨y, image_subset_range _ _ hy, φ ∘ ψ, hφ.comp hψ, hlim⟩

/-- A locally Hausdorff pseudoradial space has no copy of βℕ. -/
theorem no_beta_of_locallyHausdorff : ¬ ContainsBetaNat X := by
  intro h
  obtain ⟨f, hf⟩ := h.out
  apply StoneCechNaturals.not_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨_, ⟨p, rfl⟩, φ, hφ, hy⟩ :=
    isSeqCompact_range hf.continuous (x := f ∘ u) fun n ↦ mem_range_self _
  exact ⟨p, mem_univ p, φ, hφ, hf.tendsto_nhds_iff.mpr hy⟩

end TopologyByExample.RadialMore.Pseudo
