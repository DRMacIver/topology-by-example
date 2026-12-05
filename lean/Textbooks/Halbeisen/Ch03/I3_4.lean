/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.4: transfinite induction over a class of ordinals

If a class of ordinals contains every successor of its members and contains every limit ordinal all of
whose members lie in it, then the class is the whole class of ordinals. The class of ordinals is the
glossary's `omegaClass`, and "limit ordinal" is the glossary's `IsLimitOrdinal`, which counts the empty
set as a limit ordinal, as the book does. The statement is made on `ZFSet`, since it concerns which
pure sets are ordinals and which sets belong to a class.

The hypothesis that the class is contained in the class of ordinals is the book's standing assumption
`C ⊆ Ω`. No hypothesis is added and none is omitted. The book's proof uses the empty set, which the
limit clause supplies, so the limit clause must be stated for `IsLimitOrdinal` and not for a notion
that excludes the empty set. The book's proof rests on its Theorem 3.2.(d), the well-foundedness of
the ordinals; that is part of the glossary's set-level vocabulary and is not restated here.

The item has no deferred parts. The proof is left for the proof stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.4. A class of ordinals that is closed under successor, and that contains each limit
ordinal whose members all lie in it, is the class of all ordinals. -/
theorem transfinite_induction_class (C : ZFClass.{u}) (hC : C ⊆ omegaClass.{u})
    (hsucc : ∀ α ∈ C, ZFSet.succ α ∈ C)
    (hlim : ∀ α : ZFSet.{u}, IsLimitOrdinal α → (∀ β ∈ α, β ∈ C) → α ∈ C) :
    C = omegaClass.{u} := by
  sorry

end Halbeisen
