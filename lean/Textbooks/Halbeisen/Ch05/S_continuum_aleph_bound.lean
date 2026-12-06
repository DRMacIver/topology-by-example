/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.continuum_aleph_bound: the continuum bounds the first uncountable aleph from above

The item is a remark in the discussion of `2^ℵ₀` and `ℵ₁`. It records that `ℵ₀` lies strictly below the continuum
and strictly below `ℵ₁`, and that if the continuum is an aleph then `ℵ₁` is at most the continuum. Each of these
becomes one theorem below, stated with the glossary notions `IsAleph` (Chapter 3) and the continuum
`Cardinal.continuum` at universe `0`. The aleph hypothesis of the last claim is the book's and is kept, although
the conclusion holds without it. Nothing is added to the book's statement, and no degenerate case is excluded.

The item's proof is omitted in the book as obvious. Each claim is proved here from Mathlib's facts about `ℵ₀`, `ℵ₁`
and the continuum, which are the same bounds the remark invokes.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.continuum_aleph_bound. The countably infinite cardinal lies strictly below the continuum,
which is the cardinality of the power set of the naturals. -/
theorem aleph0_lt_continuum_of_bound : Cardinal.aleph0.{0} < Cardinal.continuum.{0} :=
  Cardinal.aleph0_lt_continuum

/-- Halbeisen 5.S.continuum_aleph_bound. The countably infinite cardinal lies strictly below the first
uncountable aleph. -/
theorem aleph0_lt_aleph_one_of_bound : Cardinal.aleph0.{0} < Cardinal.aleph.{0} 1 :=
  Cardinal.aleph0_lt_aleph_one

/-- Halbeisen 5.S.continuum_aleph_bound. If the continuum is an aleph, then the first uncountable aleph is at
most the continuum. The aleph hypothesis is the book's; the conclusion does not use it. -/
theorem aleph_one_le_continuum_of_isAleph (h : IsAleph Cardinal.continuum.{0}) :
    Cardinal.aleph.{0} 1 ≤ Cardinal.continuum.{0} := by
  exact (fun _ => Cardinal.aleph_one_le_continuum) h

end Halbeisen
