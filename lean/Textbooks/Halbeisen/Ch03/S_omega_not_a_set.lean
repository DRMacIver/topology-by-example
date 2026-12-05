/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.omega_not_a_set: the class of ordinals is not a set

The item states that the class Ω of all ordinals is not a set. The formal statement says that the glossary
class `omegaClass`, whose members are the ordinals of the set-level vocabulary, is not the coercion of any
set; "is a set" is the glossary notion `IsSetClass`. Equivalently, no set has exactly the ordinals as its
members. The statement is about the universe `ZFSet.{u}` and carries no added hypothesis. The book's proof,
which goes through its Theorem 3.2 and Fact 3.1, is left to a later stage and is not part of this statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.omega_not_a_set. The class of all ordinals is not a set: no pure set has exactly the
ordinals as its members. -/
theorem not_isSetClass_omegaClass : ¬ IsSetClass.{u} omegaClass.{u} := by
  sorry

end Halbeisen
