/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cardinals_proper_class: the cardinals form a proper class

The item states that the cardinals, like the ordinals, form a proper class and not a set. The formal statement
says that the glossary class `cardinalClass`, whose members are the pure sets that are cardinals in the set-level
sense (von Neumann ordinals with initial rank), is not the coercion of any set; "is a set" is the glossary notion
`IsSetClass`. Equivalently, no pure set has exactly the cardinals as its members. The statement is about the
universe `ZFSet.{u}` and carries no added hypothesis. The book's justification is not stated here as a separate
claim, and its proof is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinals_proper_class. The class of all cardinals is not a set: no pure set has exactly the
cardinals as its members. -/
theorem not_isSetClass_cardinalClass : ¬ IsSetClass.{u} ZFSet.cardinalClass.{u} := by
  sorry

end Halbeisen
