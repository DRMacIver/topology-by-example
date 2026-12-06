/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.RR065

/-!
# Halbeisen, Related Result 66: the independence number and the homogeneity number

This file records the claims of the Related Result that compares the independence number `𝔦` with the
homogeneity number `𝔥𝔬𝔪`. The bounds `max{𝔯, 𝔡} ≤ 𝔥𝔬𝔪` and `max{𝔯, 𝔡} ≤ 𝔦` are recalled from earlier
results of the chapter, and the Lean states them as claims without proof. The identity
`𝔥𝔬𝔪 = max{𝔯_σ, 𝔡}` is a cited result of Blass. The σ-reaping number `𝔯_σ` is taken from the local
definitions of Related Result 65, which is imported. The cofinality of the meagre ideal, which the book
defines in a later Related Result, is a local definition here, read on the reals `ℝ`. The
bound `max{𝔯, cof(𝓜)} ≤ 𝔦` is stated in that reading. The claim that `𝔥𝔬𝔪 < 𝔦` is consistent with ZFC,
the models in which `𝔡 = 𝔯_σ = ω₁` and `cof(𝓜) = 𝔠` hold, and the open question whether `𝔦 < 𝔥𝔬𝔪` is
consistent are not stated: the first two are consistency and model constructions, and the last is an
open problem. The implication that `𝔦 < 𝔥𝔬𝔪` would give `𝔯 < 𝔯_σ` is stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 66 (local notion). The cofinality of the meagre ideal `𝓜 ⊆ P(ℝ)`: the
least cardinality of a family of meagre subsets of `ℝ` such that every meagre subset of `ℝ` lies in some
member of the family. The book defines this notion in Related Result 161, for ideals on the reals, so the
reading on `ℝ` (with Mathlib's `IsMeagre`) is the book's. No glossary defines `cof(𝓜)`, so it stays local.
Chapter 22's glossary takes the meagre ideal on the Baire space `ℕ → ℕ` instead (`meagreSets`); the cofinality
of that ideal is the same cardinal, by the standard correspondence between the meagre ideals of the two spaces,
but the two definitions are different statements in Lean. -/
noncomputable def meagreCofinality : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set ℝ), (∀ c ∈ C, IsMeagre c) ∧
    (∀ m : Set ℝ, IsMeagre m → ∃ c ∈ C, m ⊆ c) ∧ #C = κ}

/-- Halbeisen, Related Result 66. The maximum of the reaping number and the dominating number is at most the
homogeneity number. This is recalled from an earlier theorem of the chapter. -/
def RelatedResult.max_reaping_dominating_le_homogeneity : Prop :=
  max reapingNumber dominatingNumber ≤ homogeneityNumber

/-- Halbeisen, Related Result 66. The maximum of the reaping number and the dominating number is at most the
independence number. This is recalled from an earlier theorem of the chapter. -/
def RelatedResult.max_reaping_dominating_le_independence : Prop :=
  max reapingNumber dominatingNumber ≤ independenceNumber

/-- Halbeisen, Related Result 66 (cited from Blass). The homogeneity number equals the maximum of the
σ-reaping number and the dominating number. The book cites Blass for this identity and does not prove it. -/
def RelatedResult.homogeneity_eq_max_sigmaReaping_dominating : Prop :=
  homogeneityNumber = max sigmaReapingNumber dominatingNumber

/-- Halbeisen, Related Result 66. Whenever the reaping number equals the σ-reaping number, the homogeneity
number is at most the independence number. In the book this is stated for every model of set theory, so the
Lean statement is the corresponding implication. -/
def RelatedResult.homogeneity_le_independence_of_reaping_eq_sigmaReaping : Prop :=
  reapingNumber = sigmaReapingNumber → homogeneityNumber ≤ independenceNumber

/-- Halbeisen, Related Result 66 (cited from Balcar, Hernández-Hernández and Hrušák). The maximum of the
reaping number and the cofinality of the meagre ideal is at most the independence number. -/
def RelatedResult.max_reaping_meagreCofinality_le_independence : Prop :=
  max reapingNumber meagreCofinality ≤ independenceNumber

/-- Halbeisen, Related Result 66. If the independence number is strictly below the homogeneity number, then
the reaping number is strictly below the σ-reaping number. The book states this implication as a
consequence of the bounds above; whether the hypothesis is consistent is an open question, which is not
stated here. -/
def RelatedResult.reaping_lt_sigmaReaping_of_independence_lt_homogeneity : Prop :=
  independenceNumber < homogeneityNumber → reapingNumber < sigmaReapingNumber

end Halbeisen
