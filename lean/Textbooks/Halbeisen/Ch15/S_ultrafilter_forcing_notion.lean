/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.ultrafilter_forcing_notion: the ultrafilter forcing is a forcing notion

The item introduces the poset `U` of infinite subsets of `ω`, ordered by `x ≤ y` when `y \ x` is finite,
and asserts two things about it: that it is a partially ordered set, and that it is a forcing notion in
the sense of the chapter glossary. The Lean object is the glossary's `UltrafilterForcing`, with the order
`UltrafilterForcing.instPreorder`, and both claims are stated about that named poset.

In the book's terminology (Chapter 14) a partially ordered set is a set with a reflexive and transitive
relation, antisymmetry not being required; this is Mathlib's `Preorder`. The order of `U` is indeed not
antisymmetric: two infinite sets that differ by a finite set lie below each other without being equal.
The first theorem states that the order is reflexive and transitive. The book names `ω` as the weakest
element of `U`; this is stated about the local definition `ultrafilterOmega`. The last theorem is the
forcing-notion clause, stated with the glossary's `IsForcingNotion`.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a preordered set: its
order is reflexive and transitive. -/
theorem ultrafilterForcing_le_refl_trans :
    (∀ x : UltrafilterForcing, x ≤ x) ∧
      ∀ x y z : UltrafilterForcing, x ≤ y → y ≤ z → x ≤ z := by
  sorry

/-- Halbeisen 15.S.ultrafilter_forcing_notion. Local definition: the condition `ω` of `U`, the infinite
set of all natural numbers. -/
def ultrafilterOmega : UltrafilterForcing :=
  (⟨Set.univ, Set.infinite_univ⟩ : {x : Set ℕ // x.Infinite})

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The book's weakest element of `U` is `ω`: the set `ω`
lies below every condition of `U`, so it is the smallest element. -/
theorem ultrafilterOmega_le (q : UltrafilterForcing) : ultrafilterOmega ≤ q := by
  sorry

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a forcing notion: it has a
least element, and every condition has two incompatible extensions. The least element is the local
definition `ultrafilterOmega`, and its existence is derived from `ultrafilterOmega_le`. -/
theorem ultrafilterForcing_isForcingNotion : IsForcingNotion UltrafilterForcing := by
  sorry

end Halbeisen
