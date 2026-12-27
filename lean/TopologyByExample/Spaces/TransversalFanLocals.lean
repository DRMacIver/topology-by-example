/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCrowded
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Local size and compactness obstructions

A full transversal fan on a nontrivial alphabet has no countable
neighbourhood at a tip, and contains an uncountable clopen discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Cardinal Space Topology

variable {K : Type} {M : Data K} [Nontrivial K] (h : M.Full)
include h

theorem Full.uncountable {x : ℕ → K} {U : Set M.Space} (hu : U ∈ 𝓝 (tip x)) :
    ¬ U.Countable := by
  obtain ⟨n, _, hs⟩ := (M.cell_basis _).mem_iff.mp hu
  intro hc
  exact aleph0_lt_continuum.not_ge ((h.rank_lower x n).trans
    (le_aleph0_iff_set_countable.mpr (hc.mono (inter_subset_right.trans hs))))

theorem Full.not_locallyCountable : ¬ LocallyCountableSpace M.Space := by
  intro hl
  obtain ⟨a⟩ := (inferInstance : Nonempty K)
  obtain ⟨_, hu, hc⟩ := hl.out (tip fun _ ↦ a)
  exact h.uncountable hu hc

theorem Full.not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace M.Space := by
  intro hl
  obtain ⟨a⟩ := (inferInstance : Nonempty K)
  obtain ⟨C, hc, hu⟩ := exists_compact_mem_nhds (tip (M := M) fun _ ↦ a)
  exact h.uncountable hu (M.compact_countable C hc)

theorem Full.uncountable_rank (n : ℕ) : ¬ (M.rank n).Countable := by
  obtain ⟨a⟩ := (inferInstance : Nonempty K)
  intro hc
  exact aleph0_lt_continuum.not_ge ((h.rank_lower (fun _ ↦ a) n).trans
    (le_aleph0_iff_set_countable.mpr (hc.mono inter_subset_left)))

theorem Full.not_ccc :
    ¬ (∀ S : Set (Set M.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hc
  apply h.uncountable_rank 0
  refine MapsTo.countable_of_injOn (mapsTo_image _ _) singleton_injective.injOn (hc _ ?_ ?_)
  · rintro _ ⟨_, ⟨u, _, rfl⟩, rfl⟩
    exact ⟨M.isOpen_node u, singleton_nonempty _⟩
  rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
  exact disjoint_singleton.mpr fun he ↦ hne (congrArg _ he)

theorem Full.not_pseudocompact : ¬ PseudocompactSpace M.Space := by
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton
    (fun hf ↦ h.uncountable_rank 0 hf.countable) (M.rank_clopen 0).1 ?_
  rintro _ ⟨u, _, rfl⟩
  exact M.isOpen_node u

end TopologyByExample.TransversalFans.Data
