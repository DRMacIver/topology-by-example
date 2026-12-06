/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 19.S.p_eq_c_when_c_eq_omega1: the pseudo-intersection number under the continuum hypothesis

The item observes that the pseudo-intersection number `𝔭` equals the continuum `𝔠` in every model in which
`𝔠 = ω₁`. The reason is that `ω₁` is at most `𝔭` (Theorem 9.0) and `𝔭` is at most `𝔠`, so the two bounds
meet. The statement is therefore the single claim: under the continuum hypothesis, `𝔭 = 𝔠`. The continuum
hypothesis is the glossary's `CH`, which is the statement `ℵ₁ = 𝔠` in the same form as the book's hypothesis.
The numbers are the glossary's `pseudoIntersectionNumber` and `Cardinal.continuum`, both at universe `0`. The
claim quantifies over the ambient universe of Lean's theory, so "in every model" is expressed by the hypothesis
alone. No degenerate-case hypothesis is added.

The justification uses the bound `ℵ₁ ≤ 𝔭`, formalised as `aleph_one_le_pseudoIntersectionNumber` in the item file
for Theorem 9.0; that bound is not a hypothesis of the statement and the proof stage may import it. The second
sentence of the item, that these models are not the ones of interest, is a comment and is not formalised. The
item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 19.S.p_eq_c_when_c_eq_omega1. If the continuum hypothesis holds, then the pseudo-intersection
number `𝔭` equals the continuum `𝔠`. -/
theorem pseudoIntersectionNumber_eq_continuum_of_ch (hCH : CH) :
    pseudoIntersectionNumber = Cardinal.continuum := by
  sorry

end Halbeisen
