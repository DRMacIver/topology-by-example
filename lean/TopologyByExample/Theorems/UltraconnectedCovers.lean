/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ArtinianOrdinal
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Countable covers of completely normal ultraconnected spaces

Each point closure is a chain cofinal for specialisation. A countable
cover by proper open sets produces a countable cofinal subset of this
chain and hence countable subcovers of arbitrary covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UltraconnectedSpace

variable {X : Type*} [TopologicalSpace X]

/-- A completely normal ultraconnected space is Lindelöf or countably compact. -/
theorem countablyCompact_of_not_lindelof [UltraconnectedSpace X] [CompletelyNormalSpace X]
    (h : ¬LindelofSpace X) : CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
  intro U ho hc
  by_cases hfull : ∃ n, univ ⊆ U n
  · obtain ⟨n, hn⟩ := hfull
    exact ⟨{n}, fun x hx ↦ mem_iUnion₂.mpr ⟨n, by simp, hn hx⟩⟩
  exfalso
  apply h
  choose x _ hx using fun n ↦ not_subset.mp (not_exists.mp hfull n)
  choose y hy hy' using fun n ↦ exists_specializes (x 0) (x n)
  refine isLindelof_univ_iff.mp (isLindelof_of_countable_subcover ?_)
  intro ι V hv hV
  choose i hi using fun n ↦ mem_iUnion.mp (hV (mem_univ (y n)))
  refine ⟨range i, countable_range i, fun t _ ↦ ?_⟩
  obtain ⟨z, hz, ht⟩ := exists_specializes (x 0) t
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc (mem_univ z))
  have hzy := (SatQ.specializes_total hz (hy n)).resolve_right fun he ↦
    hx n (((hy' n).trans he).mem_open (ho n) hn)
  exact mem_iUnion₂.mpr ⟨i n, mem_range_self n, (ht.trans hzy).mem_open (hv _) (hi n)⟩

end TopologyByExample.UltraconnectedSpace
