/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.12: the partition number is the minimum of the splitting and bounding numbers

The item states that the partition number `𝔭𝔞𝔯` equals the minimum of the splitting number `𝔰`
and the bounding number `𝔟`. All three are the glossary's cardinal characteristics of Chapter 9
(`partitionNumber`, `splittingNumber`, `boundingNumber`), each the least cardinality of a family with
its property, so the claim is a single equality of `Cardinal.{0}` values. The statement is one theorem.

No degenerate-case hypothesis is added, and no claim of the item is deferred. The book's proof is not
formalized here beyond its statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.12. The partition number is the minimum of the splitting number and the bounding number. -/
theorem partitionNumber_eq_min_splittingNumber_boundingNumber :
    partitionNumber = min splittingNumber boundingNumber := by
  sorry

end Halbeisen
