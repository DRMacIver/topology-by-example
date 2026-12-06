/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.eventually_constant_c0: the eventually constant functions form an F_σ set that is neither closed nor open

The item concerns the set `C₀` of functions `ℕ → ℕ` that are constant on a tail `{i | n ≤ i}` for some `n`.
It records three facts about `C₀` in the Baire space: that it is an `F_σ` set, that it is not closed, and
that it is not open. The set is a named object of this item, so it is given a local definition; the notions
of `F_σ`, closed and open are the Baire-space notions of the chapter glossary, which agree with Mathlib's
topology on `ℕ → ℕ`. No glossary notion used here drops a condition the item relies on. Each claim is a
separate theorem.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 22.S.eventually_constant_c0 (the set `C₀`). The functions `f : ℕ → ℕ` that are constant on
some tail `{i | n ≤ i}` of `ℕ`. The tail is the book's `ω \ n`. new. -/
def eventuallyConstantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ i j : ℕ, n ≤ i → n ≤ j → f i = f j}

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is an `F_σ` set
of the Baire space. -/
theorem eventuallyConstantFunctions_isFSigma : IsFSigma eventuallyConstantFunctions := by
  sorry

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not a closed
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireClosed :
    ¬ IsBaireClosed eventuallyConstantFunctions := by
  sorry

/-- Halbeisen 22.S.eventually_constant_c0. The set `C₀` of eventually constant functions is not an open
subset of the Baire space. -/
theorem eventuallyConstantFunctions_not_isBaireOpen :
    ¬ IsBaireOpen eventuallyConstantFunctions := by
  sorry

end Halbeisen
