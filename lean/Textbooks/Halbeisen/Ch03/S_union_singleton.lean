/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.union_singleton: the union of a singleton is its member

The item observes that for any set `x` the union of the singleton `{x}` is `x` itself. Here sets are the members
of `ZFSet.{u}`, and the union of a set of sets is `ZFSet.sUnion`, so the claim is the equation
`⋃₀ {x} = x`, stated for every pure set `x`. The item is a single claim with no deferred parts, and the
statement is the Mathlib lemma `ZFSet.sUnion_singleton` written in the book's form.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.S.union_singleton. For every pure set `x`, the union of the one-element set `{x}` is `x`. -/
theorem union_singleton_eq_self (x : ZFSet.{u}) :
    ZFSet.sUnion ({x} : ZFSet.{u}) = x := by
  -- The members of the union are the members of the members of `{x}`, and the only member of `{x}` is `x`.
  -- Mathlib has this as a single lemma, which is used directly.
  exact ZFSet.sUnion_singleton

end Halbeisen
