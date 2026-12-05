/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.ch_implies_l_omega1: the continuum hypothesis gives `𝔩 = ω₁`

The item says that, assuming the continuum hypothesis, some subfamily of the Baire space of size `𝔠` has
`λ`-value `ω₁`, and that this gives `𝔩 = ω₁`. Both claims are stated with the glossary notions `lambdaF` (the book's `λ`),
`lCardinal` (the book's `𝔩`) and `CH`, and the hypothesis `CH` is taken explicitly. The second claim is stated as
its own theorem; the book introduces it with "hence".

No claim of the item is deferred. The construction in the book's argument is not formalized in this file; the
statements are proved later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 29.S.ch_implies_l_omega1. Under the continuum hypothesis there is a family of functions in
`ω^ω`, of cardinality `𝔠`, whose value `λ(F)` is `ω₁`. -/
theorem exists_family_lambdaF_eq_aleph_one_of_ch (hCH : CH) :
    ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = Cardinal.aleph 1 := by
  sorry

/-- Halbeisen 29.S.ch_implies_l_omega1 (the consequence stated with "hence"). Under the continuum
hypothesis, the cardinal `𝔩` equals `ω₁`. -/
theorem lCardinal_eq_aleph_one_of_ch (hCH : CH) : lCardinal = Cardinal.aleph 1 := by
  sorry

end Halbeisen
