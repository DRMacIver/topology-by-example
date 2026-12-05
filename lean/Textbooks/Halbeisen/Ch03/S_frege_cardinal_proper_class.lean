/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.frege_cardinal_proper_class: the Frege–Russell cardinal of a non-empty set is a proper class

The item observes that the Frege–Russell object of a set `M`, the class of all sets equinumerous with `M`,
is a proper class whenever `M` is non-empty. The formal statement says that, for a non-empty pure set `M`,
the class `{B | B is equinumerous with M}` is not a set, in the glossary sense `IsSetClass`. The non-emptiness
hypothesis is the book's own; for the empty set the class is a set, as the book excludes. The statement is
about the universe `ZFSet.{u}` and adds no hypothesis. The remark is not a deferred part of the item, and its
justification is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.frege_cardinal_proper_class. For every non-empty pure set `M`, the class of pure sets
equinumerous with `M` is not a set: no pure set has exactly those sets as its members. -/
theorem not_isSetClass_equinumerous_of_nonempty (M : ZFSet.{u}) (hM : M.Nonempty) :
    ¬ IsSetClass.{u} {B : ZFSet.{u} | ZFSet.Equinumerous B M} := by
  sorry

end Halbeisen
