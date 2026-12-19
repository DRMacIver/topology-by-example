/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Indexed selections from open ω-covers

The labels may repeat open sets, and a label can represent the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CoverGames.Wins

variable {r : Size}

/-- Select from a sequence of indexed open families catching every finite subset.
Labels are retained even when different labels describe the same open set. -/
theorem select_omega_indexed (h : Wins .omega r .sequence X)
    {ι : ℕ → Type*} (U : ∀ n, ι n → Set X) (ho : ∀ n i, IsOpen (U n i))
    (hc : ∀ n (s : Set X), s.Finite → ∃ i, s ⊆ U n i) :
    ∃ I : ∀ n, Set (ι n), (∀ n, r.allows (I n)) ∧
      ∀ s : Set X, s.Finite → ∃ n, ∃ i ∈ I n, s ⊆ U n i := by
  classical
  by_cases he : ∃ n i, U n i = univ
  · obtain ⟨n, i, hi⟩ := he
    choose j _ using fun m ↦ hc m ∅ finite_empty
    let f := Function.update j n i
    refine ⟨fun m ↦ {f m}, fun _ ↦ Size.allows_singleton _ _, fun s _ ↦
      ⟨n, f n, rfl, ?_⟩⟩
    simp [f, hi]
  have hl (n : ℕ) : Legal .omega (range (U n)) := by
    obtain ⟨i, _⟩ := hc n ∅ finite_empty
    refine ⟨⟨_, mem_range_self i⟩, ?_, ?_, fun s hs ↦ ?_⟩
    · rintro _ ⟨j, rfl⟩
      exact ho n j
    · rintro _ ⟨j, hj⟩
      exact he ⟨n, j, hj⟩
    obtain ⟨j, hj⟩ := hc n s hs
    exact ⟨_, mem_range_self j, hj⟩
  obtain ⟨F, _, hF⟩ := h.out
  obtain ⟨hb, hcov⟩ := hF _ hl
  let B := F (fun n ↦ range (U n))
  choose j hj using fun n (v : B n) ↦ (hb n).1 v.property
  refine ⟨fun n ↦ range (j n), fun n ↦ Size.allows_range (hb n).2 _, fun s hs ↦ ?_⟩
  obtain ⟨u, hu, hsu⟩ := hcov s hs
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  refine ⟨n, _, mem_range_self (f := j n) ⟨u, hn⟩, ?_⟩
  rw [hj]
  exact hsu

/-- A choice for each sequence of legal moves suffices for unrestricted memory. -/
theorem of_selections {k : Kind}
    (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal k (U n)) →
      ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧ Covers k (⋃ n, V n)) :
    Wins k r .sequence X := by
  classical
  choose V hv using h
  let F (U : ℕ → Set (Set X)) := if hu : ∀ n, Legal k (U n) then V U hu else fun _ ↦ ∅
  refine ⟨F, ?_, fun U hu ↦ ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  simpa only [F, dite_eq_left hu] using hv U hu

end CoverGames.Wins

end TopologyByExample
