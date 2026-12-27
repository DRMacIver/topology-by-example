/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeftExtraPlays
import all TopologyByExample.Theorems.CoverGames

/-!
# Playing countably many finite selection games in parallel

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

namespace CoverGames

variable {X : Type*} [TopologicalSpace X] {m : Memory}

private theorem sees_shift {i j n : ℕ} (h : i ≤ n) (hj : m.sees (n - i) j) :
    m.sees n (i + j) := by
  cases m <;> simp only [Memory.sees] at * <;> omega

/-- Finite responses allow countably many games to run concurrently.
Every strategy receives precisely its legal portion of the play. -/
theorem Wins.countable_images {Y : ℕ → Type*} [∀ i, TopologicalSpace (Y i)]
    (f : ∀ i, Y i → X) (hf : ∀ i, Continuous (f i))
    (hs : ∀ x, ∃ i y, f i y = x) (h : ∀ i, Wins .point .fin m (Y i)) :
    Wins .point .fin m X := by
  choose G hg hw using fun i ↦ (h i).cover_range (hf i)
  let play (U : ℕ → Set (Set X)) (i j : ℕ) := U (i + j)
  refine ⟨fun U n ↦ ⋃ i ∈ Iic n, G i (play U i) (n - i), ?_, ?_⟩
  · intro U V n hn
    refine iUnion₂_congr fun i hi ↦ hg i _ _ _ fun j hj ↦ ?_
    exact hn (i + j) (sees_shift hi hj)
  intro U hu
  have H (i : ℕ) := hw i (play U i) fun j ↦ hu (i + j)
  refine ⟨fun n ↦ ⟨iUnion₂_subset fun i hi ↦ ?_, ?_⟩, ?_⟩
  · simpa only [play, Nat.add_sub_of_le (mem_Iic.mp hi)] using ((H i).1 (n - i)).1
  · exact (finite_Iic n).biUnion fun i _ ↦ ((H i).1 _).2
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, y, rfl⟩ := hs x
  obtain ⟨j, u, hu', hy⟩ := (H i).2 y
  refine ⟨u, mem_iUnion.mpr ⟨i + j, mem_iUnion₂.mpr ⟨i, Nat.le_add_right i j, ?_⟩⟩,
    singleton_subset_iff.mpr hy⟩
  simpa using hu'

end CoverGames

end TopologyByExample
