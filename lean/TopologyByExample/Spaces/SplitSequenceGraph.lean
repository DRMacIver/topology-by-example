/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceDirection

/-!
# Partial graphs above prescribed cutoffs

Any countable set of tips can be traced exactly by a direction
using cells beyond arbitrarily assigned cutoffs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Direction

open Set Function

variable {I X : Type}

/-- A direction specified by an injection of indices into the tips, with
levels bounded below by an injection into the natural numbers. -/
def graph (x : I ↪ X) (n : I → ℕ) (j : I → ℕ) (hj : Injective j)
    (h : ∀ i, j i ≤ n i) : Direction X where
  cells := range fun i ↦ (x i, n i)
  row := by
    rintro _ ⟨i, rfl⟩ _ ⟨i', rfl⟩ he
    rw [x.injective he]
  low k := by
    have ht := (finite_Iio k).preimage hj.injOn
    refine (ht.image fun i ↦ (x i, n i)).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, (h i).trans_lt hi, rfl⟩

/-- A direction on exactly the prescribed countable set of rows,
lying beyond their cutoffs. -/
theorem above (f : X → ℕ) {T : Set X} (ht : T.Countable) :
    ∃ d : Direction X, (∀ x ∈ T, ∃ n ≥ f x, (x, n) ∈ d.cells) ∧
      ∀ p ∈ d.cells, p.1 ∈ T := by
  obtain ⟨j, hj⟩ := Set.countable_iff_exists_injective.mp ht
  let n (x : T) := f x.val + j x
  let d := graph (Function.Embedding.subtype (fun x ↦ x ∈ T)) n j hj fun _ ↦ Nat.le_add_left _ _
  refine ⟨d, fun x hx ↦ ⟨n ⟨x, hx⟩, Nat.le_add_right _ _, ⟨⟨x, hx⟩, rfl⟩⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact x.property

end TopologyByExample.SplitSequences.Direction
