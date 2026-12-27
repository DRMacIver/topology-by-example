/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.LocallyClosed
import Mathlib.Topology.Constructions

/-!
# Compact neighbourhoods of points of subspaces

In a locally compact Hausdorff ambient space one can recognise the
points of a subspace admitting compact neighbourhoods by testing
whether they are approached by missing points of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S : Set X} {x : X}

/-- Local closedness is failure to be approximated by points of the
closure which are missing from the subset. -/
theorem isLocallyClosedAt_iff_notMem_closure_sdiff :
    IsLocallyClosedAt S x ↔ x ∉ closure (closure S \ S) := by
  rw [isLocallyClosedAt_iff_exists_inter_closure_subset, mem_closure_iff_nhds]
  constructor
  · rintro ⟨U, hu, hs⟩ h
    obtain ⟨y, hy, hyc, hyn⟩ := h U hu
    exact hyn (hs ⟨hy, hyc⟩)
  · intro h
    push Not at h
    obtain ⟨U, hu, hn⟩ := h
    exact ⟨U, hu, fun y hy ↦ by_contra fun hny ↦
      not_nonempty_iff_eq_empty.mpr hn ⟨y, hy.1, hy.2, hny⟩⟩

/-- In a Hausdorff space a compact subspace neighbourhood yields
local closedness at its centre. -/
theorem isLocallyClosedAt_of_exists_compact_mem_nhds [T2Space X] {a : S}
    (ha : ∃ K ∈ 𝓝 a, IsCompact K) : IsLocallyClosedAt S a.val := by
  obtain ⟨K, hk, hkc⟩ := ha
  obtain ⟨U, hu, hs⟩ := (mem_nhds_subtype S a K).mp hk
  refine ⟨U, hu, Subtype.val '' K, (hkc.image continuous_subtypeVal).isClosed, ?_⟩
  apply Subset.antisymm
  · exact fun y hy ↦ ⟨hy.1, ⟨y, hy.2⟩, hs hy.1, rfl⟩
  · rintro _ ⟨hy, y, -, rfl⟩
    exact ⟨hy, y.property⟩

/-- Local closedness gives a compact neighbourhood in the subspace
when the ambient space is locally compact. -/
theorem exists_compact_mem_nhds_of_isLocallyClosedAt [LocallyCompactSpace X] {a : S}
    (h : IsLocallyClosedAt S a.val) : ∃ K ∈ 𝓝 a, IsCompact K := by
  obtain ⟨L, ⟨hl, hlc⟩, he⟩ :=
    (isLocallyClosedAt_iff_exists_eq_inter_closure_of_hasBasis (compact_basis_nhds a.val)).mp h
  refine ⟨Subtype.val ⁻¹' L, (mem_nhds_subtype _ _ _).mpr ⟨L, hl, Subset.rfl⟩, ?_⟩
  rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe, inter_comm, he]
  exact hlc.inter_right isClosed_closure

/-- Exact obstruction to compact neighbourhoods in a subspace of a
locally compact Hausdorff space. -/
theorem exists_compact_mem_nhds_subtype_iff [LocallyCompactSpace X] [T2Space X] (a : S) :
    (∃ K ∈ 𝓝 a, IsCompact K) ↔ a.val ∉ closure (closure S \ S) :=
  Iff.trans
    ⟨isLocallyClosedAt_of_exists_compact_mem_nhds, exists_compact_mem_nhds_of_isLocallyClosedAt⟩
    isLocallyClosedAt_iff_notMem_closure_sdiff

end TopologyByExample
