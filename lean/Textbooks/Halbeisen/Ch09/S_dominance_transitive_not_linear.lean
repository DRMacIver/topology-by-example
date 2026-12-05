/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.dominance_transitive_not_linear: eventual domination is transitive but not linear

This item remarks that eventual domination on functions from `ω` to `ω` is transitive but is not a linear
ordering, and leaves the witnesses to the reader. The Lean states the transitivity as a theorem about
`EventuallyLT`, and states the failure of linearity twice: once as the existence of two distinct functions that are
comparable in neither direction (the content the exercise asks for, with no explicit witness given by the
book), and once as the negation of `IsLinearOrderingOn` on the whole of `ℕ → ℕ`. The glossary's
`IsLinearOrderingOn` includes transitivity, so the second statement fails because of the trichotomy clause,
not transitivity. No explicit pair of functions is exhibited, since the book leaves that to the reader.
Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination of functions from `ω` to `ω` is
transitive: if `f` is eventually below `g` and `g` is eventually below `h`, then `f` is eventually below `h`. -/
theorem eventuallyLT_trans (f g h : ℕ → ℕ) (hfg : EventuallyLT f g) (hgh : EventuallyLT g h) :
    EventuallyLT f h := by
  sorry

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not
total: there are two distinct functions such that neither is eventually below the other. -/
theorem exists_not_eventuallyLT_incomparable :
    ∃ f g : ℕ → ℕ, f ≠ g ∧ ¬ EventuallyLT f g ∧ ¬ EventuallyLT g f := by
  sorry

/-- Halbeisen 9.S.dominance_transitive_not_linear. Eventual domination on functions from `ω` to `ω` is not a
linear ordering of that set, in the sense of `IsLinearOrderingOn`. -/
theorem not_isLinearOrderingOn_eventuallyLT :
    ¬ IsLinearOrderingOn (Set.univ : Set (ℕ → ℕ)) {p : (ℕ → ℕ) × (ℕ → ℕ) | EventuallyLT p.1 p.2} := by
  sorry

end Halbeisen
