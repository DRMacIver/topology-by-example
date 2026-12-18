/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Set.Countable
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Distinct representatives of infinite subsets of the natural numbers

Number the sets injectively, filling unused slots with the whole of ℕ.
Each set then supplies a number strictly greater than the previous choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset

/-- A countable family of infinite sets of natural numbers admits distinct representatives. -/
theorem selectInfinite {I : Type} [Countable I] (s : I → Set ℕ) (h : ∀ i, (s i).Infinite) :
    ∃ f : I ↪ ℕ, ∀ i, f i ∈ s i := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let t : ℕ → {A : Set ℕ // A.Infinite} :=
    Function.extend e (fun i ↦ ⟨s i, h i⟩) (fun _ ↦ ⟨Set.univ, Set.infinite_univ⟩)
  have step (n m : ℕ) : ∃ k ∈ (t n).val, m < k := (t n).property.exists_gt m
  choose g hg hgt using step
  let f : ℕ → ℕ := Nat.rec 0 (fun n m ↦ g n m)
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ hgt n (f n)
  refine ⟨⟨fun i ↦ f (e i + 1), fun _ _ hij ↦ he (Nat.succ.inj (hf.injective hij))⟩, ?_⟩
  intro i
  have hi := hg (e i) (f (e i))
  unfold t at hi
  rw [he.extend_apply] at hi
  exact hi

assert_standard_axioms selectInfinite

end TopologyByExample.FinitePoset
