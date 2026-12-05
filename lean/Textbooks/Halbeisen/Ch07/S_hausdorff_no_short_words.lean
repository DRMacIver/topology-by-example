/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_no_short_words: short reduced words of the Hausdorff group are not trivial

This item draws a consequence of the matrix computation in the preceding item: for every positive
number of letters, the product `ψ^{ε_n} φ ⋯ ψ^{ε_1} φ` of the rotations `ψ^{±1}` and `φ` is never the
identity, `φ`, `ψ` or `ψ⁻¹`. The formal statement quantifies over a number `n ≥ 1` and a sign pattern
`ε : Fin n → Bool` (`true` standing for `+1`, `false` for `-1`). The product is `hausdorffWordCore` applied
to the list `List.ofFn ε`, so the sign with index `0` is the leftmost factor; the book's indexing runs the
other way, which is immaterial because the claim holds for every sign pattern. The set of excluded
elements is written out as a `Set SO3`.

The item is a statement only; its proof, which the book leaves to the reader, is left to a later stage of
this formalization. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.hausdorff_no_short_words. For every `n ≥ 1` and every choice of signs `ε₁, …, εₙ ∈ {±1}`,
the product `ψ^{εₙ} φ ⋯ ψ^{ε₁} φ` is not one of the four elements `ι`, `φ`, `ψ`, `ψ⁻¹` of `H`. -/
theorem hausdorff_word_core_not_mem (n : ℕ) (hn : 1 ≤ n) (ε : Fin n → Bool) :
    hausdorffWordCore (List.ofFn ε) ∉ ({1, hausdorffPhi, hausdorffPsi, hausdorffPsi⁻¹} : Set SO3) := by
  sorry

end Halbeisen
