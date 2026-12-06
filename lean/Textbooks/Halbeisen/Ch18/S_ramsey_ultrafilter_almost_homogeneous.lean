/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous: Ramsey ultrafilters give almost homogeneous sets

The item observes that, if a Ramsey ultrafilter `U` exists, then an infinite set `H ⊆ ω` almost contained in every
member of `U` is almost homogeneous for every colouring of the finite subsets of `ω`. The reason is that each
colouring has a homogeneous member of `U`, and an infinite set almost contained in that member is almost
homogeneous. The file states this implication in two forms:

* a core step, for colourings with an arbitrary colour type, that an infinite set almost contained in a
  homogeneous set is almost homogeneous;
* the main form, where `U` is a Ramsey ultrafilter in the glossary sense of Chapter 11 and the conclusion is stated
  for every size `n` and every positive number `r` of colours, as the book's argument asserts; the passage from the
  defining property (two-colourings of pairs) to all sizes and colour counts is part of the proof, not a
  hypothesis.

Not formalized: the forcing claim that the existence of such an infinite set can be forced over a model with a Ramsey
ultrafilter (class DEFERRED_META). The item has no other deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous. Core step: when a set `x` is homogeneous for a colouring
`π` of the `n`-element subsets of `ω`, and an infinite set `H` is almost contained in `x`, the set `H` is also
almost homogeneous for `π`. Stated for an arbitrary colour type, which is more general than the book's `r` colours. -/
theorem isAlmostHomogeneous_of_almostSubset_isHomogeneous {κ : Type*} (π : Finset ℕ → κ) (n : ℕ)
    {x H : Set ℕ} (hx : IsHomogeneous π n x) (hH : H ∈ infSubsets (Set.univ : Set ℕ))
    (hsub : AlmostSubset H x) : IsAlmostHomogeneous π n H := by
  sorry

/-- Halbeisen 18.S.ramsey_ultrafilter_almost_homogeneous. Let `U` be a Ramsey ultrafilter on `ω`, in the glossary
sense. If an infinite set `H` is almost contained in every member of `U`, then `H` is almost homogeneous for every
colouring with `r` colours of the `n`-element subsets of `ω`, for every size `n` and every positive number `r` of
colours. -/
theorem ramsey_ultrafilter_almost_homogeneous (U : Ultrafilter ℕ) (hU : IsRamseyUltrafilter U)
    {H : Set ℕ} (hH : H ∈ infSubsets (Set.univ : Set ℕ)) (hsub : ∀ x ∈ U, AlmostSubset H x)
    (n r : ℕ) (hr : 0 < r) (π : Finset ℕ → Fin r) : IsAlmostHomogeneous π n H := by
  sorry

end Halbeisen
