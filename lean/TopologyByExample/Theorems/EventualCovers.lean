/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarFiniteGame
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Eventual selections for compact covers

A winning strategy gives finite selections catching every compact set at
all sufficiently late rounds. We isolate this intermediate condition and
allow auxiliary covers containing the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.CoverGames

/-- A single chosen member contains the entire compact set at every
sufficiently late round. -/
def EventualCompactSelection (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, Legal .compact (U n)) →
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, ∃ W ∈ V n, K ⊆ W

variable {X : Type*} [TopologicalSpace X]

/-- A strategy provides eventual finite selections. -/
theorem EventualCompactSelection.of_strategy (h : Wins .compact .fin .history X) :
    EventualCompactSelection X :=
  eventual_compact_selection h

/-- Eventual coverage gives ordinary finite selections for compact covers. -/
theorem EventualCompactSelection.kMenger (h : EventualCompactSelection X) :
    Wins .compact .fin .sequence X := by
  classical
  choose! V hv he using h
  refine ⟨V, ?_, fun U hu ↦ ⟨hv U hu, fun K hk ↦ ?_⟩⟩
  · intro U W n heq
    rw [show U = W from funext fun i ↦ heq i trivial]
  obtain ⟨n, W, hw, hs⟩ := (he U hu K hk).exists
  exact ⟨W, mem_iUnion.mpr ⟨n, hw⟩, hs⟩

/-- For covers containing the whole space we may choose that single member. -/
theorem EventualCompactSelection.select (h : EventualCompactSelection X)
    (U : ℕ → Set (Set X)) (ho : ∀ n, ∀ u ∈ U n, IsOpen u)
    (hc : ∀ n, ∀ K : Set X, IsCompact K → ∃ u ∈ U n, K ⊆ u) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, ∃ W ∈ V n, K ⊆ W := by
  classical
  by_cases ht : ∀ n, univ ∈ U n
  · exact ⟨fun _ ↦ {univ}, fun n ↦ ⟨singleton_subset_iff.mpr (ht n), finite_singleton _⟩,
      fun _ _ ↦ Eventually.of_forall fun _ ↦ ⟨univ, rfl, subset_univ _⟩⟩
  obtain ⟨k, hk⟩ := not_forall.mp ht
  let i (n) := if univ ∈ U n then k else n
  have hl (n) : Legal .compact (U (i n)) := by
    obtain ⟨u, hu, -⟩ := hc (i n) _ isCompact_empty
    refine ⟨⟨u, hu⟩, ho _, fun _ ↦ ?_, hc _⟩
    unfold i
    split <;> assumption
  obtain ⟨W, hw, he⟩ := h _ hl
  refine ⟨fun n ↦ if univ ∈ U n then {univ} else W n, fun n ↦ ?_, fun K hK ↦ ?_⟩
  · dsimp only
    split
    · rename_i hn
      exact ⟨singleton_subset_iff.mpr hn, finite_singleton _⟩
    · rename_i hn
      simpa only [i, ite_eq_right hn] using hw n
  filter_upwards [he _ hK] with n hn
  split
  · exact ⟨univ, rfl, subset_univ _⟩
  exact hn

end TopologyByExample.CoverGames
