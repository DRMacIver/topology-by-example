/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.reaping_uncountable: reaping families are never countable

The item states that a reaping family cannot be countable. The reaping families of Chapter 1 are the
monochromatic ones, `IsMonochromaticReapingFamily`: families of infinite subsets of `ℕ` such that every
two-colouring of `ℕ` leaves some member monochromatic. "Countable" is `Set.Countable`, which includes the
finite families, so the statement covers every family that is not countable in that sense. No hypothesis
is added. The claim is stated about an arbitrary reaping family, and its proof, a diagonal construction
of a colouring against a countable list of infinite sets, is left to a later stage.

Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.reaping_uncountable. No monochromatic reaping family of infinite subsets of `ℕ` is
countable. -/
theorem not_countable_of_isMonochromaticReapingFamily {R : Set (Set ℕ)}
    (hR : IsMonochromaticReapingFamily R) : ¬ R.Countable := by
  sorry

end Halbeisen
