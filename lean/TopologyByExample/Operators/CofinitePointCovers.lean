/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.ExtensionTransfers

/-!
# Small families of open sets at a cofinite point

A countable network needs just one more singleton in a cofinite extension.
Subspaces containing the new point are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- The subspaces that meet the extra point are automatically paracompact. -/
theorem hereditarilyParacompact_iff :
    HereditarilyParacompactSpace (CofinitePoint X) ↔ HereditarilyParacompactSpace X := by
  refine ⟨fun _ ↦ paracompact_reflect, fun h ↦ ⟨fun S ↦ ?_⟩⟩
  by_cases hp : point ∈ S
  · have : CompactSpace S := isCompact_iff_compactSpace.mp (compact_of_mem hp)
    infer_instance
  have hs : S ⊆ range base := by
    rintro (_ | x) hx
    · exact (hp hx).elim
    exact ⟨x, rfl⟩
  exact (openEmbedding.isEmbedding.homeomorphOfSubsetRange hs).paracompactSpace_iff.mp (h.out _)

/-- The new singleton supplements the old network. -/
theorem countableNetwork_iff : CountableNetwork (CofinitePoint X) ↔ CountableNetwork X := by
  refine ⟨fun _ ↦ CountableNetwork.of_isInducing openEmbedding.isInducing, fun h ↦ ?_⟩
  obtain ⟨N, hc, hn⟩ := h.out
  refine ⟨_, (hc.image (Set.image base)).insert {point}, ?_⟩
  rintro (_ | x) U hu hx
  · exact ⟨_, mem_insert _ _, rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hxv, hs⟩ := hn x _ hu.1 hx
  exact ⟨_, mem_insert_of_mem _ (mem_image_of_mem _ hv), mem_image_of_mem _ hxv,
    image_subset_iff.mpr hs⟩

end TopologyByExample.CofinitePoint
