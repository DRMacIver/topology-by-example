/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Compact sets of countable character in anticompact spaces

If all neighbourhoods of a compact set of countable character
are infinite, add successively larger finite sets along an outer
base. Their union with the original set is still compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A compact set of countable outer character in an anticompact
space has a finite open neighbourhood. -/
theorem finite_neighbourhood [AnticompactSpace X] {K : Set X} (hk : IsCompact K)
    (hc : (𝓝ˢ K).IsCountablyGenerated) : ∃ U, IsOpen U ∧ K ⊆ U ∧ U.Finite := by
  classical
  obtain ⟨B,ho,hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  by_contra hn
  have hi (n : ℕ) : (B n).Infinite := fun hf ↦ hn ⟨B n,(ho n).1,(ho n).2,hf⟩
  choose A hs ha he using fun n ↦ (hi n).exists_subset_ncard_eq n
  let L := K ∪ ⋃ n, A n
  have hl : IsCompact L := by
    refine isCompact_iff_finite_subcover.mpr fun V hv h ↦ ?_
    obtain ⟨F,hf⟩ := hk.elim_finite_subcover V hv (subset_union_left.trans h)
    have hv' := isOpen_biUnion (s := (F : Set _)) fun i _ ↦ hv i
    obtain ⟨n,-,he⟩ := hh.toHasBasis.mem_iff.mp (hv'.mem_nhdsSet.mpr hf)
    let M := ⋃ m ∈ Finset.range n, A m
    have hm : M.Finite := (Finset.range n).finite_toSet.biUnion fun m _ ↦ ha m
    have hml : M ⊆ L := by
      intro x hx
      obtain ⟨m,-,hx⟩ := mem_iUnion₂.mp hx
      exact Or.inr (mem_iUnion.mpr ⟨m,hx⟩)
    obtain ⟨G,hg⟩ := hm.isCompact.elim_finite_subcover V hv (hml.trans h)
    have hF : (⋃ i ∈ F, V i) ⊆ ⋃ i ∈ F ∪ G, V i :=
      fun _ h ↦ by
        obtain ⟨i,hi,he⟩ := mem_iUnion₂.mp h
        exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_left _ hi,he⟩
    have hG : (⋃ i ∈ G, V i) ⊆ ⋃ i ∈ F ∪ G, V i :=
      fun _ h ↦ by
        obtain ⟨i,hi,he⟩ := mem_iUnion₂.mp h
        exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_right _ hi,he⟩
    refine ⟨F ∪ G,fun x hx ↦ ?_⟩
    rcases hx with hx | hx
    · exact hF (hf hx)
    obtain ⟨m,hx⟩ := mem_iUnion.mp hx
    rcases lt_or_ge m n with h | h
    · exact hG (hg (mem_iUnion₂.mpr ⟨m,Finset.mem_range.mpr h,hx⟩))
    exact hF (he (hh.antitone h (hs m hx)))
  have hf := AnticompactSpace.finite_of_isCompact _ hl
  have hm (n : ℕ) : n ≤ L.ncard := (he n).symm.trans_le
    (ncard_le_ncard ((subset_iUnion A n).trans subset_union_right) hf)
  exact Nat.not_succ_le_self _ (hm _)

/-- There is no separation hypothesis in the resulting obstruction. -/
theorem compact_neighbourhood [AnticompactSpace X]
    (h : HasCompactSetOfCountableCharacter X) : ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨K,hn,hk,hc⟩ := h
  obtain ⟨U,ho,hs,hf⟩ := finite_neighbourhood hk hc
  exact fun hw ↦ (hn.mono hs).ne_empty (ho.interior_eq.symm.trans (hw.out U hf.isCompact))

end TopologyByExample.SpreadClosure
