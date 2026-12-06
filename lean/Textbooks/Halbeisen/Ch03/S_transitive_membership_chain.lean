/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.transitive_membership_chain: membership inside a transitive set

The item observes that a transitive set is closed under passing to members of its members: if `x` is
transitive, `y` is a member of `x` and `z` is a member of `y`, then `z` is a member of `x`. The Lean statement
uses the glossary's transitive set, which is Mathlib's `ZFSet.IsTransitive`, and quantifies over arbitrary
pure sets of the set-level universe `ZFSet.{u}`. The item is a one-line consequence of the definition of
transitivity: every element of a transitive set is a subset of it, so a member of a member is a member.

No degenerate case is ignored, and no hypothesis is added or removed. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.transitive_membership_chain. If `x` is transitive, `y ∈ x` and `z ∈ y`, then `z ∈ x`. -/
theorem transitive_membership_chain {x y z : ZFSet.{u}} (hx : x.IsTransitive) (hyx : y ∈ x) (hzy : z ∈ y) :
    z ∈ x :=
  hx y hyx hzy

end Halbeisen
