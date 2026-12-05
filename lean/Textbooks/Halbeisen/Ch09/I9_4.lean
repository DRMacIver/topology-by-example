/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.4: the bounding number is at most the reaping number

The item states that the bounding number `𝔟` is at most the reaping number `𝔯`. Both are glossary definitions of
type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of functions `ℕ → ℕ`, and
`reapingNumber` is the least cardinality of a reaping family of infinite subsets of the naturals. The statement is
about those two named objects and needs no hypothesis, since the glossary already supplies the witnesses that make
both minima meaningful.

The book's proof is not formalized here. It takes a reaping family of size below `𝔟`, bounds the increasing
enumerations of its members, and builds from a bound a set that no member of the family fails to split; it is left
to the proof stage. The item has a single claim, and no part of it is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.4. The bounding number `𝔟` is at most the reaping number `𝔯`. -/
theorem bounding_le_reaping : boundingNumber ≤ reapingNumber := by
  sorry

end Halbeisen
