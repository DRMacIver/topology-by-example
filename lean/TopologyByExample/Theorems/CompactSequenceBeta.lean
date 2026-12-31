/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSequenceTraces
public import TopologyByExample.Theorems.LocalHausdorffRothberger
import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Obstructions to copies of the Stone–Čech compactification of the naturals

A compact copy would be sequentially compact by selection on compact
subspaces, or scattered by local Hausdorff separation and Rothberger
selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactSequence

open CoverGames CompactTests

variable {X : Type*} [TopologicalSpace X]

/-- Test only on compact Hausdorff subspaces. -/
private theorem no_beta (h : ∀ K : Set X, IsCompact K → T2Space K → IsSeqCompact K) :
    ¬ ContainsBetaNat X := by
  rintro ⟨f, hf⟩
  have hc := h (range f) (isCompact_range hf.continuous)
    hf.toHomeomorph.symm.isEmbedding.t2Space
  apply StoneCechNaturals.not_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨_, ⟨p, rfl⟩, φ, hp, hy⟩ := hc (x := f ∘ u) fun n ↦ mem_range_self _
  exact ⟨p, mem_univ p, φ, hp, hf.tendsto_nhds_iff.mpr hy⟩

/-- Coherence pulls ambient Rothberger selections back into the compact set. -/
theorem coherent_rothberger [CoherentSpace X] [R0Space X]
    (h : Wins .point .one .sequence X) : ¬ ContainsBetaNat X :=
  no_beta fun _ hk _ ↦ (Select.rothberger h).coherent hk

/-- Local Hausdorff separation forces all compact subspaces to be scattered. -/
theorem local_rothberger [LocallyHausdorffSpace X]
    (h : Wins .point .one .sequence X) : ¬ ContainsBetaNat X := by
  rintro ⟨f, hf⟩
  apply StoneCechNaturals.not_scatteredSpace
  refine ⟨fun S hs ↦ ?_⟩
  suffices f '' S = ∅ by simpa using this
  refine preperfect_empty_of_compact h (isCompact_range hf.continuous)
    (image_subset_range _ _) ?_
  rintro _ ⟨x, hx, rfl⟩
  refine accPt_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨z, ⟨hz, hs'⟩, hn⟩ := accPt_iff_nhds.mp (hs x hx) _
    (hf.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨f z, ⟨hz, mem_image_of_mem _ hs'⟩, fun e ↦ hn (hf.injective e)⟩

variable [KTwoHausdorff X]

/-- Compact Hausdorff subspaces are sequentially closed, so the
selected subsequences stay in them. -/
theorem Select.no_beta (h : Select X) : ¬ ContainsBetaNat X :=
  CompactSequence.no_beta fun _ hk _ ↦ h.two hk

/-- Rothberger selection on a k₂-Hausdorff space. -/
theorem two_rothberger (h : Wins .point .one .sequence X) : ¬ ContainsBetaNat X :=
  (Select.rothberger h).no_beta

/-- Pseudoradiality on a k₂-Hausdorff space. -/
theorem two_pseudo [RadialMore.Pseudo X] : ¬ ContainsBetaNat X :=
  Select.pseudo.no_beta

/-- Sequential compactness on a k₂-Hausdorff space. -/
theorem two_seqCompact [SeqCompactSpace X] : ¬ ContainsBetaNat X :=
  Select.seqCompact.no_beta

end TopologyByExample.CompactSequence
