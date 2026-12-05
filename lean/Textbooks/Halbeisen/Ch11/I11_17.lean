/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.17: Ramsey families are happy

The item states that every Ramsey family of subsets of `ω` is happy. Both notions are glossary definitions:
`IsRamseyFamily` (a free family on which the Maiden has no winning strategy in the game `G_E`) and
`IsHappyFamily` (a free family which, for every family of infinite sets indexed by finite sets whose filter
lies inside it, contains a set diagonalising that family). The statement is one implication between them.

The book's proof is by contradiction and is not restated here; the proof is pending in this formalization.
Mathlib has no counterpart of these notions.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.17. Every Ramsey family of subsets of `ω` is a happy family. -/
theorem isHappyFamily_of_isRamseyFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E) :
    IsHappyFamily E := by
  sorry

end Halbeisen
