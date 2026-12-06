/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.all_infinite_subsets_reaping: the infinite subsets of ω form a reaping family

The item says that the family of all infinite subsets of ω is a reaping family in the chapter's
monochromatic sense: every two-colouring of ω has a monochromatic member of the family. The statement
uses Chapter 1's `IsMonochromaticReapingFamily` with the family written out as the set of infinite
subsets of ℕ. Membership in that family is infiniteness, so the family's members are infinite as the
definition requires. The book proves nothing here (the item is an example, omitted as obvious), so the
proof stage needs only the infinite pigeonhole principle for a two-colouring.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.all_infinite_subsets_reaping. The family of all infinite subsets of ω is a reaping
family: for every two-colouring of ω some member of the family is monochromatic. -/
theorem all_infinite_subsets_isMonochromaticReapingFamily :
    IsMonochromaticReapingFamily {x : Set ℕ | x.Infinite} := by
  sorry

end Halbeisen
