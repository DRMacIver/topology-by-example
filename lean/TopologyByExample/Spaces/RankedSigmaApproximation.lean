/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaProfiles

/-!
# Approximation by retained tuples at a fixed cutoff

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type}

/-- If a tuple remains entirely outside the chosen set, the chosen set contains
an admissible tuple with internal approximants from the given family. -/
theorem at_cutoff (T : Set (ℕ → Label A)) (ht : ∀ t ∈ T, ∀ i, Eligible (t i)) (θ : Height) :
    ∃ C : Set (Label A), #C ≤ 𝔠 ∧
      ∀ t ∈ T, (∀ i, t i ∉ C) → ∃ b : ℕ → Label A, range b ⊆ C ∧
        (∀ i, Eligible (b i)) ∧ Approximable T θ C b := by
  choose! f hf hw using profiled_witnesses T θ
  let g (K : Set (Label A)) := f K ∪ ⋃ a ∈ K, supp a
  obtain ⟨M, hM, hcl⟩ := closed_hull g fun K hk ↦
    union_le (hf K hk) (indexed_le (countable_le hk) fun _ _ ↦ supp_small _)
  by_cases hex : ∃ t ∈ T, ∀ i, t i ∉ M
  · obtain ⟨t, h, hmiss⟩ := hex
    choose b hr hb hv using fun i ↦ trim (ht t h i) M
    have he : clipped θ b = clipped θ t := by
      funext i
      exact Subtype.ext (congrArg (min · θ) (hr i))
    refine ⟨M ∪ range b, union_le hM (countable_le (countable_range _)),
      fun _ _ _ ↦ ⟨b, subset_union_right, hv, fun K hk ↦ ?_⟩⟩
    obtain ⟨u, hu, huf, huK, hp, ha⟩ := hw (K ∩ M) (hk.mono inter_subset_left)
      t h (fun i h' ↦ hmiss i h'.2)
    have sub : range u ⊆ M :=
      huf.trans (subset_union_left.trans (hcl _ ⟨hk.mono inter_subset_left, inter_subset_right⟩))
    refine ⟨u, hu, sub.trans subset_union_left, fun i hi ↦ huK i ⟨hi, sub (mem_range_self _)⟩,
      hp.trans he.symm, fun i k hK ↦ ?_⟩
    have hs : supp (u i) ⊆ M := fun j hj ↦
      hcl {u i} ⟨countable_singleton _, singleton_subset_iff.mpr (sub (mem_range_self _))⟩
        (Or.inr (mem_biUnion (mem_singleton _) hj))
    rw [hb i]
    by_cases hm : k ∈ M
    · rw [ha i k ⟨hK, hm⟩, mem_inter_iff, and_iff_left hm]
    exact ⟨fun h' ↦ (hm (hs h')).elim, fun h' ↦ (hm h'.2).elim⟩
  exact ⟨M, hM, fun t h hm ↦ (hex ⟨t, h, hm⟩).elim⟩

end TopologyByExample.RankedSigma
