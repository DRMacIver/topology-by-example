/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.6: images of sets under class functions

The item says that for a class function `F` and a set `A`, the collection of all values `F x` with
`x` a member of `A` is itself a set. Class functions are total maps `ZFSet.{u} → ZFSet.{u}` (glossary
convention, R18), and the claim is stated on pure sets for every such map and every set. The book's
proof obtains a set containing the image by Replacement and then cuts it down by Separation; the
statement here is the image-is-a-set form, with the existence of the set `B` whose members are exactly
the values. The proof is left to the proof stage and is not given in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.6. For every class function `F` and every set `A`, there is a set whose members are
exactly the values `F x` for `x` a member of `A`. -/
theorem image_of_set_under_classFunction_is_set (F : ZFSet.{u} → ZFSet.{u}) (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, ∀ y : ZFSet.{u}, y ∈ B ↔ ∃ x ∈ A, F x = y := by
  sorry

end Halbeisen
