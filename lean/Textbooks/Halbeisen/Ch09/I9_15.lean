/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.15: the shattering number is at most the partition number

The item states that the shattering number `𝔥` is at most the partition number `𝔭𝔞𝔯`. Both are the
glossary's cardinal characteristics of Chapter 9 (`shatteringNumber`, `partitionNumber`), each the least
cardinality of a family with its property, so the claim is a single inequality of `Cardinal.{0}` values.
The statement is one theorem.

The shattering families of the glossary are built from mad families, as the book requires, and the
partition families are built from almost homogeneity with the infinite-set clause, so no restriction of
a notion is needed. The book's proof uses its Lemma 9.14 and the defining property of a shattering family;
it is not formalized here beyond the statement.

Flag for the reviewer (no hypothesis added): both values are `sInf` in the glossary, so the inequality
reads with the junk value `0` if no shattering family were to exist. The book establishes the existence
of shattering families in the chapter, and the glossary does not prove it here, so no existence hypothesis
is assumed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.15. The shattering number is at most the partition number. -/
theorem shatteringNumber_le_partitionNumber :
    shatteringNumber ≤ partitionNumber := by
  sorry

end Halbeisen
