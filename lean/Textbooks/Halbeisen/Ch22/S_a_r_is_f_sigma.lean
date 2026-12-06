/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.a_r_is_f_sigma: the sets `A_r` are `F_σ`, and every `F_σ` set is coded

This item observes that each set `A_r` coded by a real `r` is a countable union of closed sets, hence an
`F_σ` set of the Baire space, and conversely that every `F_σ` set is encoded by some real. The
statements use the glossary's `aSet` (for `A_r`), `IsFSigma`, `fSigmaSet` and `IsCodeOfFSigma`, all
relative to the two fixed bijections `h₁ : ℕ ≃ List ℕ` and `h₂ : ℕ × ℕ ≃ ℕ` of the coding.

The converse direction is formalized in two readings, both stated. The first says that some real `r`
satisfies `A = A_r`. The second says that for a representation `s` of `A` as `⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`,
some real is a code of `s`; this is the book's notion of a code of an `F_σ` set, which belongs to the
representation rather than to the set alone. The item's remark is read as covering both.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.a_r_is_f_sigma. For every real `r`, the set `A_r` is an `F_σ` set of the Baire space,
being a countable union of closed sets. -/
theorem aSet_isFSigma (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsFSigma (aSet h₁ h₂ r) := by
  sorry

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set of the Baire space is `A_r` for some real `r`
(reading: the set is encoded by a real in the sense of `A_r`). -/
theorem isFSigma_eq_aSet (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    ∃ r : ℕ → ℕ, A = aSet h₁ h₂ r := by
  sorry

/-- Halbeisen 22.S.a_r_is_f_sigma. Every `F_σ` set `A` of the Baire space has a representation
`A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`, and for every such representation `s` some real `r` is a code of it,
that is, `η_r(n,m) = s(n,m)` for all `n` and `m`. -/
theorem isFSigma_has_code (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) {A : Set (ℕ → ℕ)} (hA : IsFSigma A) :
    (∃ s : ℕ → ℕ → List ℕ, A = fSigmaSet s) ∧
      ∀ s : ℕ → ℕ → List ℕ, A = fSigmaSet s → ∃ r : ℕ → ℕ, IsCodeOfFSigma h₁ h₂ s r := by
  sorry

end Halbeisen
