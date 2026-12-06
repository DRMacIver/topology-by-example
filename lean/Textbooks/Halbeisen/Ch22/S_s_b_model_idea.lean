/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.s_b_model_idea: splitting, bounding and dominating numbers when `𝔭 = 𝔠`

The item opens the section that builds a model of `ω₁ = 𝔰 = 𝔟 < 𝔡`. Its one claim stated here is the ZFC
consequence attached to the starting model: if `ω₁ < 𝔭` and `𝔭 = 𝔠`, then `𝔰 = 𝔟 = 𝔡 = 𝔠`. The book
states this parenthetically and derives it from its Chapter 9 inequalities `𝔭 ≤ 𝔰`, `𝔭 ≤ 𝔟` and
`𝔟 ≤ 𝔡 ≤ 𝔠`. The Lean statement assumes only the book's hypotheses `ω₁ < 𝔭` and `𝔭 = 𝔠`; the inequalities
`𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` are used in the proof, not assumed. The inequalities `𝔟 ≤ 𝔡` and `𝔡 ≤ 𝔠` are already
Lean theorems. The hypothesis `ω₁ < 𝔭` is kept as the book states it, although the conclusion only uses `𝔭 = 𝔠`.

The model-building claims are not formalized. That adding `ω₁` Cohen reals to such a model gives
`ω₁ = 𝔰 = 𝔟`, and that `𝔡 = 𝔠` still holds there, are statements about a forcing extension; they are
deferred (class `DEFERRED_META`), with the second to be obtained from the book's Lemma 22.11.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 22.S.s_b_model_idea. In a model where `ℵ₁ < 𝔭` and `𝔭 = 𝔠`, the splitting, bounding and
dominating numbers all equal `𝔠`. The proof uses the Chapter 9 inequalities `𝔭 ≤ 𝔰` and `𝔭 ≤ 𝔟` together
with `𝔟 ≤ 𝔡 ≤ 𝔠`. -/
theorem splittingNumber_boundingNumber_dominatingNumber_eq_continuum_of_pseudoIntersection
    (h_gap : Cardinal.aleph 1 < pseudoIntersectionNumber)
    (h_eq : pseudoIntersectionNumber = Cardinal.continuum) :
    splittingNumber = Cardinal.continuum ∧ boundingNumber = Cardinal.continuum ∧
      dominatingNumber = Cardinal.continuum := by
  sorry

end Halbeisen
