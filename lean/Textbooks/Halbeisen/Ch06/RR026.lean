/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen, Related Result 26: a fixed-point lemma of Bourbaki

This file records the lemma stated in the Related Result, which is a fixed-point statement for partially
ordered sets that is related to the Kuratowski–Zorn Lemma but does not use the Axiom of Choice. It is a
single claim, stated as a proposition with no proof. The partial order is a `PartialOrder` on a type of
universe `u`, the poset is non-empty, and the assignment of upper bounds to chains is a total function on
all subsets: only its values on chains matter. Chains and upper bounds are the glossary's `IsStrictChain`
and `IsUpperBoundWrt`, which both require non-empty sets, as the book does. The inflationary map is an
arbitrary function `f` with `x ≤ f x` for every `x`, and the conclusion is the existence of a fixed point.

Two further claims of the Related Result are not stated here: that the lemma is provable in the weaker
set theory without choice, which is a claim about provability, and that choice yields the maximality
principle through this lemma, which is a claim about choice principles.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen, Related Result 26. Bourbaki's fixed-point lemma: if a non-empty partially ordered set has a
function assigning to each chain an upper bound of that chain, and an inflationary function, then the
inflationary function has a fixed point. -/
def RelatedResult.bourbaki_fixed_point : Prop :=
  ∀ (α : Type u) [PartialOrder α], Nonempty α →
    ∀ b : Set α → α, (∀ C : Set α, IsStrictChain (· < ·) C → IsUpperBoundWrt (· ≤ ·) C (b C)) →
      ∀ f : α → α, (∀ x : α, x ≤ f x) → ∃ p₀ : α, p₀ = f p₀

end Halbeisen
