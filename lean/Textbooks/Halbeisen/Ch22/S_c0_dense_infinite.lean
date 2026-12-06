/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.c0_dense_infinite: the eventually constant functions are dense

The item makes two claims about the Baire space `ℕ → ℕ`: the set `C_0` of eventually constant functions is
dense in it, and every dense subset of it is infinite. Denseness is the glossary's `IsDenseSet` (a set meets
every nonempty open set). The set `C_0` is a named object of the book that the glossary does not contain; it is
given here as a local definition, following the book's description of which functions are eventually constant.
The book introduces `C_0` in the neighbouring item 22.S.eventually_constant_c0, which has no file yet; when that
item is formalised, its definition should move there and this file should import it. Nothing in this item is
deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (local definition). The set `C_0` of functions `ω → ω` that are
eventually constant: `f ∈ C_0` when some `n` makes `f` take a single value on all `i ≥ n`. -/
def eventuallyConstantFns : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.c0_dense_infinite. The set `C_0` of eventually constant functions is dense in the Baire
space `ω^ω`, meaning that it meets every nonempty open subset of `ω^ω`. -/
theorem eventuallyConstantFns_isDense : IsDenseSet eventuallyConstantFns := by
  sorry

/-- Halbeisen 22.S.c0_dense_infinite. Every dense subset of the Baire space `ω^ω` is infinite. -/
theorem infinite_of_isDense {A : Set (ℕ → ℕ)} (hA : IsDenseSet A) : A.Infinite := by
  sorry

end Halbeisen
