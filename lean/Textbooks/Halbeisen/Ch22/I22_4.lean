/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.4: the pseudo-intersection number is at most the covering number of the meagre sets

The item has one claim: the pseudo-intersection number `𝔭` is at most `cov(𝓜)`, the least number of
meagre subsets of the Baire space that cover it. The statement uses the glossary's `pseudoIntersectionNumber`
(Chapter 9) and `covMeagre` (Chapter 22, with the bridge `covMeagre_eq_meagreSets` to the book's form),
and it is stated as the book states it, with no hypothesis added. The item has no deferred parts. The
book's proof uses the Baire category theorem (Halbeisen 22.3) and the inequality `𝔭 ≤ 𝔟`; the proof is
not part of this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 22.4. The pseudo-intersection number is at most the covering number of the meagre
subsets of the Baire space. -/
theorem pseudoIntersectionNumber_le_covMeagre :
    pseudoIntersectionNumber ≤ covMeagre := by
  sorry

end Halbeisen
