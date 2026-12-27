/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNeighbourhoods
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Baire.Lemmas

/-!
# Baire spaces with no compact neighbourhoods

A nonempty Hausdorff Baire space which is a countable union of
compact sets has a compact neighbourhood somewhere. We give the
obstruction for subspaces in terms of points missing from the
closure, and pass it up from a relatively closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty σ-compact Hausdorff Baire space has a compact
neighbourhood at some point. -/
theorem exists_compact_mem_nhds_of_baire_sigmaCompact
    (X : Type*) [TopologicalSpace X] [T2Space X] [BaireSpace X] [Nonempty X]
    [SigmaCompactSpace X] : ∃ x : X, ∃ K ∈ 𝓝 x, IsCompact K := by
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (isCompact_compactCovering X n).isClosed) (iUnion_compactCovering X)
  exact ⟨x, _, mem_interior_iff_mem_nhds.mp hx, isCompact_compactCovering X n⟩

/-- A nonempty Baire subspace approached everywhere by its missing
closure points cannot be σ-compact. -/
theorem not_sigmaCompactSpace_of_subset_closure_sdiff [T2Space X] {S : Set X}
    [BaireSpace S]
    (hn : S.Nonempty) (hs : S ⊆ closure (closure S \ S)) : ¬ SigmaCompactSpace S := by
  have : Nonempty S := hn.to_subtype
  intro h
  obtain ⟨a, ha⟩ := exists_compact_mem_nhds_of_baire_sigmaCompact S
  exact isLocallyClosedAt_iff_notMem_closure_sdiff.mp
    (isLocallyClosedAt_of_exists_compact_mem_nhds ha) (hs a.property)

/-- Failure of σ-compactness passes from a relatively closed
subspace to the ambient subspace. -/
theorem not_sigmaCompactSpace_of_inter_isClosed {S D : Set X}
    (hd : IsClosed D) (h : ¬SigmaCompactSpace (S ∩ D : Set X)) : ¬ SigmaCompactSpace S := by
  intro hs
  have hc : IsClosed ((Subtype.val : S → X) ⁻¹' D) := hd.preimage continuous_subtypeVal
  have hk := isSigmaCompact_iff_sigmaCompactSpace.mpr hc.sigmaCompactSpace
  rw [Subtype.isSigmaCompact_iff, Subtype.image_preimage_coe] at hk
  exact h (isSigmaCompact_iff_sigmaCompactSpace.mp hk)

end TopologyByExample
