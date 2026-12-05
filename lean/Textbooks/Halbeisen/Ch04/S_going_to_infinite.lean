/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.going_to_infinite: colourings of pairs with infinitely many colours

The passage opens the discussion of colourings with infinitely many colours and with infinitely many
elements in the homogeneous sets. Its one definite claim is the case of pairs coloured with infinitely
many colours: there is a colouring of the 2-element subsets of `ω` such that no infinite set is homogeneous
for it, and no infinite set is almost homogeneous for it. This is formalized as
`exists_colouring_pairs_no_infinite_homogeneous`, with the colouring a total function `Finset ℕ → ℕ`
(the colours are the natural numbers) and the notions `IsHomogeneous` and `IsAlmostHomogeneous` of the
chapter glossary.

Not formalized, as the item's deferred parts record. The remark that the Canonical Ramsey Theorem gives
further infinite sets homogeneous in a broader sense is a pointer to a result not discussed in the book
(no formal content). The statement for colourings of infinite subsets of `ω` with two colours, which the
passage introduces with an example, is the next item, 4.S.infinite_colouring_no_homogeneous, and is not
stated here. The remaining text is motivation.

No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.going_to_infinite. There is a colouring of the 2-element subsets of `ω` with infinitely
many colours such that no infinite set is homogeneous for it and no infinite set is almost homogeneous for
it. -/
theorem exists_colouring_pairs_no_infinite_homogeneous :
    ∃ π : Finset ℕ → ℕ,
      (∀ H : Set ℕ, H.Infinite → ¬ IsHomogeneous π 2 H) ∧
      ∀ H : Set ℕ, H.Infinite → ¬ IsAlmostHomogeneous π 2 H := by
  sorry

end Halbeisen
