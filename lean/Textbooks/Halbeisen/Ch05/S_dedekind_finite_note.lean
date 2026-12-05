/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.dedekind_finite_note: D-finite and transfinite sets

This note relates Dedekind's notion of an infinite set to the chapter's notions of a D-finite set and
a transfinite set. Dedekind calls a set infinite when it is similar (in bijection) to a proper subset of
itself, and finite otherwise. The note states that these match the chapter's transfinite and D-finite
sets. Both correspondences are stated: a set is Dedekind-infinite exactly when it is transfinite, and
it is not Dedekind-infinite exactly when it is D-finite.

The local notion `IsDedekindInfiniteSet` is Dedekind's definition, written with the glossary's
`IsTransfiniteSet` and `IsDFiniteSet` on the other side. Under the ambient choice of Lean the D-finite
side reduces to finiteness (see the glossary's `isDFiniteSet_iff`); the statement is still the book's
claim, and it is not a claim that a D-finite set can be infinite.

Not formalized, as deferred parts of the item: Dedekind's footnote on the history of his definition
(class NO_FORMAL_CONTENT), and the pointer to Fraenkel for historical background (class
NO_FORMAL_CONTENT).

Degenerate-case hypotheses: none are needed; both statements hold for every set as written.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 5.S.dedekind_finite_note (local). Dedekind's notion: a set `A` is infinite in the sense
of Dedekind when some proper subset `B ⊂ A` is similar to `A`, that is, there is a bijection between
them. -/
def IsDedekindInfiniteSet {α : Type u} (A : Set α) : Prop :=
  ∃ B : Set α, B ⊂ A ∧ Nonempty (↥A ≃ ↥B)

/-- Halbeisen 5.S.dedekind_finite_note. A set is similar to a proper subset of itself exactly when it
is transfinite, that is, Dedekind-infinite sets are the transfinite sets. variant: `IsDedekindInfiniteSet`
is local to this file; `IsTransfiniteSet` is the glossary's notion. -/
theorem dedekind_infinite_iff_transfinite {α : Type u} (A : Set α) :
    IsDedekindInfiniteSet A ↔ IsTransfiniteSet A := by
  sorry

/-- Halbeisen 5.S.dedekind_finite_note. A set is not similar to a proper subset of itself exactly when
it is D-finite, so Dedekind's finite sets are the D-finite sets. variant: `IsDedekindInfiniteSet` is
local to this file; `IsDFiniteSet` is the glossary's notion. -/
theorem dedekind_finite_iff_isDFiniteSet {α : Type u} (A : Set α) :
    ¬ IsDedekindInfiniteSet A ↔ IsDFiniteSet A := by
  sorry

end Halbeisen
