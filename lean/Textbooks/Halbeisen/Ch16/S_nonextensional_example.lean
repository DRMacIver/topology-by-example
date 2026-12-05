/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.S.nonextensional_example: a set model that is not extensional

The item gives a small set model `M = (M, ∈)` that fails extensionality. Its underlying set is
`M = {∅, {{∅}}}`, the glossary object `Halbeisen.nonextensionalExample`. Two facts are stated: the
model satisfies the formula `∀z (z ∈ ∅ ↔ z ∈ {{∅}})`, because no member of `M` lies in `{{∅}}`, while
`∅` and `{{∅}}` are different sets, so the model does not satisfy `∅ = {{∅}}`. Together they say that
the model is not extensional, which the file also states directly. The Lean rendering of satisfaction
in the model is the restriction of the quantifiers to `M` with the genuine equality and membership of
sets; the glossary's `IsExtensionalSetModel` is the notion of extensionality for set models.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 16.S.nonextensional_example. The model `M = {∅, {{∅}}}` satisfies the formula
`∀z (z ∈ ∅ ↔ z ∈ {{∅}})`: every member `z` of `M` lies outside `{{∅}}`, and `∅` has no members. -/
theorem nonextensionalExample_forall_mem_iff_empty_singleton :
    ∀ z ∈ nonextensionalExample.{u}, (z ∈ (∅ : ZFSet.{u}) ↔ z ∈ ({{∅}} : ZFSet.{u})) := by
  sorry

/-- Halbeisen 16.S.nonextensional_example. The model `M = {∅, {{∅}}}` does not satisfy `∅ = {{∅}}`:
the two sets are different, since `{{∅}}` has a member and `∅` does not. -/
theorem nonextensionalExample_empty_ne_singleton :
    (∅ : ZFSet.{u}) ≠ ({{∅}} : ZFSet.{u}) := by
  sorry

/-- Halbeisen 16.S.nonextensional_example. The set model `M = {∅, {{∅}}}` is not extensional: the two
members `∅` and `{{∅}}` of `M` have the same members in `M`, but they are different sets. -/
theorem nonextensionalExample_not_isExtensionalSetModel :
    ¬ IsExtensionalSetModel nonextensionalExample.{u} := by
  sorry

end Halbeisen
