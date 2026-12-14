/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GameBranches
import Mathlib.Data.Set.Countable

/-!
# Keeping a selected play dense

When a set hits every cell after arbitrary finite deletions from R, the
same remains true after enlarging R provided we keep countably many paths out.
For each cell and each height, we only need to protect a finite cover of the
remaining words if one exists.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.BranchGame

/-- A countable set of paths suffices to protect all the hits of a single play. -/
theorem protect {U : ℕ → Set Word} {R : Set Path} {A : Set Word} (ha : Hit U R A) :
    ∃ T : Set Path, T.Countable ∧ Disjoint R T ∧ ∀ B, Disjoint B T → Hit U B A := by
  classical
  let S (i n : ℕ) := {x : Word | x ∈ A ∧ x ∈ U i ∧ n ≤ x.1}
  have aux (i n : ℕ) : ∃ K : Finset Path,
      ¬ Large (S i n) → ∀ x ∈ S i n, ∃ b ∈ K, x ∈ line b := by
    by_cases h : Large (S i n)
    · exact ⟨∅, fun hn ↦ (hn h).elim⟩
    obtain ⟨K, hk⟩ := covered h
    exact ⟨K, fun _ ↦ hk⟩
  choose K hk using aux
  let T := (⋃ i, ⋃ n, (K i n : Set Path)) \ R
  refine ⟨T, (countable_iUnion fun i ↦ countable_iUnion fun n ↦
    (K i n).finite_toSet.countable).mono sdiff_subset, disjoint_left.mpr fun _ h ht ↦ ht.2 h, ?_⟩
  intro B hd i F hf n
  by_cases h : Large (S i n)
  · obtain ⟨x, ⟨hx, hi, hn⟩, hm⟩ := h F
    exact ⟨x, hx, hi, hn, hm⟩
  obtain ⟨m, hm⟩ := cutoff (K i n) F
  obtain ⟨x, hx, hi, hl, hmiss⟩ := ha i (F.filter (· ∈ R))
    (fun _ hb ↦ (Finset.mem_filter.mp hb).2) (max m n)
  have hn := (le_max_right _ _).trans hl
  refine ⟨x, hx, hi, hn, hm x ((le_max_left _ _).trans hl)
    (hk i n h x ⟨hx, hi, hn⟩) ?_⟩
  intro b hb hbf
  have hr : b ∈ R := by
    by_contra hbr
    exact disjoint_left.mp hd (hf hbf) ⟨mem_iUnion₂.mpr ⟨i, n, hb⟩, hbr⟩
  exact hmiss b (Finset.mem_filter.mpr ⟨hbf, hr⟩)

end TopologyByExample.BranchGame
