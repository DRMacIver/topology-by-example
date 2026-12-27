/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionProtection
import TopologyByExample.Theorems.TargetSpaceClosures
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable deletions preserve ω-Lindelöfness

Close a countable set of points under all exceptions produced by
protecting its finite subsets. To cover a finite set, protect its
intersection with that countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

/-- Countable closure under adjoining exceptional sets attached to
finite protected sets. -/
private theorem closure_exists {Y : Type} (C : Set Y → Set Y)
    (hc : ∀ A : Set Y, A.Finite → (C A).Countable) :
    ∃ D : Set Y, D.Countable ∧ ∀ A : Set Y, A.Finite → A ⊆ D → C A ⊆ D := by
  let step (S : Set Y) := S ∪ ⋃ A ∈ {A : Set Y | A.Finite ∧ A ⊆ S}, C A
  let E (m : ℕ) : Set Y := step^[m] ∅
  have hs (m : ℕ) : E (m + 1) = step (E m) := iterate_succ_apply' _ _ _
  have he (m : ℕ) : (E m).Countable := by
    induction m with
    | zero => exact countable_empty
    | succ m ih =>
      rw [hs]
      exact ih.union ((countable_ofPred_finite_subset ih).biUnion fun A ha ↦ hc A ha.1)
  have hm : Monotone E := monotone_nat_of_le_succ fun m ↦ hs m ▸ subset_union_left
  refine ⟨⋃ m, E m, countable_iUnion he, fun A ha hd ↦ ?_⟩
  obtain ⟨m, ht⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (show (↑ha.toFinset : Set Y) ⊆ ⋃ m, E m by simpa using hd)
  have h : A ⊆ E m := by simpa using ht
  intro y hy
  refine mem_iUnion.mpr ⟨m + 1, ?_⟩
  rw [hs]
  exact Or.inr (mem_iUnion₂.mpr ⟨A, ⟨ha, h⟩, hy⟩)

variable {X : Type} [TopologicalSpace X]

/-- The ω-Lindelöf property passes to countable deletions. -/
theorem omega_lindelof [CountableSubcover .omega X] :
    CountableSubcover .omega (CountableDeletion X) := by
  classical
  constructor
  intro U hu
  choose! W C hw hc he hs using fun A h ↦ protect_countable hu (A := A) h
  obtain ⟨D, hd, ht⟩ := closure_exists C he
  let I := {A : Set (CountableDeletion X) | A.Finite ∧ A ⊆ D}
  refine ⟨⋃ A ∈ I, W A, iUnion₂_subset fun _ ha ↦ hw _ ha.1,
    (countable_ofPred_finite_subset hd).biUnion fun _ ha ↦ hc _ ha.1, ?_⟩
  intro B hb
  have ha : (B ∩ D).Finite := (show B.Finite from hb).inter_of_left D
  obtain ⟨u, hm, h⟩ := hs _ ha B hb
  refine ⟨u, mem_iUnion₂.mpr ⟨B ∩ D, ⟨ha, inter_subset_right⟩, hm⟩, ?_⟩
  intro x hx
  by_cases hx' : x ∈ D
  · exact h (Or.inl ⟨hx, hx'⟩)
  exact h (Or.inr ⟨hx, fun he ↦ hx' (ht _ ha inter_subset_right he)⟩)

theorem omega_lindelof_second_countable [SecondCountableTopology X] :
    CountableSubcover .omega (CountableDeletion X) := by
  have : CountableSubcover .omega X := TargetSpaceClosures.omegaLindelof_of_secondCountable
  exact omega_lindelof

end TopologyByExample.CountableDeletion
