/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.1: the Hales–Jewett theorem

The item states that for positive numbers `n` and `r` there is a positive `l` such that every `r`-colouring of the
functions from `l` to `n` admits a non-empty set `s` of coordinates and an assignment `g` off `s` for which the
functions agreeing with `g` off `s` and constant on `s` form a monochromatic set. The Lean statement uses the
glossary predicate `IsHalesJewettBound`, which carries exactly this clause, and records the positivity of `l`
explicitly. The book's proof is given later in the chapter (Theorem 12.2), so the statement is proved there. The
remark that the least such `l` is written `HJ(n, r)`, with its example, is not part of this item and is not
formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.1. For positive `n` and `r` there is a positive `l` with the Hales–Jewett property for `n`
and `r`. -/
theorem exists_positive_hales_jewett_bound (n r : ℕ) (hn : 0 < n) (hr : 0 < r) :
    ∃ l : ℕ, 0 < l ∧ IsHalesJewettBound n r l := by
  sorry

end Halbeisen
