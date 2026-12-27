/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionOpposite
public import TopologyByExample.Spaces.LeftDeletionCategory
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A k-cover with no countable k-subcover

Every compactum admits a neighbourhood containing only finitely many
of the symmetric tests. There are uncountably many parameters to
cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open CoverGames

theorem uncountable_segment : ¬segment.Countable := by
  intro h
  have hn : (-1 : ℝ) < 1 := by norm_num
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.mpr hn)
    (meagre_of_countable (h.mono Ioo_subset_Icc_self))

theorem Line.not_k_lindelof (I : Rule) : ¬CountableSubcover .compact (Line I) := by
  intro h
  obtain ⟨M⟩ := mesh_exists
  let C : Set (Set (Line I)) := {U | IsOpen U ∧ (M.passed U).Finite}
  have hc : Covers .compact C := by
    intro K hk
    obtain ⟨U, ho, hf, hs⟩ := M.finite_test (I := I) hk
    exact ⟨U, ⟨ho, hf⟩, hs⟩
  have hl : Legal .compact C := by
    obtain ⟨U, hu, -⟩ := hc ∅ isCompact_empty
    refine ⟨⟨U, hu⟩, fun _ he ↦ he.1, fun _ hn ↦ ?_, hc⟩
    have hf : (M.passed (univ : Set (Line I))).Finite := hn.2
    apply uncountable_segment
    apply hf.countable.mono
    intro t ht
    exact ⟨ht, subset_univ _⟩
  obtain ⟨V, hv, hc', he⟩ := h.out C hl
  have hm : (⋃ U ∈ V, M.passed U).Countable :=
    hc'.biUnion fun U hu ↦ (hv hu).2.countable
  apply uncountable_segment
  apply hm.mono
  intro t ht
  obtain ⟨U, hu, hs⟩ := he _ (M.compact_pair I t)
  exact mem_iUnion₂.mpr ⟨U, hu, ht, hs⟩

end TopologyByExample.LeftDeletion
