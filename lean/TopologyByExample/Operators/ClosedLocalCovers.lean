/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.LocalCountabilityMaps

/-!
# Covering properties of neighbourhoods in a closed extension

Lindelöf and σ-compact neighbourhoods extend by adjoining the generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ClosedExtension

variable {X : Type*} [TopologicalSpace X]

private theorem neighbourhoods {P : Set X → Prop} {Q : Set (ClosedExtension X) → Prop}
    (hp : Q {point}) (h : ∀ K, P K → Q (insert point (some '' K))) (hx : HasNeighbourhoods P) :
    HasNeighbourhoods Q := by
  constructor
  intro z
  induction z using ClosedExtension.rec with
  | point => exact ⟨{point}, isOpen_singleton_point.mem_nhds rfl, hp⟩
  | coe x =>
    obtain ⟨K, hk, he⟩ := hx.out x
    refine ⟨_, mem_nhds_some.mpr ⟨?_, mem_insert _ _⟩, h K he⟩
    simpa only [preimage_some_insert_point, preimage_some_image_some] using hk

/-- Closed extension preserves and reflects local Lindelöfness. -/
theorem locallyLindelof_iff :
    LocallyLindelofSpace (ClosedExtension X) ↔ LocallyLindelofSpace X :=
  ⟨fun _ ↦ LocallyLindelofSpace.of_closedEmbedding isClosedEmbedding_some,
    neighbourhoods isLindelof_singleton fun _ h ↦ (h.image continuous_some).insert _⟩

/-- Closed extension preserves and reflects local σ-compactness. -/
theorem locallySigmaCompact_iff :
    LocallySigmaCompactSpace (ClosedExtension X) ↔ LocallySigmaCompactSpace X := by
  refine ⟨fun _ ↦ LocallySigmaCompactSpace.of_closedEmbedding isClosedEmbedding_some,
    neighbourhoods isCompact_singleton.isSigmaCompact fun K hk ↦ ?_⟩
  obtain ⟨U, hu, he⟩ := hk
  refine ⟨fun n ↦ insert point (some '' U n), fun n ↦ (hu n).image continuous_some |>.insert _, ?_⟩
  rw [← he, image_iUnion]
  ext z
  simp only [mem_iUnion, mem_insert_iff, exists_or, exists_const]

end TopologyByExample.ClosedExtension
