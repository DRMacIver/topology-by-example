/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.2: the bounding number is at least `ω₁`

The item states that the first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. Here `ω₁` is
`Cardinal.aleph 1` and `𝔟` is the glossary definition `boundingNumber`, the least cardinality of an unbounded
family of functions `ω → ω`. The glossary proves that an unbounded family exists (`ω^ω` itself), so the minimum is
not a junk value and the inequality has its intended meaning. No degenerate-case hypothesis is added and no
hypothesis about the continuum is needed.

The item's proof shows that a countable family of functions is dominated by a single function, which makes the
family bounded; that argument belongs to the proof stage and is not stated as a separate claim. The item has no
other claim, and nothing in it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.2. The first uncountable cardinal `ω₁` is at most the bounding number `𝔟`. -/
theorem aleph_one_le_boundingNumber : Cardinal.aleph 1 ≤ boundingNumber := by
  sorry

end Halbeisen
