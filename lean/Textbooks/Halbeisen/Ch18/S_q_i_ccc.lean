/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.q_i_ccc: the forcing notion Q_I satisfies the countable chain condition

The item states that the forcing notion `Q_I`, built from an ideal `I` of subsets of ω, satisfies the
countable chain condition. The Lean statement is the glossary notion `Halbeisen.CCC` applied to the
underlying poset `Halbeisen.QIPoset I` with its forcing order. The book introduces `Q_I` with respect to
an ideal `I`, so the statement takes the glossary predicate `Halbeisen.IsIdealOverOmega I` as a
hypothesis, as the book's setting does; the claim itself does not use it.

The item's proof is a counting argument: two conditions with the same finite set of naturals are
compatible, and the finite sets of naturals form a countable family, so every antichain is countable.
This file records the claim only; the proof is a later stage.

Nothing in this item is deferred; the item has a single claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 18.S.q_i_ccc. The poset underlying `Q_I`, for an ideal `I` of subsets of ω, satisfies
the countable chain condition: every forcing antichain in it is countable. -/
theorem qIPoset_ccc (I : Set (Set ℕ)) (hI : IsIdealOverOmega I) : CCC (QIPoset I) := by
  sorry

end Halbeisen
