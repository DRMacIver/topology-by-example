/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.17: a nonzero ordinal and its leading Cantor normal form term are in bijection

For every nonzero ordinal `α`, the set of ordinals below `α` (the book's `α` as a set, `Set.Iio α`) is in
bijection with the set of ordinals below `cnf₀(α)` (the glossary's `cnfZero α`, the first term of the Cantor
normal form of `α`). The statement asks for the existence of such a bijection as `Nonempty` of an equivalence.

The book takes `α > 0` for `cnf₀`; the Lean `cnfZero` is total with junk value `0` at `α = 0`, so the
hypothesis `0 < α` is restored explicitly. The book's proof uses its Lemma 5.16, which is an item of its own
with a given proof; the statement here does not depend on it, so no Cited hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.17. For every nonzero ordinal `α`, there is a bijection between the ordinals below `α`
and the ordinals below the leading Cantor normal form term `cnf₀(α)`. -/
theorem nonempty_equiv_iio_cnfZero {α : Ordinal.{u}} (hα : 0 < α) :
    Nonempty (Set.Iio α ≃ Set.Iio (cnfZero α)) := by
  sorry

end Halbeisen
