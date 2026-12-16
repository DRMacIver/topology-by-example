/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import Mathlib.Analysis.Convex.Contractible

/-!
# Locally path-connected, locally ordered spaces

Inside an ordered neighbourhood, choose endpoints enclosing the point and
joined by a path. An arc between those endpoints covers the interval between
them. Every smaller path-connected neighbourhood is then homeomorphic to
a convex subset of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open TopologyByExample.LocalHomotopy

namespace TopologyByExample.ForbiddenTriples

universe u

private theorem ordered_piece {Y : Type*} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    {x : Y} {s : Set Y} (hs : s ∈ 𝓝 x) (hp : IsPathConnected s) :
    ∃ t ∈ 𝓝 x, ∀ v : Set Y, v ⊆ t → IsPathConnected v → ContractibleSpace v := by
  have hlow : ∃ a ∈ s, Ici a ∈ 𝓝 x := by
    by_cases h : ∃ a ∈ s, a < x
    · obtain ⟨a, ha, hax⟩ := h
      exact ⟨a, ha, Ici_mem_nhds hax⟩
    · exact ⟨x, mem_of_mem_nhds hs, mem_of_superset hs fun y hy ↦
        le_of_not_gt fun hyx ↦ h ⟨y, hy, hyx⟩⟩
  have hhigh : ∃ b ∈ s, Iic b ∈ 𝓝 x := by
    by_cases h : ∃ b ∈ s, x < b
    · obtain ⟨b, hb, hxb⟩ := h
      exact ⟨b, hb, Iic_mem_nhds hxb⟩
    · exact ⟨x, mem_of_mem_nhds hs, mem_of_superset hs fun y hy ↦
        le_of_not_gt fun hxy ↦ h ⟨y, hy, hxy⟩⟩
  obtain ⟨a, ha, ha'⟩ := hlow
  obtain ⟨b, hb, hb'⟩ := hhigh
  refine ⟨Icc a b, inter_mem ha' hb', fun v hv hvp ↦ ?_⟩
  by_cases hab : a = b
  · rw [hab, Icc_self] at hv
    obtain ⟨y, hy⟩ := hvp.nonempty
    rw [(subsingleton_of_subset_singleton hv).eq_singleton_of_mem hy]
    infer_instance
  obtain ⟨p, -⟩ := hp.joinedIn a ha b hb
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective p hab
  have he := (r.continuous.isClosedEmbedding hr).isEmbedding
  have hsub : v ⊆ range r :=
    hv.trans ((isPreconnected_range r.continuous).Icc_subset ⟨0, r.source⟩ ⟨1, r.target⟩)
  have hpath : IsPathConnected (r ⁻¹' v) := by
    rwa [he.isInducing.isPathConnected_iff, image_preimage_eq_of_subset hsub]
  have hreal := hpath.image continuous_subtypeVal
  refine (he.homeomorphOfSubsetRange hsub).contractibleSpace_iff.mp ?_
  refine (IsEmbedding.subtypeVal.homeomorphImage (r ⁻¹' v)).contractibleSpace_iff.mpr ?_
  have hc := convex_iff_ordConnected.mpr hreal.isConnected.isPreconnected.ordConnected
  exact hc.contractibleSpace hreal.nonempty

/-- Local orderability and local path connectedness give a basis of contractible open sets. -/
theorem a5_1 (X : Type u) [TopologicalSpace X] (ho : LocallyOrderableSpace X)
    (hp : LocallyPathConnectedSpace X) (hn : ¬LocalContractible X) : False := by
  apply hn
  intro x u hu
  obtain ⟨U, hU, o, ot⟩ := ho.out x
  let x' : U := ⟨x, mem_of_mem_nhds hU⟩
  obtain ⟨s, ⟨hso, hxs, hsp⟩, hs⟩ := (isOpen_isPathConnected_basis x).mem_iff.mp hU
  have hs' : Subtype.val ⁻¹' s ∈ 𝓝 x' := (hso.preimage continuous_subtypeVal).mem_nhds hxs
  obtain ⟨t, ht, htc⟩ := ordered_piece hs' (hsp.preimage_coe hs)
  obtain ⟨w, hw, hwt⟩ := (mem_nhds_subtype U x' t).mp ht
  obtain ⟨v, ⟨hvo, hxv, hvp⟩, hv⟩ :=
    (isOpen_isPathConnected_basis x).mem_iff.mp (inter_mem (inter_mem hu hU) hw)
  have hvU : v ⊆ U := hv.trans (inter_subset_left.trans inter_subset_right)
  have hv' : v ⊆ range (Subtype.val : U → X) := by rwa [Subtype.range_coe]
  refine ⟨v, hvo.mem_nhds hxv, hvo, hv.trans (inter_subset_left.trans inter_subset_left), ?_⟩
  apply (IsEmbedding.subtypeVal.homeomorphOfSubsetRange hv').contractibleSpace_iff.mp
  exact htc _ ((preimage_mono (hv.trans inter_subset_right)).trans hwt) (hvp.preimage_coe hvU)

end TopologyByExample.ForbiddenTriples
