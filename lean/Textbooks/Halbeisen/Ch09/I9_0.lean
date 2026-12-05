/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.0: the pseudo-intersection number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. Here `ω₁`
is `Cardinal.aleph 1` and `𝔭` is the glossary definition `pseudoIntersectionNumber`, the least cardinality of a
family of infinite sets with the strong finite intersection property and no pseudo-intersection. The restriction of
that family to infinite sets is built into the definition, so it needs no separate clause here. Because the glossary
proves that a witnessing family exists, the minimum is not a junk value and the inequality has its intended meaning.
No degenerate-case hypothesis is added and no hypothesis about the continuum is needed.

The item's proof shows that every countable family with the strong finite intersection property has a
pseudo-intersection; that argument belongs to the proof stage and is not stated as a separate claim. The book gives
no other claim in this item, and nothing in it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.0. The cardinal `ω₁` is at most the pseudo-intersection number `𝔭`. -/
theorem aleph_one_le_pseudoIntersectionNumber :
    Cardinal.aleph 1 ≤ pseudoIntersectionNumber := by
  sorry

end Halbeisen
