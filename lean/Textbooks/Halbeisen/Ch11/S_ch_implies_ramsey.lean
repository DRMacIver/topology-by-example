/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ch_implies_ramsey: Ramsey ultrafilters under CH or under p = c

The item remarks that under the continuum hypothesis, or more generally when the pseudo-intersection number
equals the continuum, a Ramsey ultrafilter on `ω` can be constructed easily. The continuum hypothesis is the
book's example and the equality `𝔭 = 𝔠` the weaker assumption, so each is stated as its own theorem. Both
use the glossary notions `CH`, `pseudoIntersectionNumber` and `IsRamseyUltrafilter`; the existence claim is
the conclusion of each theorem. The book's argument goes through Proposition 11.8 (later in the book) together
with the inequality `ω₁ ≤ 𝔭` from Chapter 9, so the proofs are deferred until that item is available; the
statements themselves need no further result.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ch_implies_ramsey. Under the continuum hypothesis, there is a Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

/-- Halbeisen 11.S.ch_implies_ramsey. If the pseudo-intersection number equals the continuum, then there is a
Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum :
    pseudoIntersectionNumber = Cardinal.continuum.{0} → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

end Halbeisen
