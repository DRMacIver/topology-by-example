/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ramsey_p_family_inclusion: the infinite subsets form a Ramsey family, and Ramsey families are P-families

The item makes two unproved claims, both left to the reader: one about the infinite subsets of ω as a
Ramsey family, and one comparing the Ramsey and P-families. The first is stated for the family `[ω]^ω`, written
`infSubsets Set.univ` from the basic glossary, and the second for an arbitrary family `E` of subsets of ω,
through the glossary predicates `IsRamseyFamily` and `IsPFamily`. Both predicates include freeness of the
family, so the freeness the book takes for granted is part of each statement. No degenerate-case hypothesis
is added and no condition is dropped. The item's proof is omitted in the book as obvious, and nothing is
deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ramsey_p_family_inclusion. The family of all infinite subsets of ω is a Ramsey family:
the Maiden has no winning strategy in the game for this family. -/
theorem infSubsets_univ_isRamseyFamily : IsRamseyFamily (infSubsets (Set.univ : Set ℕ)) := by
  sorry

/-- Halbeisen 11.S.ramsey_p_family_inclusion. Every Ramsey family is a P-family. -/
theorem isPFamily_of_isRamseyFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E) : IsPFamily E := by
  sorry

end Halbeisen
