/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.dense_above_upward: density above a condition persists upwards

The item observes that if a set of conditions is dense above some condition `p`, and `q` is a
condition at least `p`, then the same set is dense above `q`. The Lean statement takes the
forcing notion `P` as a standing hypothesis, as the chapter does, and uses the glossary's
`IsDenseAbove`, in which `p ≤ q` says that `q` is stronger than `p`. The claim holds for any preorder,
so the hypothesis `IsForcingNotion P` is not used in the proof.

The argument is immediate from the definition: a condition at least `q` is also at least `p`, so it
has an extension in the set.

Deferred parts: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.dense_above_upward. If a set of conditions `D` of a forcing notion `P` is dense
above `p`, and `p ≤ q`, then `D` is dense above `q`. -/
theorem isDenseAbove_of_le {P : Type u} [Preorder P] (hP : IsForcingNotion P)
    {p q : P} {D : Set P} (hD : IsDenseAbove p D) (hpq : p ≤ q) :
    IsDenseAbove q D := by
  -- The forcing-notion hypothesis plays no role in the argument; it is named here only so that the
  -- unused-variable linter does not flag the signature.
  have _forcingNotion := hP
  intro p' hqp'
  exact hD p' (le_trans hpq hqp')

end Halbeisen
