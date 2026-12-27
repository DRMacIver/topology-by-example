/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallyDisconnectedPatches
public import TopologyByExample.Theorems.ConnectedNeighbourhoodLocus
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Cantor neighbourhoods in totally disconnected patches

An open totally disconnected part without isolated points of a
locally compact second countable Hausdorff space has a basis of
compact open Cantor sets. Local connectivity fails throughout it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x : X} {U V : Set X}

/-- A totally disconnected neighbourhood obstructs even a single
connected neighbourhood basis at a non-isolated point. -/
theorem not_hasConnectedBasisAt_of_totallyDisconnected_nhds
    (ht : IsTotallyDisconnected U) (hu : U ∈ 𝓝 x) (hx : ¬IsOpen ({x} : Set X)) :
    ¬HasConnectedBasisAt x := by
  intro h
  obtain ⟨W, hw, hp, hs⟩ := h _ hu
  have he := (ht W hs hp).eq_singleton_of_mem (mem_of_mem_nhds hw)
  rw [he] at hw
  exact hx (isOpen_iff_mem_nhds.mpr (by simpa using hw))

variable [LocallyCompactSpace X] [T2Space X] [SecondCountableTopology X]

/-- Clopen Cantor spaces form a neighbourhood basis inside any
totally disconnected open part with no isolated point. -/
theorem exists_isClopen_cantor_of_open_totallyDisconnected (ho : IsOpen U)
    (ht : IsTotallyDisconnected U) (hx : x ∈ U) (hv : V ∈ 𝓝 x)
    (hn : ∀ y ∈ U, ¬IsOpen ({y} : Set X)) :
    ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ W ⊆ U ∩ V ∧ Nonempty (W ≃ₜ (ℕ → Bool)) := by
  obtain ⟨W, hk, hw, hwx, hs⟩ := exists_isCompact_isClopen_of_open_totallyDisconnected
    (ho.inter isOpen_interior) (fun A h ↦ ht A (h.trans inter_subset_left))
      ⟨hx, mem_interior_iff_mem_nhds.mpr hv⟩
  have hsub : W ⊆ U := hs.trans inter_subset_left
  have : Nonempty W := ⟨⟨x, hwx⟩⟩
  have : CompactSpace W := isCompact_iff_compactSpace.mp hk
  have : TotallyDisconnectedSpace W :=
    totallyDisconnectedSpace_subtype_iff.mpr (fun A h ↦ ht A (h.trans hsub))
  refine ⟨W, hw, hwx, hs.trans (inter_subset_inter_right _ interior_subset), ?_⟩
  apply PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
  rintro ⟨y, hy⟩
  apply hn y.val (hsub y.property)
  simpa using hw.isOpen.isOpenMap_subtypeVal _ hy

end TopologyByExample
