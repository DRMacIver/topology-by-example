/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Basic
public import TopologyByExample.Theorems.SparseTwin036
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# A simultaneous splitting family of size at most the dominating number

The interval partitions used for the splitting number split all the
rows at once when applied to the diagonal bound on their enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

open CardinalCharacteristics

/-- Simultaneous splitters can be indexed so that every strict initial
segment has cardinality below the dominating number. -/
theorem simultaneous : ∃ S : DominatingIndex → Set ℕ, SplitsAll S := by
  classical
  obtain ⟨f, hf⟩ := exists_indexed_dominating
  refine ⟨fun i ↦ sigmaSet (blk (f i)), fun s hs ↦ ?_⟩
  let g (k : ℕ) := (Finset.range (k + 1)).sup fun n ↦ Nat.nth (· ∈ s n) k
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := isDominating_iff_eventuallyLT.mp hf g
  obtain ⟨N, hN⟩ := eventually_atTop.1 hi
  refine ⟨i, fun n ↦ ?_⟩
  have hd (k : ℕ) (hk : max N n ≤ k) : Nat.nth (· ∈ s n) k < blk (f i) k := by
    have h : n ∈ Finset.range (k + 1) :=
      Finset.mem_range.mpr (Nat.lt_succ_of_le ((max_le_iff.mp hk).2))
    have hle : Nat.nth (· ∈ s n) k ≤ g k :=
      Finset.le_sup (f := fun j ↦ Nat.nth (· ∈ s j) k) h
    exact hle.trans_lt ((hN _ (max_le_iff.mp hk).1).trans (blk_gt _ _))
  have he := splits_sigmaSet (blk_strictMono _) (blk_pos _) (Nat.nth_strictMono (hs n))
    (Nat.nth_mem_of_infinite (hs n)) hd
  intro b
  cases b
  · exact he.2
  · exact he.1

end TopologyByExample.Alpha.Transversal.Coded
