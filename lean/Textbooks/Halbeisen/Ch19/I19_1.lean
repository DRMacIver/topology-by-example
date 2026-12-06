/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 19.1: Martin's Axiom and generic filters for small ccc posets

The item asserts that Martin's Axiom is equivalent to a restricted form of itself: it suffices to
find generic filters for ccc posets of size below the continuum, and for families of fewer than
the continuum many open dense sets. Both sides are stated through the glossary: `MA` is the
glossary's Martin's Axiom, and the restricted form is written out with the glossary's `CCC` and
`IsGenericFilter`.

The restricted form carries an extra non-emptiness assumption on the poset, which the book leaves
implicit. Without it the empty poset refutes the restricted form, since a filter is non-empty and
the empty family of dense sets is allowed; the glossary's `MA` already makes this assumption, so
the equivalence is stated for non-empty posets on both sides. This is the only addition to the
book's statement.

The book's proof (that the restricted form implies `MA`) is not formalized here; the proofs are
left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 19.1. Martin's Axiom is equivalent to the statement that every non-empty ccc poset of
size below the continuum has a generic filter for every family of fewer than the continuum many open
dense subsets. -/
theorem ma_iff_ccc_small_generic_filters :
    MA ↔
      ∀ (P : Type) [Preorder P] [Nonempty P], CCC P → Cardinal.mk P < Cardinal.continuum.{0} →
        ∀ D : Set (Set P), (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) →
          Cardinal.mk D < Cardinal.continuum.{0} → ∃ G : Set P, IsGenericFilter D G := by
  sorry

end Halbeisen
