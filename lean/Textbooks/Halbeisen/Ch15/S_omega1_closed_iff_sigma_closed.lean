/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.omega1_closed_iff_sigma_closed: the ω₁-closed forcing notions are the σ-closed ones

The item observes that, for a forcing notion, closure under increasing sequences of countable length
is the same as closure under increasing ω-sequences. The Lean `IsKappaClosed (Cardinal.aleph 1) P` is
the glossary κ-closed notion at κ = ℵ₁, which is an infinite cardinal, so the book's standing
infinitude of κ holds and no hypothesis is added for it. `IsSigmaClosed P` is the glossary σ-closed
notion. The statement is made for a forcing notion `P`, as the book's standing context for κ-closed
requires, by the hypothesis `IsForcingNotion P`. That hypothesis is not needed for the equivalence
(for an empty `P` both sides hold, and for a non-empty `P` the length-zero case is witnessed by any
condition), but it is kept as the book's standing context. The book leaves the proof to the reader, so
the proof is omitted here as obvious. The ω₁ of the book is the cardinal `Cardinal.aleph 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.omega1_closed_iff_sigma_closed. For a forcing notion `P`, the poset is ℵ₁-closed
exactly when it is σ-closed. -/
theorem omega1_closed_iff_sigma_closed {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsKappaClosed (Cardinal.aleph 1) P ↔ IsSigmaClosed P := by
  sorry

end Halbeisen
