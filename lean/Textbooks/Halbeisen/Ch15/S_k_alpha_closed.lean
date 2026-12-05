/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.k_alpha_closed: the posets K_α are ω_{α+1}-closed

An unnumbered remark after the definition of the posets `K_α`, which refers to Fact 15.24 for the
closure property. The remark has two parts: the successor cardinal `ω_{α+1}` is an infinite successor
cardinal and therefore regular, and so the poset `K_α` is `ω_{α+1}`-closed in the sense of the glossary
notion `Halbeisen.IsKappaClosed`. Both parts are formalized, as two theorems. The regularity is stated for
the specific cardinal `ℵ_{α+1}`, in the glossary notion `Halbeisen.IsRegularCardinal`, and the closure is
stated for `Halbeisen.KPoset α`.

The remark's "and therefore" is read as an inference from regularity. The closure theorem is stated
without a regularity hypothesis: regularity of `ℵ_{α+1}` is a theorem of this formalization, and the proof
of closure is expected to use it. The same holds for the requirement that κ be infinite in `κ`-closed:
`ℵ_{α+1}` is infinite, so no hypothesis is added for it.

Nothing in this item is deferred; both claims are stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the cardinal `ω_{α+1}` is an infinite
successor cardinal, and so it is regular. -/
theorem aleph_add_one_isRegularCardinal (α : Ordinal.{u}) :
    IsRegularCardinal (Cardinal.aleph (α + 1)) := by
  sorry

/-- Halbeisen 15.S.k_alpha_closed. For every ordinal `α`, the poset `K_α` is `ω_{α+1}`-closed: every
increasing family of conditions of `K_α` indexed by an ordinal below `ω_{α+1}` has a common upper bound
in `K_α`. -/
theorem kPoset_isKappaClosed (α : Ordinal.{u}) :
    IsKappaClosed (Cardinal.aleph (α + 1)) (KPoset α) := by
  sorry

end Halbeisen
