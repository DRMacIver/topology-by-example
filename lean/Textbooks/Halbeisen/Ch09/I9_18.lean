/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.18: the pseudo-intersection number is at most the shattering number

The item is a single inequality between two cardinal characteristics of the glossary: the pseudo-intersection
number `𝔭` (`pseudoIntersectionNumber`) and the shattering number `𝔥` (`shatteringNumber`). Both are least
cardinalities of families of the kinds named in the glossary, so the statement is the bare comparison of the two
glossary definitions and needs no hypotheses.

The book's proof passes through the refining shattering family of Proposition 9.17, which is not restated here;
it is left to the proof stage. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.18. The pseudo-intersection number is at most the shattering number. -/
theorem pseudoIntersectionNumber_le_shatteringNumber :
    pseudoIntersectionNumber ≤ shatteringNumber := by
  sorry

end Halbeisen
