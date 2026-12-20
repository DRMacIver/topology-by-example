/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FortissimoChain.Base
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CompactOpenSaturatedCover
import TopologyByExample.Theorems.TinyBundle060
import TopologyByExample.Theorems.LeafBundle032
import TopologyByExample.Theorems.SmallClasses

/-!
# Local bases and homeomorphisms of the Fortissimo space with an upper Scott chain

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.FortissimoChain

open Point FortissimoCardinalities

/-- Lower local bases extend by adjoining the upper chain. -/
theorem wellBased : RadialMore.WellBased Point := by
  constructor
  intro z
  cases z with
  | upper x =>
    rw [← upperEmbedding.map_nhds_eq]
    exact (RadialMore.based_countable (𝓝 x)).map _
  | lower x =>
    obtain ⟨I, hI, lo, wf, B, hB⟩ := RadialMore.fort.out x
    refine ⟨I, hI, lo, wf, fun i ↦ lower '' B i ∪ range upper, ?_, ?_⟩
    · apply hasBasis_iff.mpr
      intro U
      constructor
      · intro hu
        have hu' : lower ⁻¹' U ∈ 𝓝 x :=
          lowerEmbedding.continuous.continuousAt.preimage_mem_nhds hu
        obtain ⟨i, hi⟩ := hB.mem_iff.mp hu'
        refine ⟨i, trivial, union_subset (image_subset_iff.mpr hi) ?_⟩
        rintro _ ⟨y, rfl⟩
        exact specializes_iff_pure.mp (upper_specializes_lower y x) hu
      · rintro ⟨i, _, hi⟩
        have hb : B i ∈ 𝓝 x := hB.mem_iff.mpr ⟨i, Subset.rfl⟩
        obtain ⟨W, hW, ho, hx⟩ := mem_nhds_iff.mp hb
        have hop : IsOpen (lower '' W ∪ range upper) := by
          refine ⟨?_, ?_, fun _ _ y ↦ Or.inr (mem_range_self y)⟩
          · have he : lower ⁻¹' (lower '' W ∪ range upper) = W := by ext; simp
            rwa [he]
          · have he : upper ⁻¹' (lower '' W ∪ range upper) = univ := by ext; simp
            rw [he]
            exact isOpen_univ
        exact mem_nhds_iff.mpr ⟨_, (union_subset_union (image_mono hW) Subset.rfl).trans hi,
          hop, Or.inl (mem_image_of_mem _ hx)⟩
    · exact fun _ _ hij ↦ union_subset_union (image_mono (hB.antitone hij)) Subset.rfl

/-- Closed singletons distinguish the layers, so the invariant cover criterion applies. -/
theorem compactOpen : CompactOpenHomeoGroup Point := by
  have := alephOne_uncountable
  have : AlmostDiscreteSpace Lower := Fortissimo.almostDiscreteSpace
  have : CompactOpenHomeoGroup Lower := HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup NatTopScottSpace := compactOpen_of_noetherian
  have inv (e : Point ≃ₜ Point) (z : Point) : e z ∈ range lower ↔ z ∈ range lower := by
    rw [lower_iff, lower_iff, ← image_singleton, e.isClosed_image]
  refine HomeoGroups.compactOpenHomeoGroup_of_saturated_cover lowerEmbedding.isEmbedding
    upperEmbedding.isEmbedding cover (fun h _ ↦ lowerEmbedding.isCompact_preimage h)
    (fun _ _ ↦ NoetherianSpace.isCompact _) inv ?_
  have he : range upper = (range lower)ᶜ := by ext z; cases z <;> simp
  intro e z
  rw [he, mem_compl_iff, mem_compl_iff, inv]

end TopologyByExample.FortissimoChain
