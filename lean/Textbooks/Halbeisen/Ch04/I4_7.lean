/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.7: almost homogeneous sets for countably many colourings

The proposition says that, given a sequence of positive numbers of colours `r k` and a sequence of positive
arities `n k`, together with a colouring `π k` of the `n k`-element subsets of `ω` with `r k` colours for each
`k`, there is an infinite set `H ⊆ ω` that is almost homogeneous for every `π k` at once. The colourings are
total functions on finite sets with values in `Fin (r k)`, and only their values on `[ω]^(n k)` matter. Almost
homogeneity is the glossary notion `IsAlmostHomogeneous`, and the infinite set is stated with `Set.Infinite`.

The book's remark that the index sets may be finite is covered by indexing with all of `ω`: a finite family of
colourings can be padded to an infinite one, so the sequences `r`, `n` and `π` are taken on `ℕ`. The book's proof
is by diagonalisation and uses Ramsey's Theorem 4.0 (Halbeisen 4.0), which is not restated here; the proof is not
formalized yet, so the statement is recorded with a placeholder proof.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.7. For positive numbers `r k` of colours and positive arities `n k`, and for colourings
`π k` of the `n k`-element subsets of `ω` with `r k` colours, there is an infinite `H ⊆ ω` which is almost
homogeneous for every `π k`. -/
theorem exists_infinite_almost_homogeneous_forall (r n : ℕ → ℕ) (hr : ∀ k, 0 < r k)
    (hn : ∀ k, 0 < n k) (π : ∀ k, Finset ℕ → Fin (r k)) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (π k) (n k) H := by
  sorry

end Halbeisen
