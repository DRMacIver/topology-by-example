/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairTower

/-!
# Block conditions for the Gerlits–Nagy δ example

An increasing sequence of endpoints partitions a tail of the natural numbers
into intervals. Arrange these intervals in an infinite matrix. Missing a tail
of each of almost all rows will give two successive lower limits of sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.DeltaExample

open GammaPair

/-- All but finitely many rows have a tail of blocks disjoint from the support. -/
def Miss (b : ℕ → ℕ) (x : Bits) : Prop :=
  ∀ᶠ n : ℕ in atTop, ∀ᶠ k : ℕ in atTop,
    ∀ i ∈ Ico (b (Nat.pair n k)) (b (Nat.pair n k + 1)), x i = false

/-- Every infinite set of indices contains an infinite support of the family. -/
def Tall (a : OmegaOne → Bits) : Prop :=
  ∀ c : Set ℕ, c.Infinite → ∃ α, {i | a α i = true}.Infinite ∧ {i | a α i = true} ⊆ c

end TopologyByExample.DeltaExample
