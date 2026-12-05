/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.6: the bounding number is at most the almost disjoint number

The item states that the bounding number `𝔟` is at most the almost disjoint number `𝔞`. Both are glossary
definitions of type `Cardinal.{0}`: `boundingNumber` is the least cardinality of an unbounded family of
functions `ℕ → ℕ`, and `almostDisjointNumber` is the least cardinality of a mad family of infinite subsets of
the naturals. The statement is therefore about those two named objects and needs no extra hypothesis.

The mad families of the book are infinite; this is built into the glossary predicate `IsMADFamily`, so no
restoration is needed. The book's proof, which builds an unbounded family of size `|𝒜|` from a mad family `𝒜`,
is not formalized here and is left to the proof stage.

The item has a single claim, and no part of it is deferred.

Flag for the proof stage: the glossary does not yet prove that a mad family exists. The inequality holds in
ZFC, where mad families exist by a Zorn's lemma argument, but in the Lean statement `almostDisjointNumber` is
the junk value `0` if no mad family exists. The proof must supply a mad family, as the book's proof does
when it starts from one.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.6. The bounding number `𝔟` is at most the almost disjoint number `𝔞`. -/
theorem boundingNumber_le_almostDisjointNumber : boundingNumber ≤ almostDisjointNumber := by
  sorry

end Halbeisen
