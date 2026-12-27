/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionRegular
public import TopologyByExample.Spaces.LeftDeletionSequences

/-!
# Nonregularity for thin deletions

When no deletion contains an ordinary interval, the closure of
every basic neighbourhood in the refined space still contains its
whole ordinary open support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule}

/-- A closed neighbourhood in a line with thin deletions contains
an ordinary neighbourhood of every point of its refined interior. -/
theorem closed_neighbourhood (hi : Thin I) {x : Line I} {C : Set (Line I)}
    (hc : IsClosed C) (hx : C ∈ 𝓝 x) :
    ∃ U ∈ 𝓝 x.val, val ⁻¹' U ⊆ C := by
  obtain ⟨a, b, ha, F, hf, hs⟩ := around hx
  refine ⟨Ioo a b, isOpen_Ioo.mem_nhds ha, ?_⟩
  intro y hy
  by_contra hn
  obtain ⟨d, hd, ht⟩ := right
    (hc.isOpen_compl.mem_nhds (show y ∈ Cᶜ from hn))
  apply hi hf.small (isOpen_Ioo (a := y.val) (b := min b d)) _
    (nonempty_Ioo.mpr (lt_min hy.2 hd))
  intro t h
  by_contra hm
  exact ht (show (⟨t⟩ : Line I) ∈ val ⁻¹' Ico y.val d from
    ⟨h.1.le, (lt_min_iff.mp h.2).2⟩) (hs ⟨⟨hy.1.trans h.1, (lt_min_iff.mp h.2).1⟩, hm⟩)

/-- A countable left sequence separates the ordinary and refined
neighbourhoods too sharply for regularity. -/
theorem not_regular (hi : Thin I) : ¬RegularSpace (Line I) := by
  intro hr
  let x : Line I := ⟨0⟩
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto x.val
  have hf := sequence_hole I hu ht
  have hw := (basic isOpen_univ hf).mem_nhds
    (show x ∈ val ⁻¹' (univ \ range u) from ⟨mem_univ _, hf.avoids⟩)
  obtain ⟨C, hc, hc', hs⟩ := exists_mem_nhds_isClosed_subset hw
  obtain ⟨U, hU, he⟩ := closed_neighbourhood hi hc' hc
  obtain ⟨n, hn⟩ := (ht.eventually_mem hU).exists
  exact (hs (he (show (⟨u n⟩ : Line I) ∈ val ⁻¹' U from hn))).2 (mem_range_self n)

end Line

end TopologyByExample.LeftDeletion
