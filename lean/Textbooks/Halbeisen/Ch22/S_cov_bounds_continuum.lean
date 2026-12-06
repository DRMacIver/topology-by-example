/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.cov_bounds_continuum: bounds on the covering number of the meagre sets

The item bounds the covering number `cov(M)` of the meagre sets of the Baire space between `ω₁` and
the continuum `𝔠`. It has two claims, stated here as two theorems about the glossary's `covMeagre`
(Chapter 14's definition, used by Chapter 22 as `cov(M)`, with the bridge `covMeagre_eq_meagreSets`).
The lower bound rests on the fact that a countable union of meagre sets is meagre, which the book
treats as evident; the upper bound rests on covering the Baire space by the singletons, one for each
point. Both claims are in the book's form, and no hypothesis is added: the covering family of
singletons is nonempty, so the infimum defining `cov(M)` is not a junk value.

Claims listed as deferred: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at least `ω₁`. -/
theorem aleph_one_le_covMeagre : Cardinal.aleph 1 ≤ covMeagre := by
  sorry

/-- Halbeisen 22.S.cov_bounds_continuum. The covering number of the meagre sets is at most the
continuum. -/
theorem covMeagre_le_continuum : covMeagre ≤ Cardinal.continuum := by
  sorry

end Halbeisen
