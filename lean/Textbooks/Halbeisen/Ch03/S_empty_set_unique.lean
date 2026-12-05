/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.empty_set_unique: any two sets without members are equal

This item says that the empty set, whose existence the Axiom of Empty Set postulates, is unique, and that
the Axiom of Extensionality already gives this. The formalization states the uniqueness as a claim about
two arbitrary sets of `ZFSet.{u}` that have no members: they are equal. The Axiom of Extensionality is not
taken as a hypothesis; its content holds in `ZFSet` by the glossary theorem `ZFAx.extensionality_holds`,
and the proof uses Mathlib's extensionality for `ZFSet` (`ZFSet.ext`). The existence part is not restated here.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.empty_set_unique. Any two sets of `ZFSet.{u}` that have no members are equal. -/
theorem empty_set_unique (x y : ZFSet.{u}) (hx : ∀ z : ZFSet.{u}, z ∉ x) (hy : ∀ z : ZFSet.{u}, z ∉ y) :
    x = y := by
  -- Extensionality: two sets with the same members are equal. Neither set has a member, so for every `z`
  -- both sides of the membership equivalence are false.
  refine ZFSet.ext fun z => ⟨fun h => (hx z h).elim, fun h => (hy z h).elim⟩

end Halbeisen
