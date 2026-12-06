/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.empty_inductive: the empty set is inductive

This item observes that the empty set is inductive in the sense of the book's definition of an inductive set,
which asks that the successor of every member be a member. The empty set has no members, so the requirement
holds vacuously. The formalization states the claim as a single theorem about `∅ : ZFSet.{u}`, using the
glossary predicate `ZFSet.IsInductive`. The book labels the claim obvious and gives no proof; the proof here
is the vacuous one: a member of the empty set would have to exist, and none does. The remark that the notion is only useful when some other inductive set exists is a
comment, not a claim, and is not formalized. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_inductive. The empty set of pure sets is inductive. -/
theorem empty_isInductive : ZFSet.IsInductive (∅ : ZFSet.{u}) := by
  intro y hy
  exact absurd hy (ZFSet.notMem_empty y)

end Halbeisen
