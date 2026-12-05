/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.almost_homogeneous_questions: almost homogeneous sets for countably many 2-colourings

The remark opens with two questions about how many 2-colourings of the 2-element subsets of `ω` are needed
to destroy all almost homogeneous infinite sets, and the dual question about families of infinite sets. The
one claim of the item with formal content is the one the remark cites from Proposition 4.7: for any countable
family of 2-colourings of the 2-element subsets of `ω`, some infinite set is almost homogeneous for every
colouring in the family. Here a countable family is indexed by a type `ι` with `Countable ι`, which covers
finite and countably infinite families alike. The colourings are total functions `Finset ℕ → Fin 2`, as the
glossary convention requires, and `IsAlmostHomogeneous` is the glossary notion. This is the instance of
Proposition 4.7 with every `r_k` and `n_k` equal to `2`; it is stated directly here, and it is not derived
from the formalization of Proposition 4.7.

Not formalized: the claim that the axioms of Set Theory do not decide how large the number asked for in the
first question is, and the corresponding claim for the dual question, are both deferred as meta-mathematical
(class DEFERRED_META, cf. Chapter 18). The two questions themselves are open questions rather than claims
(class NO_FORMAL_CONTENT), so no statement is made for them. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.almost_homogeneous_questions. For any countable family of 2-colourings of the
2-element subsets of `ω`, there is an infinite `H ⊆ ω` that is almost homogeneous for every colouring in
the family simultaneously. -/
theorem countable_family_common_almost_homogeneous (ι : Type) [Countable ι]
    (π : ι → Finset ℕ → Fin 2) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ i, IsAlmostHomogeneous (π i) 2 H := by
  sorry

end Halbeisen
