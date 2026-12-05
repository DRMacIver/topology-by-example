/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.24: injectivity on a member of an ultrafilter

The item says that for an ultrafilter `U` on `ω` and a function `f : ω → ω`, if the image `f(U)` is
Rudin–Keisler isomorphic to `U`, then some member of `U` is a set on which `f` is one-to-one. The
ultrafilter is an arbitrary `Ultrafilter ℕ`, with no freeness assumed, as the book states it. The
relation `≡_RK` is the glossary predicate `IsomorphicUltrafilters`, and the restriction `f|x` being one-to-one
is `Set.InjOn f x`. The book's proof relies on Lemma 11.22, which is not a claim of this item and is not
restated here; the proof is pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.24. For every ultrafilter `U` on `ω` and every function `f : ω → ω`, if `f(U)` is
Rudin–Keisler isomorphic to `U`, then some member `x` of `U` is a set on which `f` is injective. -/
theorem exists_mem_injOn_of_isomorphic_image (U : Ultrafilter ℕ) (f : ℕ → ℕ)
    (h : IsomorphicUltrafilters U (imageUltrafilter f U)) :
    ∃ x : Set ℕ, x ∈ U ∧ Set.InjOn f x := by
  sorry

end Halbeisen
