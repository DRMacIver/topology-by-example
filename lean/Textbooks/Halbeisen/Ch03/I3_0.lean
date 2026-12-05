/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.0: a non-empty ordinal has the empty set as a member

Every ordinal, as a pure set, is either the empty set or has the empty set among its members. The ordinal is
a set of the set-level vocabulary of the chapter glossary, so the statement lives on `ZFSet.{u}` and uses
`ZFSet.IsOrdinal` for "ordinal" and Lean membership for `∈`. The statement is the book's claim as written: no
degenerate-case hypothesis is needed and none is added. The book's remark is a fact about the membership
structure of one set, so it is set level and not a claim about Mathlib's `Ordinal`. Nothing is omitted: the
item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 3.0. An ordinal is either the empty set or contains the empty set as a member. -/
theorem eq_empty_or_empty_mem_of_isOrdinal (α : ZFSet.{u}) (hα : α.IsOrdinal) :
    α = ∅ ∨ ∅ ∈ α := by
  sorry

end Halbeisen
