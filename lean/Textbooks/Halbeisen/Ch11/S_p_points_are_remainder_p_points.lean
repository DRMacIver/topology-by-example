/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.p_points_are_remainder_p_points: the P-ultrafilters are the P-points of the space `βω ∖ ω`

The item says that the ultrafilters which the chapter calls P-points are exactly the P-points of the
topological space `βω ∖ ω` of Chapter 10. A point of that space is a free ultrafilter on `ω`, so the statement
compares the glossary predicate `IsPPointUltrafilter` on a free ultrafilter `U` with the glossary predicate
`IsPPointOfSpace` applied to the point `U` of `BetaOmegaRemainder`. The topology is the glossary instance on
`BetaOmegaRemainder`.

The hypothesis that `U` is free is not an addition: it is the book's standing convention for ultrafilters
(`IsFreeUltrafilter`, which `IsPPointUltrafilter` already contains), and it is needed to form the point of the
space. The statement is an equivalence, as the book's "are in fact" asserts.

The book's proof is omitted as obvious, so none is given here; the proof is pending in this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.p_points_are_remainder_p_points. For a free ultrafilter `U` on `ω`, `U` is a P-point in the
sense of the chapter exactly when the corresponding point of `βω ∖ ω` is a P-point of that topological space. -/
theorem isPPointUltrafilter_iff_isPPointOfSpace (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder) := by
  sorry

end Halbeisen
