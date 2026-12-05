/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.free_family_intersections: free families closed under finite intersections

The item says that a free family is closed under finite intersections exactly when it is an ultrafilter on
`[ω]^ω`. The free family is the glossary predicate `IsFreeFamily`, and "ultrafilter on `[ω]^ω`" is the glossary
predicate `IsUltrafilterOnInfSubsets`, which asks that the family be the family of members of a free ultrafilter.
"Closed under finite intersections" is read literally: the intersection of the members of every finite subfamily
of `E` lies in `E`. The empty subfamily gives `ω`, so the condition includes `ω ∈ E`. The item is a single
equivalence, stated for a free family `E`; no deferred parts are formalized, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.free_family_intersections. For a free family `E` of subsets of `ω`, the family is closed
under finite intersections exactly when it is an ultrafilter on `[ω]^ω`. -/
theorem free_family_closed_under_finite_inter_iff_ultrafilter {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    (∀ s : Finset (Set ℕ), (↑s : Set (Set ℕ)) ⊆ E → ⋂₀ (↑s : Set (Set ℕ)) ∈ E) ↔
      IsUltrafilterOnInfSubsets E := by
  sorry

end Halbeisen
