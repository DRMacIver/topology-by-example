/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.cohen_forcing_is_forcing_notion: the Cohen posets are forcing notions

The item concludes the discussion of the Cohen posets `C_κ`, the posets of finite partial functions
from `κ × ω` to `2`, by asserting that each of them is a forcing notion in the sense of the chapter
glossary: it has a least element, and every condition has two incompatible extensions. The statement
is made for every positive cardinal `κ`, the standing condition under which the book defines `C_κ`,
restored here from the dropped-conditions list of the glossary. The positivity hypothesis is also
what makes the second clause true, since `κ × ω` must be non-empty to provide a new point. The Lean
definition `CohenPoset κ` is the glossary's variant of `FnPoset`, and the theorem is stated about that
named poset.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-- Halbeisen 15.S.cohen_forcing_is_forcing_notion. For every positive cardinal `κ`, the Cohen
poset `C_κ` is a forcing notion: it has a least element, and every condition has two incompatible
extensions. -/
theorem cohenPoset_isForcingNotion (κ : Cardinal.{u}) (hκ : 0 < κ) :
    IsForcingNotion (CohenPoset κ) := by
  sorry

end Halbeisen
