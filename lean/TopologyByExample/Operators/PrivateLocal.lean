/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LindelofPrivate
public import TopologyByExample.Theorems.LindelofSigmaMaps
public import TopologyByExample.Theorems.LocalProperties

/-!
# Countable neighbourhoods and compact covers in a private extension

The projection onto the original copy has finite fibres and is proper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- Countable neighbourhoods pass in both directions. -/
theorem locallyCountable_iff : LocallyCountableSpace (PrivateExtension X) ↔
    LocallyCountableSpace X := by
  refine ⟨fun _ ↦ LocallyCountableSpace.of_embedding embedding.isEmbedding, fun h ↦ ⟨?_⟩⟩
  intro p
  obtain ⟨U, hu, hc⟩ := h.out (proj p)
  refine ⟨proj ⁻¹' U, continuous_proj.continuousAt.preimage_mem_nhds hu, ?_⟩
  have hs : (⋃ x ∈ U, insert (base x) (range (leaf x))).Countable :=
    hc.biUnion fun x _ ↦ (countable_range (leaf x)).insert _
  apply hs.mono
  rintro (x | ⟨x, i⟩) (hx : x ∈ U)
  · exact mem_iUnion₂.mpr ⟨x, hx, mem_insert _ _⟩
  exact mem_iUnion₂.mpr ⟨x, hx, mem_insert_of_mem _ (mem_range_self i)⟩

/-- The projection is a proper surjection. -/
theorem lindelofSigma_iff : LindelofSigma (PrivateExtension X) ↔ LindelofSigma X :=
  ⟨fun h ↦ h.image continuous_proj fun x ↦ ⟨base x, rfl⟩, fun h ↦ h.preimage proper_proj⟩

end TopologyByExample.PrivateExtension
