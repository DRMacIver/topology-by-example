/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.List.OfFn
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Logic.Equiv.List
import Mathlib.Order.Interval.Finset.Nat

/-!
# An uncountable family of pairs with a finite obstruction per label

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FiniteRows

universe u

variable {I : Type u}

/-- Given distinct binary codes, choose for each pair a coordinate of disagreement.
Every assignment of finite initial segments then has two labels whose chosen
coordinate is outside both initial segments. -/
theorem pair_bounds [Uncountable I] (c : I ↪ (ℕ → Bool)) :
    ∃ d : I → I → ℕ, ∀ k : I → ℕ, ∃ i j, i ≠ j ∧ k i ≤ d i j ∧ k j ≤ d i j := by
  classical
  have H (i j : I) : ∃ n, i ≠ j → c i n ≠ c j n := by
    by_cases hij : i = j
    · exact ⟨0, fun h ↦ (h hij).elim⟩
    obtain ⟨n, hn⟩ := Function.ne_iff.mp (c.injective.ne hij)
    exact ⟨n, fun _ ↦ hn⟩
  choose d hd using H
  refine ⟨d, fun k ↦ ?_⟩
  let f (i : I) := List.ofFn fun n : Fin (k i) ↦ c i n.val
  have hn : ¬Injective f := fun hf ↦ not_countable hf.countable
  obtain ⟨i, j, he, hij⟩ := not_injective_iff.mp hn
  have hk : k i = k j := by simpa [f] using congrArg List.length he
  have hi : k i ≤ d i j := by
    by_contra! h
    have hi' : d i j < (f i).length := by simpa [f] using h
    have hj' : d i j < (f j).length := he ▸ hi'
    have hh : (f i)[d i j] = (f j)[d i j] := by simp [he]
    exact hd i j hij (by simpa [f] using hh)
  exact ⟨i, j, hij, hi, hk ▸ hi⟩

/-- For a countable set of labels, assign finitely many marks to each label
so that every pair has its prescribed mark at one of its ends. -/
theorem mark_countable (d : I → I → ℕ) {A : Set I} (ha : A.Countable) :
    ∃ s : I → Set ℕ, (∀ i, (s i).Finite) ∧
      ∀ i ∈ A, ∀ j ∈ A, i ≠ j → d i j ∈ s i ∨ d i j ∈ s j := by
  obtain ⟨r, hr⟩ := countable_iff_exists_injOn.mp ha
  let P (i : I) := {j ∈ A | r j < r i}
  have hp (i) : (P i).Finite :=
    (finite_Iio (r i)).of_injOn (fun _ hj ↦ hj.2) (hr.mono fun _ hj ↦ hj.1)
  let s (i : I) := ⋃ j ∈ P i, ({d i j, d j i} : Set ℕ)
  have hf (i) : (s i).Finite :=
    (hp i).biUnion fun _ _ ↦ (finite_singleton _).insert _
  refine ⟨s, hf, fun i hi j hj h ↦ ?_⟩
  rcases lt_or_gt_of_ne (mt (hr hi hj) h) with hl | hl
  · exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨hi, hl⟩, Or.inr rfl⟩)
  · exact Or.inl (mem_iUnion₂.mpr ⟨j, ⟨hj, hl⟩, Or.inl rfl⟩)

end TopologyByExample.FiniteRows
