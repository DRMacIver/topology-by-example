/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.empty_subset_of_every_set: the empty pure set lies inside each pure set

For every pure set `x`, the empty set is a subset of `x`. The sets are `ZFSet.{u}`, the subset relation is the
one of the chapter glossary (`⊆` on `ZFSet`), and the empty set is the `∅` of `ZFSet`, which the Axiom of Empty
Set makes unique. The book gives this only as a remark, with no proof; the statement is the remark itself, with
no extra hypothesis, as the claim holds for every pure set.

The item is set level (the claim is about which sets are subsets of which), and it is a thin restatement of a
fact the glossary already covers: a subset of `x` is a set all of whose members are members of `x`, and the
empty set has no members.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_subset_of_every_set. The empty pure set is a subset of every pure set. -/
theorem empty_subset_of_every_set : ∀ x : ZFSet.{u}, (∅ : ZFSet.{u}) ⊆ x := by
  intro x
  exact ZFSet.empty_subset x

end Halbeisen
