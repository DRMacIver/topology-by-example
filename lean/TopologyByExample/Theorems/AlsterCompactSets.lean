/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterMaps
public import TopologyByExample.Theorems.CompactOuterCharacter

/-!
# Alster spaces of countable type

The intersection of a countable outer base need not equal the compact
set, but is again compact. Passing to this larger compact Gδ removes
any need for separation in the σ-compactness criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every compact set in a space of countable type is contained in a compact Gδ. -/
theorem CountableTypeSpace.exists_compact_gdelta (h : CountableTypeSpace X)
    {K : Set X} (hk : IsCompact K) :
    ∃ G : Set X, IsCompact G ∧ IsGδ G ∧ K ⊆ G := by
  obtain ⟨L, hkl, hl, hc⟩ := h K hk
  obtain ⟨V, hv⟩ := (𝓝ˢ L).exists_antitone_basis
  choose U hu hs ht using fun n ↦ mem_nhdsSet_iff_exists.mp (hv.mem n)
  refine ⟨⋂ n, U n, ?_, .iInter_of_isOpen hu, hkl.trans (subset_iInter hs)⟩
  refine isCompact_of_finite_subcover fun W ho hw ↦ ?_
  obtain ⟨D, hd⟩ := hl.elim_finite_subcover W ho ((subset_iInter hs).trans hw)
  obtain ⟨n, hn⟩ := hv.mem_iff.mp ((isOpen_biUnion fun i _ ↦ ho i).mem_nhdsSet.mpr hd)
  exact ⟨D, (iInter_subset U n).trans ((ht n).trans hn)⟩

namespace Alster

/-- A cofinal family of compact Gδ sets suffices for σ-compactness in an Alster space. -/
theorem sigmaCompact (h : Alster X)
    (hg : ∀ K : Set X, IsCompact K → ∃ G : Set X, IsCompact G ∧ IsGδ G ∧ K ⊆ G) :
    SigmaCompactSpace X := by
  classical
  let 𝒢 := {G : Set X | IsCompact G ∧ IsGδ G}
  have hc (K : Set X) (hk : IsCompact K) :
      ∃ D : Finset (Set X), (∀ U ∈ D, U ∈ 𝒢) ∧ K ⊆ ⋃ U ∈ D, U := by
    obtain ⟨G, hG, ho, hs⟩ := hg K hk
    refine ⟨{G}, ?_, ?_⟩
    · simpa only [Finset.mem_singleton, forall_eq] using (show G ∈ 𝒢 from ⟨hG, ho⟩)
    simpa using hs
  obtain ⟨D, hd, hdc, he⟩ := h 𝒢 (fun _ ha ↦ ha.2) hc
  exact isSigmaCompact_univ_iff.mp (he ▸ isSigmaCompact_sUnion_of_isCompact hdc
    (fun _ hu ↦ (hd hu).1))

/-- Countable type gives the converse to σ-compactness implying the Alster property. -/
theorem sigmaCompact_of_countableType (h : Alster X) (hc : CountableTypeSpace X) :
    SigmaCompactSpace X :=
  h.sigmaCompact fun _ hk ↦ hc.exists_compact_gdelta hk

end Alster

end TopologyByExample
