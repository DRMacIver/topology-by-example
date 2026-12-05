/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.unbounded_vs_dominating: unbounded and dominating families

The remark compares the two kinds of family of functions `ω → ω` introduced in the chapter. An unbounded family
need not be dominating, because eventual domination is not a linear ordering; conversely, every dominating family
is unbounded. The first part is stated as an existence claim, since the item gives no particular witness. The
second part holds for an arbitrary family. Both use `IsUnboundedFamily` and `IsDominatingFamily` from the chapter
glossary, which in turn use the eventual strict domination `EventuallyLT`. No degenerate-case hypothesis is added,
and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.unbounded_vs_dominating. There is a family of functions `ω → ω` that is unbounded but not
dominating. -/
theorem exists_unbounded_family_not_dominating :
    ∃ B : Set (ℕ → ℕ), IsUnboundedFamily B ∧ ¬ IsDominatingFamily B := by
  sorry

/-- Halbeisen 9.S.unbounded_vs_dominating. Every dominating family of functions `ω → ω` is unbounded. -/
theorem isUnboundedFamily_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hD : IsDominatingFamily D) :
    IsUnboundedFamily D := by
  sorry

end Halbeisen
