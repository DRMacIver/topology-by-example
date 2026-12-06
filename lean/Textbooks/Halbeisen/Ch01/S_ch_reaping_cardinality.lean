/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ch_reaping_cardinality: reaping families under the Continuum Hypothesis

Under the Continuum Hypothesis, every monochromatic reaping family (Chapter 1's notion, with infinite members)
has cardinality `𝔠`. The book derives this from its observation that a reaping family is never countable,
together with the form of the Continuum Hypothesis that every subset of the reals is countable or of
cardinality `𝔠`; the Lean statement takes the Continuum Hypothesis in the glossary form `ℵ₁ = 𝔠` and
the proof is still to come. The companion sentence of the book, which concludes the same for Martin's Axiom,
is a separate item (1.S.ma_reaping_cardinality, which depends on Chapter 14) and is not formalized here.
The book's Chapter 1 proof that reaping families are uncountable is not restated; it is an earlier item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 1.S.ch_reaping_cardinality. Assuming the Continuum Hypothesis, every monochromatic reaping
family of infinite subsets of `ω` has cardinality `𝔠`. -/
theorem reaping_family_card_of_ch (hCH : CH) {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum := by
  sorry

end Halbeisen
