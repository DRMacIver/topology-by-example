/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Borel's conjecture in terms of nested finite partitions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.SelectionPrinciples

/-- If each choice of levels in a nested sequence of finite partitions admits
two guesses per level that catch each member infinitely often, then a family
indexed by ω₁ must contain repetitions. -/
@[expose] def BorelSequences : Prop :=
  ∀ x : (Ordinal.omega 1 : Ordinal.{0}).ToType → ℕ → ℕ, (∀ α i, x α i ≤ i) →
    (∀ α β, ∀ i j : ℕ, i ≤ j → x α j = x β j → x α i = x β i) →
    (∀ f : ℕ → ℕ, ∃ g h : ℕ → ℕ, ∀ α, ∃ᶠ n in atTop,
      x α (f n) = g n ∨ x α (f n) = h n) → ¬ Function.Injective x

end TopologyByExample.SelectionPrinciples
