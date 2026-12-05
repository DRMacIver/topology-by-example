/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.11: the larger of the reaping and dominating numbers is at most the homogeneity number

The item states that the maximum of the reaping number `𝔯` and the dominating number `𝔡` is at most the
homogeneity number `𝔥𝔬𝔪`. All three are the glossary's least-cardinality definitions (`reapingNumber`,
`dominatingNumber`, `homogeneityNumber`), so the statement is a single inequality between `Cardinal.{0}`
values. The homogeneity number's glossary definition already requires its witnessing families to lie in
`[ω]^ω`, which is the book's restriction, so no condition is restored by hand here. The book proves the two
inequalities separately; the item is stated as the single bound with `max`, and the proof is not formalized
here beyond its statement.

No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.11. The maximum of the reaping number and the dominating number is at most the homogeneity
number. -/
theorem max_reapingNumber_dominatingNumber_le_homogeneityNumber :
    max reapingNumber dominatingNumber ≤ homogeneityNumber := by
  sorry

end Halbeisen
