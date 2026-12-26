/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactNetwork
import TopologyByExample.Theorems.RelativeCompactTraces
import TopologyByExample.Theorems.TinyBundle048

/-!
# Bases from k-networks in core-compact spaces

In a core-compact space a countable k-network yields a countable basis
by taking interiors of finite unions. A sequence escaping all such finite
unions would contradict relative sequential compactness. Applying the same
argument locally to a σ-locally finite k-network gives first countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X]

private theorem finite_union_nhds {N : Set (Set X)} (hc : N.Countable) (hn : IsKNetwork N)
    {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
    ∃ F ⊆ N, F.Finite ∧ ⋃₀ F ∈ 𝓝 x ∧ ⋃₀ F ⊆ U := by
  have : CoreCompactSpace U := coreCompactSpace_of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
  have : CountableKNetwork X := ⟨⟨N, hc, hn⟩⟩
  have : CountableKNetwork U := CountableKNetwork.of_isInducing (IsInducing.subtypeVal (t := U))
  have : CountableNetwork U := CountableKNetwork.network
  have : HereditarilyLindelofSpace U := CountableNetwork.hereditarilyLindelof
  obtain ⟨V, hv, hvx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ
    (⟨x, hx⟩ : U) (mem_univ _)
  obtain ⟨B, he, hb⟩ := finite_layers (hc.mono (show {s ∈ N | s ⊆ U} ⊆ N from
    fun _ h ↦ h.1))
  let A (n : ℕ) := ⋃ i ∈ Iic n, B i
  have ha (n : ℕ) : A n ⊆ {s ∈ N | s ⊆ U} := by
    rw [← he]
    exact iUnion₂_subset fun i _ ↦ subset_iUnion B i
  by_contra h
  have hbad (n : ℕ) : ∃ y ∈ V, y.val ∉ ⋃₀ A n := by
    by_contra! hne
    refine h ⟨A n, fun _ hs ↦ (ha n hs).1, (finite_Iic n).biUnion fun i _ ↦ hb i, ?_,
      sUnion_subset fun _ hs ↦ (ha n hs).2⟩
    exact mem_of_superset ((ho.isOpenEmbedding_subtypeVal.isOpenMap V hv).mem_nhds
      (mem_image_of_mem Subtype.val hvx)) (image_subset_iff.mpr hne)
  choose y hy hy' using hbad
  obtain ⟨z, φ, hφ, ht⟩ := SequenceLimits.subsequence_of_hereditarilyLindelof hw hy
  obtain ⟨F, hf, hfin, hcov, hs⟩ := hn _
    (ht.isCompact_insert_range.image continuous_subtypeVal) U ho (by
      rintro _ ⟨u, _, rfl⟩
      exact u.property)
  have hidx (s) (h : s ∈ F) : ∃ i, s ∈ B i := by
    apply mem_iUnion.mp
    rw [he]
    exact ⟨hf h, (subset_sUnion_of_mem h).trans hs⟩
  choose! i hi using hidx
  obtain ⟨m, hm⟩ := (hfin.image i).bddAbove
  obtain ⟨s, hsf, hys⟩ := mem_sUnion.mp (hcov
    (mem_image_of_mem Subtype.val (mem_insert_of_mem _ (mem_range_self m))))
  exact hy' (φ m) (mem_sUnion.mpr ⟨s, mem_iUnion₂.mpr
    ⟨i s, (hm (mem_image_of_mem _ hsf)).trans (hφ.id_le m), hi s hsf⟩, hys⟩)

/-- In a core-compact space a countable k-network yields a countable basis. -/
theorem secondCountable_of_coreCompact_countableKNetwork [CountableKNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  have hb : IsTopologicalBasis
      ((fun F ↦ interior (⋃₀ F)) '' {F : Set (Set X) | F.Finite ∧ F ⊆ N}) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · rintro _ ⟨_, _, rfl⟩
      exact isOpen_interior
    obtain ⟨F, hf, hfin, hmem, hs⟩ := finite_union_nhds hc hn hx ho
    exact ⟨_, ⟨F, ⟨hfin, hf⟩, rfl⟩, mem_interior_iff_mem_nhds.mpr hmem,
      interior_subset.trans hs⟩
  exact hb.secondCountableTopology ((countable_ofPred_finite_subset hc).image _)

/-- A core-compact space with a σ-locally finite k-network is first countable. -/
theorem firstCountable_of_coreCompact_sigmaLocallyFiniteKNetwork
    [SigmaLocallyFiniteKNetwork X] : FirstCountableTopology X := by
  have : SigmaLocallyFiniteNetwork X := SigmaLocallyFiniteKNetwork.network
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
  have : CoreCompactSpace U := coreCompactSpace_of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
  have : CountableNetwork U := hw.countableNetwork
  have : HereditarilyLindelofSpace U := CountableNetwork.hereditarilyLindelof
  have : SigmaLocallyFiniteKNetwork U :=
    SigmaLocallyFiniteKNetwork.of_isInducing (IsInducing.subtypeVal (t := U))
  have : CountableKNetwork U := SigmaLocallyFiniteKNetwork.countable_of_lindelof
  have : SecondCountableTopology U := secondCountable_of_coreCompact_countableKNetwork
  change (𝓝 (⟨x, hx⟩ : U).val).IsCountablyGenerated
  rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq]
  infer_instance

end TopologyByExample
