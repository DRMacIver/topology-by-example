/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.3: Martin's Axiom for ℵ₁ excludes Suslin lines

Item 20.3 says that MA(ω₁) implies there is no Suslin line. The statement takes MA(ω₁) as an explicit
hypothesis, in the glossary form `MAκ (Cardinal.aleph 1)`, and asserts that no linear order in the
universe is a Suslin line, as in `IsSuslinLine` from Chapter 20. The book's proof passes through Lemma 20.2
(a Suslin line yields a Suslin tree with extra properties) and is not part of this file. Nothing is
omitted and no hypothesis is added. The Suslin line is quantified over `Type u` for an arbitrary universe,
since the book's linear orders are arbitrary sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-- Halbeisen 20.3. Under Martin's Axiom for ℵ₁ there is no Suslin line: no linear order on a type
in universe `u` is a dense, unbounded, complete, ccc order that is not separable. -/
theorem not_isSuslinLine_of_maKappa_aleph_one (h : MAκ (Cardinal.aleph 1)) :
    ¬ ∃ (P : Type u) (i : LinearOrder P), @IsSuslinLine P i := by
  sorry

end Halbeisen
