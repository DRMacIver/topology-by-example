/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable

/-!
# A common pair for countably many countable partitions

For the matrix obstruction to countable tightness in TBE-OP-0454, the values of a
countable family of rows at a fixed index can be encoded by a sequence of naturals.
An extra coordinate records the bit coming from a lift of the diagonal matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

open Set Function

/-- A countable family of maps with countable ranges on the power set of Baire space
cannot separate all pairs, even with the help of one extra countable label. -/
theorem common_pair {D K Y : Type} [Countable D] [Countable K]
    (x : Set (ℕ → ℕ) → K) (row : D → Set (ℕ → ℕ) → Y)
    (h : ∀ d, (range (row d)).Countable) :
    ∃ i j, i ≠ j ∧ x i = x j ∧ ∀ d, row d i = row d j := by
  have : ∀ d, Countable (range (row d)) := fun d => (h d).to_subtype
  choose enc henc using fun d => Countable.exists_injective_nat (range (row d))
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat K
  obtain ⟨idx, hidx⟩ := Countable.exists_injective_nat D
  let labels (i : Set (ℕ → ℕ)) (d : D) := enc d ⟨row d i, mem_range_self i⟩
  let signature (i : Set (ℕ → ℕ)) : ℕ → ℕ :=
    fun n => Nat.casesOn n (code (x i)) (extend idx (labels i) 0)
  obtain ⟨i, j, eq, ne⟩ := not_injective_iff.mp (cantor_injective signature)
  refine ⟨i, j, ne, hcode (congrFun eq 0), fun d => ?_⟩
  have e : extend idx (labels i) 0 (idx d) = extend idx (labels j) 0 (idx d) :=
    congrFun eq (Nat.succ (idx d))
  rw [hidx.extend_apply, hidx.extend_apply] at e
  exact congrArg Subtype.val (henc d e)

end TopologyByExample.OpenProblems.Solutions.TbeOp0454
