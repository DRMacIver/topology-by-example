/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Connected.Clopen

/-!
# Totally disconnected open subspaces and connected sets

In a locally compact Hausdorff space every point of a totally
disconnected open set has a clopen neighbourhood inside that set.
Consequently a nontrivial connected subset of a closed subspace
can never enter such a relatively open patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X]
  {U V S A : Set X} {x : X}

/-- A totally disconnected open patch has arbitrarily small
neighbourhoods clopen in the ambient locally compact space. -/
theorem exists_isCompact_isClopen_of_open_totallyDisconnected (ho : IsOpen U)
    (ht : IsTotallyDisconnected U) (hx : x ∈ U) :
    ∃ W, IsCompact W ∧ IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have : LocallyCompactSpace U := ho.locallyCompactSpace
  have : TotallyDisconnectedSpace U := totallyDisconnectedSpace_subtype_iff.mpr ht
  let y : U := ⟨x, hx⟩
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  obtain ⟨V, hv, hyv, hsub⟩ :=
    exists_isClopen_mem_of_isOpen isOpen_interior (mem_interior_iff_mem_nhds.mpr hy)
  have hc := (hk.of_isClosed_subset hv.isClosed (hsub.trans interior_subset)).image
    continuous_subtypeVal
  exact ⟨_, hc, ⟨hc.isClosed, ho.isOpenMap_subtypeVal _ hv.isOpen⟩,
    ⟨y, hyv, rfl⟩, Subtype.coe_image_subset _ _⟩

/-- Any connected set meeting a totally disconnected open
subspace of a locally compact Hausdorff space is a singleton. -/
theorem subsingleton_of_meets_open_totallyDisconnected (ha : IsPreconnected A)
    (ho : IsOpen U) (ht : IsTotallyDisconnected U) (hx : (A ∩ U).Nonempty) :
    A.Subsingleton := by
  obtain ⟨x, hx, hx'⟩ := hx
  obtain ⟨W, -, hw, hwx, hs⟩ := exists_isCompact_isClopen_of_open_totallyDisconnected ho ht hx'
  exact ht _ ((ha.subset_isClopen hw ⟨x, hx, hwx⟩).trans hs) ha

/-- In a closed subspace, local total disconnectedness at one
point obstructs all nontrivial connected subsets through it. -/
theorem subsingleton_of_meets_totallyDisconnected_patch (hs : IsClosed S)
    (ho : IsOpen U) (ht : IsTotallyDisconnected (U ∩ S))
    (ha : IsPreconnected A) (has : A ⊆ S) (h : (A ∩ U).Nonempty) : A.Subsingleton := by
  have : LocallyCompactSpace S := hs.locallyCompactSpace
  let i : S → X := Subtype.val
  have he : i '' (i ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_self_of_subset_left has]
  have htd : IsTotallyDisconnected (i ⁻¹' U) := by
    apply IsEmbedding.subtypeVal.isTotallyDisconnected
    rwa [image_preimage_eq_inter_range, Subtype.range_val]
  have hpre : IsPreconnected (i ⁻¹' A) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by rw [he]; exact ha)
  obtain ⟨y, hy, hu⟩ := h
  rw [← he]
  exact (subsingleton_of_meets_open_totallyDisconnected hpre
    (ho.preimage continuous_subtypeVal) htd ⟨⟨y, has hy⟩, hy, hu⟩).image _

end TopologyByExample
