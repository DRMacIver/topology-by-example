/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.UniqueLimits

/-!
# Compact intersections in spaces with countable compact subsets

When sequential limits are unique, countability of compact subsets suffices both for
coherence and for well-filteredness. The latter uses a decreasing sequence of compact
sets that successively excludes the points of a single compact set outside a given open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactSetsCountable

variable {X : Type*} [TopologicalSpace X]

private theorem sequential (h : CompactSetsCountable X) {K : Set X} (hk : IsCompact K) :
    IsSeqCompact K := by
  have := isCompact_iff_compactSpace.mp hk
  have := (h _ hk).to_subtype
  exact isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable

variable [UniqueSequentialLimitsSpace X]

/-- Binary intersections of compact sets are compact. Saturation is unnecessary. -/
theorem compact_inter (h : CompactSetsCountable X) {K L : Set X} (hk : IsCompact K)
    (hl : IsCompact L) : IsCompact (K ∩ L) := by
  refine ((h _ hk).mono inter_subset_left).isLindelof.isCompact
    (IsSeqCompact.isCountablyCompact ?_)
  intro u hu
  obtain ⟨x, hx, f, hf, ht⟩ := h.sequential hk (x := u) fun n ↦ (hu n).1
  obtain ⟨y, hy, g, hg, hs⟩ := h.sequential hl (x := u ∘ f) fun n ↦ (hu (f n)).2
  have he := UniqueSequentialLimitsSpace.eq_of_tendsto (ht.comp hg.tendsto_atTop) hs
  exact ⟨x, ⟨hx, he.symm ▸ hy⟩, f, hf, ht⟩

/-- Countable compact subsets and uniqueness of sequential limits imply coherence. -/
theorem coherent (h : CompactSetsCountable X) : CoherentSpace X :=
  ⟨fun _ _ hk _ hl _ ↦ h.compact_inter hk hl⟩

/-- Countable compact subsets and uniqueness of sequential limits imply well-filteredness. -/
theorem wellFiltered (h : CompactSetsCountable X) : WellFilteredSpace X := by
  classical
  refine ⟨fun 𝒦 hne hd hk U ho hsub ↦ ?_⟩
  by_contra! hn
  obtain ⟨K, hK⟩ := hne
  have hc : (K \ U).Countable := (h _ (hk _ hK).1).mono sdiff_subset
  obtain ⟨x, hx⟩ := hc.exists_eq_range (not_subset.mp (hn _ hK))
  have hm (n : ℕ) : ∃ L ∈ 𝒦, x n ∉ L := by
    have hxn : x n ∈ K \ U := by rw [hx]; exact mem_range_self _
    by_contra! hmem
    exact hxn.2 (hsub (mem_sInter.mpr hmem))
  choose L hL hxL using hm
  choose d hd' using fun (A : 𝒦) n ↦ hd _ A.property _ (hL n)
  let S : ℕ → 𝒦 := Nat.rec ⟨K, hK⟩ (fun n A ↦ ⟨d A n, (hd' A n).1⟩)
  have hs : Antitone (fun n ↦ (S n).val ∩ Uᶜ) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_inter (hd' (S n) n).2.1 Subset.rfl
  obtain ⟨y, hy⟩ := UniqueLimits.compact_intersection hs
    (fun n ↦ (hk _ (S n).property).1.inter_right ho.isClosed_compl)
    (fun n ↦ not_subset.mp (hn _ (S n).property))
  have hyK : y ∈ K \ U := hy 0
  obtain ⟨n, rfl⟩ := (show y ∈ range x from hx ▸ hyK)
  exact hxL n ((hd' (S n) n).2.2 (hy (n + 1)).1)

end TopologyByExample.CompactSetsCountable
