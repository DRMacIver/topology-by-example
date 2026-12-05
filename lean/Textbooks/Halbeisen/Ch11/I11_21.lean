/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.21: pieces of non-isomorphic ultrafilters that are separated by a bijection

Item 11.21 says that, for two non-isomorphic ultrafilters `U` and `V` on `ω` and a bijection `f₀` of `ω`, every
`x₀ ∈ U` and `y₀ ∈ V` contain subsets `x₁ ∈ U` and `y₁ ∈ V` whose `f₀`-image of `y₁` is disjoint from `x₁`. The
ultrafilters are `Ultrafilter ℕ`, isomorphism is the glossary predicate `IsomorphicUltrafilters`, and the
bijection is `Function.Bijective f₀`. The statement is one theorem with no extra hypotheses; no degenerate case
needed a hypothesis. The item cites Fact 11.19 (the image of an ultrafilter is an ultrafilter) only in its proof,
which is built into the glossary type `imageUltrafilter`, so no Cited proposition is taken as a hypothesis. The
proof is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.21. If `U` and `V` are non-isomorphic ultrafilters on `ω` and `f₀` is a bijection of `ω`,
then any `x₀ ∈ U` and `y₀ ∈ V` contain sets `x₁ ∈ U` and `y₁ ∈ V` with `f₀[y₁] ∩ x₁ = ∅`. -/
theorem exists_subsets_image_disjoint_of_not_isomorphicUltrafilters
    (U V : Ultrafilter ℕ) (hUV : ¬ IsomorphicUltrafilters U V)
    (f₀ : ℕ → ℕ) (hf₀ : Function.Bijective f₀)
    (x₀ : Set ℕ) (hx₀ : x₀ ∈ U) (y₀ : Set ℕ) (hy₀ : y₀ ∈ V) :
    ∃ x₁ y₁ : Set ℕ, x₁ ⊆ x₀ ∧ y₁ ⊆ y₀ ∧ x₁ ∈ U ∧ y₁ ∈ V ∧ (f₀ '' y₁) ∩ x₁ = ∅ := by
  sorry

end Halbeisen
