/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch13

/-!
# Halbeisen 13.S.gx_is_group_exercise: the extended structure G[X] satisfies the group axioms

This file states the claim, left to the reader in the chapter, that the extended structure `G[X]` on
the set `ℚ⁺[X]` is a model of the axioms of group theory, with the operation `*` of `G[X]` and the
unit `plain 1` as the constant `e`. The glossary of the chapter deliberately gives `G[X]` no `Group`
instance, so the claim is stated directly as `IsGTModel (· * ·) (1 : PosRatX)`. Nothing in the
statement depends on a degenerate case, and no hypothesis is added.

The chapter's statement that `G[X]` also satisfies the sentence `1X * 1X = 2` and therefore the
sentence `∃x (x · x = 2)` is a separate claim, not part of this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 13.S.gx_is_group_exercise. The extended structure `G[X]`, with its operation `*` and
the unit `plain 1` interpreting the constant `e`, is a model of the three axioms of group theory. -/
theorem posRatX_isGTModel_mul : IsGTModel (· * ·) (1 : PosRatX) := by
  sorry

end Halbeisen
