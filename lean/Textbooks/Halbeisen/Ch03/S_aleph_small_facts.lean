/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.aleph_small_facts: the first uncountable limit cardinal and the first uncountable cardinal

The item states two consequences of the definition of the alephs: the aleph with index `ω` is the least
uncountable limit cardinal, and the aleph with index `1` is the successor of `ℵ₀` and the least
uncountable cardinal. Both are stated at the level of Mathlib's cardinals, with the glossary's
`Halbeisen.IsLimitCardinal` for the book's limit cardinals (which include `0`). Since the book gives no
separate notion of an uncountable cardinal, a cardinal `μ` is taken to be uncountable when `ℵ₀ < μ`,
which is the same as `μ` not being the cardinality of a countable set. Each claim is stated as the
least element of the class of cardinals with the stated property, so that both membership and
minimality are part of the statement. No hypothesis is added, and nothing is left unformalized.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `ω` is the least uncountable limit cardinal:
it is a limit cardinal, it is uncountable, and every uncountable limit cardinal is at least it. -/
theorem aleph_omega_isLeast_uncountable_limit :
    IsLeast {μ : Cardinal.{u} | IsLimitCardinal μ ∧ Cardinal.aleph0 < μ}
      (Cardinal.aleph Ordinal.omega0) := by
  sorry

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the least uncountable cardinal: it is
uncountable, and every uncountable cardinal is at least it. -/
theorem aleph_one_isLeast_uncountable :
    IsLeast {μ : Cardinal.{u} | Cardinal.aleph0 < μ} (Cardinal.aleph 1) := by
  sorry

/-- Halbeisen 3.S.aleph_small_facts. The aleph with index `1` is the successor of `ℵ₀`, that is, `ω₁`
is `ω₀⁺`. -/
theorem aleph_one_eq_succ_aleph_zero :
    Cardinal.aleph 1 = Order.succ (Cardinal.aleph 0) := by
  sorry

end Halbeisen
