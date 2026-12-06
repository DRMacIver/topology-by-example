/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ma_reaping_cardinality: reaping families under CH and under Martin's Axiom

This unnumbered item of Chapter 1 records two consequences of the set-theoretic hypotheses, stated in the text just
after the argument that a reaping family is never countable: under the Continuum Hypothesis, and under Martin's
Axiom, every reaping family of subsets of `ω` has cardinality `𝔠`. The reaping families are the chapter's
monochromatic notion `IsMonochromaticReapingFamily` (not the splitting notion of Chapter 9), and `CH` and `MA` are
the glossary propositions. Both statements are about an arbitrary family of subsets of `ω`, so no extra condition
is added. The Martin's Axiom claim is proved in the book from a result of Chapter 14, so its proof is deferred to
that stage; it is not taken as a hypothesis.

Deferred parts: none. No hypothesis is added beyond those of the book, and no reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 1.S.ma_reaping_cardinality. Under the Continuum Hypothesis, every reaping family of subsets of `ω`
has cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ch (hCH : CH) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 1.S.ma_reaping_cardinality. Under Martin's Axiom, every reaping family of subsets of `ω` has
cardinality `𝔠`. -/
theorem reaping_family_cardinality_of_ma (hMA : MA) (R : Set (Set ℕ))
    (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum.{0} := by
  sorry

end Halbeisen
