/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.robinson_chi_word_nontrivial: the alternating words in χ and φ are not the identity

The item states that, for every `k ≥ 1` and all non-zero integer exponents `p₁, …, p_k`, the word
`χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)` differs from the identity. The book derives this from its
earlier displayed claim about reduced words, which it marks `(∗)`; the derivation is not formalized here,
and the conclusion is stated without any extra hypothesis. The word is written with the glossary's
`robinsonChi` and `hausdorffPhi`, and the identity is `1`. The notion `robinsonChi` is the glossary's
rotation `ψφψ`. The claim is stated for the explicit word built from a list of exponents indexed by
`Fin k`, so the case `k = 0` is excluded by the hypothesis `1 ≤ k` as in the book. No Cited, Related Result
or Unproved proposition is used, and the proof is not formalized in this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF

/-- Halbeisen 7.S.robinson_chi_word_nontrivial. The word `χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)`
for exponents `p : Fin k → ℤ`, written as the product of the powers of `χ` interleaved with copies of
`φ`. new (a name for the word displayed in the item). -/
noncomputable def robinsonChiPhiWord {k : ℕ} (p : Fin k → ℤ) : SO3 :=
  ((List.ofFn fun i : Fin k => robinsonChi ^ p i).intersperse hausdorffPhi).prod

/-- Halbeisen 7.S.robinson_chi_word_nontrivial. For every `k ≥ 1` and all non-zero integers
`p₁, …, p_k`, the word `χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` is not the identity of `SO(3)`. new (a restatement
of the displayed claim, with the book's identity written as `1`). -/
theorem robinson_chi_word_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ i, p i ≠ 0) :
    robinsonChiPhiWord p ≠ 1 := by
  sorry

end Halbeisen
