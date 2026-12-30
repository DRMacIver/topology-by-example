/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Set.Countable

/-!
# Exceptions on coordinate slices and diagonals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

variable {X : Type} {n : ℕ}

/-- A predicate on tuples holds off countably many coordinate slices
and the pairwise diagonals. -/
def Away (P : (Fin n → X) → Prop) : Prop :=
  ∃ C : Set X, C.Countable ∧ ∀ t, Injective t → (∀ i, t i ∉ C) → P t

/-- There are no exceptional tuples of length zero. -/
theorem Away.zero {P : (Fin 0 → X) → Prop} (h : Away P) (t : Fin 0 → X) : P t := by
  obtain ⟨_, _, hh⟩ := h
  exact hh t (injective_of_subsingleton _) fun i ↦ i.elim0

/-- When inserting a coordinate one may repeat an existing entry or
take a fixed value from a prescribed countable set. -/
abbrev Slice (n : ℕ) (C : Set X) := Fin (n + 1) × (Fin n ⊕ C)

/-- The parametrization of a slice or diagonal by the smaller power. -/
def sliceMap {C : Set X} (b : Slice n C) (t : Fin n → X) : Fin (n + 1) → X :=
  b.1.insertNth (Sum.elim t Subtype.val b.2) t

/-- The slice maps are continuous in the product topology. -/
theorem continuous_sliceMap [TopologicalSpace X] {C : Set X} (b : Slice n C) :
    Continuous (sliceMap b) := by
  refine continuous_pi (Fin.forall_iff_succAbove b.1 |>.mpr ⟨?_, fun j ↦ ?_⟩)
  · simp only [sliceMap, Fin.insertNth_apply_same]
    rcases b with ⟨_, i | c⟩
    · exact continuous_apply i
    · exact continuous_const
  · simp only [sliceMap, Fin.insertNth_apply_succAbove]
    exact continuous_apply j

/-- An exceptional tuple can always be parametrized in one fewer variable. -/
theorem Away.slices {P : (Fin (n + 1) → X) → Prop} (h : Away P) :
    ∃ C : Set X, C.Countable ∧
      ∀ t, P t ∨ ∃ b : Slice n C, ∃ z : Fin n → X, sliceMap b z = t := by
  obtain ⟨C, hc, hh⟩ := h
  refine ⟨C, hc, fun t ↦ ?_⟩
  by_cases hi : Injective t
  · by_cases ha : ∀ i, t i ∉ C
    · exact .inl (hh t hi ha)
    obtain ⟨i, hm⟩ := not_forall.mp ha
    exact .inr ⟨⟨i, .inr ⟨t i, not_not.mp hm⟩⟩, i.removeNth t,
      i.insertNth_self_removeNth t⟩
  obtain ⟨i, j, he, hn⟩ := not_injective_iff.mp hi
  obtain ⟨k, rfl⟩ := Fin.exists_succAbove_eq (Ne.symm hn)
  refine .inr ⟨⟨i, .inl k⟩, i.removeNth t, ?_⟩
  change i.insertNth (t (i.succAbove k)) (i.removeNth t) = t
  rw [← he, Fin.insertNth_self_removeNth]

end TopologyByExample.BooleanTrace
