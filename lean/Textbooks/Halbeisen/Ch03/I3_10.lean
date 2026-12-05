/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.10: the value at ω of the transitive-closure recursion

For a set `S`, the value at the set `ω` of the class function `G_S` defined by transfinite recursion
from the glossary's `F_S` (`transClosureG S`) is the smallest transitive set containing `S`: it is
transitive, contains `S`, and lies inside every transitive set that contains `S`. The statement
identifies it with the transitive closure `TC(S)` (the glossary's `transitiveClosure S`). Both parts
are stated on `ZFSet`, since they concern the membership structure of particular pure sets; `ω` is the
glossary's set `ZFSet.omega`.

The item is stated in two theorems: the identification `G_S(ω) = TC(S)`, and the smallest-transitive-set
description of `G_S(ω)` that the item's opening clause gives. Both are stated for every set `S`, with no
hypothesis added or omitted. The proofs are left to the proof stage.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` is the transitive
closure of `S`. -/
theorem transClosureG_omega_eq_transitiveClosure (S : ZFSet.{u}) :
    transClosureG S ZFSet.omega = transitiveClosure S := by
  sorry

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` contains `S`, is
transitive, and is contained in every transitive set that contains `S`; that is, it is the smallest
transitive set containing `S`. -/
theorem transClosureG_omega_isSmallestTransitive (S : ZFSet.{u}) :
    S ⊆ transClosureG S ZFSet.omega ∧ (transClosureG S ZFSet.omega).IsTransitive ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → transClosureG S ZFSet.omega ⊆ T := by
  sorry

end Halbeisen
