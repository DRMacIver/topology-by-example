/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoTypes
import TopologyByExample.Theorems.TorontoCovers
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Countably compact regular Toronto spaces are Noetherian

All subsets of any small closed set are countably compact.
For spaces with isolated points this applies on neighbourhoods.
Countable compactness promotes the local conclusion to the
Noetherian property of the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Toronto

open Cardinal hiding univ

variable {Y : Type*} [TopologicalSpace Y]

/-- Countable compactness upgrades to the Noetherian property when
every point has a neighbourhood all of whose subsets are countably compact. -/
theorem local_test [CountablyCompactSpace Y]
    (h : ∀ y : Y, ∃ F ∈ 𝓝 y, ∀ S ⊆ F, IsCountablyCompact S) :
    NoetherianSpace Y := by
  refine wellFoundedGT_iff_monotone_chain_condition.mpr fun U ↦ ?_
  let V (n : ℕ) := (U n : Set Y)
  have ho : ∀ n, IsOpen (V n) := fun n ↦ (U n).isOpen
  have hm : Monotone V := fun _ _ h ↦ U.monotone h
  let W n := interior ((⋃ i, V i)ᶜ ∪ V n)
  have hw : Monotone W := fun _ _ h ↦ interior_mono (union_subset_union_right _ (hm h))
  have hc : univ ⊆ ⋃ n, W n := by
    intro y _
    obtain ⟨F, hf, hs⟩ := h y
    obtain ⟨n, hn⟩ := (hs (F ∩ ⋃ i, V i) inter_subset_left).elim_directed_cover
      V ho inter_subset_right hm.directed_le
    refine mem_iUnion.mpr ⟨n, mem_interior_iff_mem_nhds.mpr (mem_of_superset hf ?_)⟩
    intro z hz
    by_cases ht : z ∈ ⋃ i, V i
    · exact .inr (hn ⟨hz, ht⟩)
    exact .inl ht
  obtain ⟨n, hn⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_directed_cover
    W (fun _ ↦ isOpen_interior) hc hw.directed_le
  refine ⟨n, fun m h ↦ le_antisymm (U.monotone h) ?_⟩
  intro y hy
  exact (interior_subset (hn (mem_univ y))).resolve_left fun h ↦ h (mem_iUnion.mpr ⟨m, hy⟩)

variable [TorontoSpace Y] [CountablyCompactSpace Y]

/-- Every subset of a small closed set is closed in a copy of the full space. -/
theorem closed_subsets [Infinite Y] (F : Set Y) (hf : IsClosed F) (hc : #F < #Y)
    (S : Set Y) (hs : S ⊆ F) : IsCountablyCompact S := by
  let A := (F \ S)ᶜ
  have hm : #A = #Y := mk_compl_of_infinite _ ((mk_le_mk_of_subset sdiff_subset).trans_lt hc)
  obtain ⟨e⟩ := TorontoSpace.out A (Cardinal.eq.mp hm.symm)
  have : CountablyCompactSpace A := (Homeomorph.countablyCompactSpace_iff e).mp inferInstance
  have ht := Subtype.isCountablyCompact_iff.mp
    (hf.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ A))).isCountablyCompact
  rwa [image_preimage_eq_inter_range, Subtype.range_coe,
    show F ∩ A = S by unfold A; grind] at ht

/-- Regularity supplies closed neighbourhoods small enough for the local test. -/
theorem noetherian [RegularSpace Y] : NoetherianSpace Y := by
  rcases finite_or_infinite Y with h | h
  · infer_instance
  by_cases hi : HasIsolatedPoint Y
  · apply local_test
    intro y
    obtain ⟨U, hu, hy, hs⟩ := TorontoCovers.small_neighbourhood y
    obtain ⟨F, hf, hc, hv⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hy)
    exact ⟨F, hf, closed_subsets F hc ((mk_le_mk_of_subset hv).trans_lt hs)⟩
  exact TorontoSpace.noetherian hi

end Toronto

end TopologyByExample.HalfLineBridges
