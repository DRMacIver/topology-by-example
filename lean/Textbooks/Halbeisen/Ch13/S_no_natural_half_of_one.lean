/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.no_natural_half_of_one: the sentence `∃x (x + x = 1)` fails in the naturals

The item takes the sentence `ψ ≡ ∃x (x + x = 1)`, where the numeral `1 := s(0)` is the number one, and
says that it fails in the standard model `N = (ℕ, 0, s, +, ·)`. The glossary's `HalfOfOneSentence`
renders the sentence, read in a structure with addition and with an element interpreting the numeral 1,
and the standard model is rendered by the addition of `ℕ` with `(1 : ℕ)` as the interpretation of the
numeral. The claim "`N ⊭ ψ`" is the negation of that proposition. The book's word "obviously" marks an
omitted proof; the statement is kept as the claim it makes. The book's definition of the model `N` as
a structure with zero and successor is not restated: the item only uses its addition.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.no_natural_half_of_one. In the standard model of arithmetic on the natural
numbers, the sentence `∃x (x + x = 1)` fails: no natural number `n` satisfies `n + n = 1`. -/
theorem not_halfOfOneSentence_nat : ¬ HalfOfOneSentence (1 : ℕ) := by
  rintro ⟨n, hn⟩
  omega

end Halbeisen
