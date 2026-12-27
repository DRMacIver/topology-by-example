/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
import Mathlib.Tactic.TypeStar

/-!
# Initial segments in countably many rows

Each row is a copy of the natural numbers with the initial segment
topology. A nonempty open set contains all but finitely many rows.
It can be described by finitely many exclusions, each specifying
a row and the first missing point in it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.InitialSegmentRows

/-- A point has a row and a column, both natural numbers. -/
structure Space where
  /-- Row number. -/
  row : ℕ
  /-- Position within the row. -/
  col : ℕ

instance : Countable Space := by
  refine Injective.countable (f := fun x : Space ↦ (x.row, x.col)) ?_
  rintro ⟨_, _⟩ ⟨_, _⟩ h
  simpa using h

instance : Nontrivial Space :=
  ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ i j k : ℕ, k ≤ j → (⟨i, j⟩ : Space) ∈ U → (⟨i, k⟩ : Space) ∈ U) ∧
    (U.Nonempty → ∃ n : ℕ, ∀ i ≥ n, ∀ j : ℕ, (⟨i, j⟩ : Space) ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i j k h hz ↦ ⟨hu.1 i j k h hz.1, hv.1 i j k h hz.2⟩, fun hn ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 (hn.mono inter_subset_left)
    obtain ⟨n, hn⟩ := hv.2 (hn.mono inter_subset_right)
    exact ⟨max m n, fun i h j ↦ ⟨hm i (le_of_max_le_left h) j, hn i (le_of_max_le_right h) j⟩⟩
  isOpen_sUnion S ho := by
    constructor
    · intro i j k h hz
      obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hz
      exact mem_sUnion_of_mem ((ho U hu).1 i j k h hm) hu
    · rintro ⟨x, hx⟩
      obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
      obtain ⟨n, hn⟩ := (ho U hu).2 ⟨x, hm⟩
      exact ⟨n, fun i hi j ↦ mem_sUnion_of_mem (hn i hi j) hu⟩

/-- Cutting the ith row at m and keeping all other rows. -/
def cut (i m : ℕ) : Set Space := {x | x.row = i → x.col < m}

/-- Each cut is open. -/
theorem open_cut (i m : ℕ) : IsOpen (cut i m) := by
  refine ⟨fun _ _ _ h h' e ↦ lt_of_le_of_lt h (h' e), fun _ ↦ ?_⟩
  exact ⟨i+1, fun j hj _ he ↦ (Nat.ne_of_gt hj he).elim⟩

/-- Every nonempty open set is a finite intersection of cuts. -/
theorem finite_cuts {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ F : Finset Space, (⋂ x ∈ F, cut x.row x.col) = U := by
  classical
  obtain ⟨n, ht⟩ := hu.2 hn
  let E := {i : ℕ | ∃ j : ℕ, (⟨i, j⟩ : Space) ∉ U}
  have he : E.Finite := (finite_Iio n).subset fun i hi ↦ by
    obtain ⟨k, hk⟩ := hi
    exact lt_of_not_ge fun h ↦ hk (ht i h k)
  let b (i : E) : Space := ⟨i, Nat.find i.property⟩
  have : Finite E := he.to_subtype
  refine ⟨(finite_range b).toFinset, ?_⟩
  ext x
  rw [mem_iInter₂]
  constructor
  · intro h
    by_contra hx
    let i : E := ⟨x.row, x.col, hx⟩
    have hr : b i ∈ (finite_range b).toFinset := by simp
    exact (Nat.not_lt_of_ge (Nat.find_min' i.property hx)) (h (b i) hr rfl)
  · intro hx z hz
    obtain ⟨i, rfl⟩ := (finite_range b).mem_toFinset.mp hz
    intro hr
    by_contra! h
    exact Nat.find_spec i.property (hu.1 _ _ _ h (by rwa [← show x.row = i.val from hr]))

/-- There are only countably many open sets. -/
theorem countableOpens : CountablyManyOpenSets Space := by
  let f := fun F : Finset Space ↦ ⋂ x ∈ F, cut x.row x.col
  have hr : (range (fun U : Opens Space ↦ (U : Set Space))).Countable := by
    refine ((countable_range f).insert ∅).mono ?_
    rintro U ⟨V, rfl⟩
    rcases (V : Set Space).eq_empty_or_nonempty with h | h
    · exact .inl h
    · exact .inr (finite_cuts V.isOpen h)
  have := hr.to_subtype
  exact Injective.countable (f := rangeFactorization fun U : Opens Space ↦ (U : Set Space))
    fun _ _ h ↦ SetLike.coe_injective (congrArg Subtype.val h)

end TopologyByExample.InitialSegmentRows
