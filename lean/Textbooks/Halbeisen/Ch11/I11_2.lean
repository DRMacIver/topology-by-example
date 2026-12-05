/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.2: the family of infinite sets of naturals is happy

The item says that the family of all countably infinite subsets of `ω` is a happy family. The family is the
glossary's `infSubsets (Set.univ : Set ℕ)`, and the claim is the glossary predicate `IsHappyFamily` applied to
it. The happy condition in the glossary includes freeness of the family, so the statement covers both parts of
the book's definition. No hypothesis is added and no degenerate-case hypothesis is needed. The proof is the
book's diagonalisation argument, which is deferred to the proof stage.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.2. The family of all infinite subsets of `ω` is a happy family. -/
theorem isHappyFamily_infSubsets_univ : IsHappyFamily (infSubsets (Set.univ : Set ℕ)) := by
  sorry

end Halbeisen
