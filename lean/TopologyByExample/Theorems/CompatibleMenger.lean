/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompatibleClosed
public import TopologyByExample.Theorems.UnstablePointMenger

/-!
# Compatible indices on Menger spaces

At state `i`, choose a set from the increasing cover for `i`.
Make the next state at least the chosen index, and strictly larger
than `i`. Every later state is then compatible with `i` throughout
the chosen set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.HasCompatibleIndices

open CoverGames

/-- Normal paracompact Menger spaces admit compatible indices. -/
theorem of_menger {X : Type*} [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X]
    (h : Wins .point .fin .sequence X) : HasCompatibleIndices X := by
  refine iff_open.mpr ?_
  intro E ho hc hm
  obtain ⟨s, k, -, ht, he⟩ :=
    adaptive_selection_often h E ho hc hm 0 (fun i j ↦ max (i + 1) j)
  have hs : StrictMono s := by
    refine strictMono_nat_of_lt_succ fun n ↦ ?_
    rw [ht]
    exact Nat.lt_of_succ_le (le_max_left _ _)
  let V (i : ℕ) := ⋃ n, ⋃ (_ : s n = i), E i (k n)
  refine ⟨V, fun i ↦ isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho _ _, ?_, ?_⟩
  · intro x m
    obtain ⟨n, hn, hx⟩ := he x m
    exact ⟨s n, hn.trans (hs.id_le n), mem_iUnion₂.mpr ⟨n, rfl, hx⟩⟩
  · rintro i j hij x ⟨hi, hj⟩
    obtain ⟨n, rfl, hx⟩ := mem_iUnion₂.mp hi
    obtain ⟨m, rfl, -⟩ := mem_iUnion₂.mp hj
    have hl : k n ≤ s (n + 1) := by rw [ht]; exact le_max_right _ _
    exact hm _ (hl.trans (hs.monotone (hs.lt_iff_lt.mp hij))) hx

end TopologyByExample.HasCompatibleIndices
