/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.dual_ellentuck_intersection: finite intersections of dual Ellentuck neighbourhoods

The book states without proof that intersecting finitely many dual Ellentuck neighbourhoods gives either the
empty set or again such a neighbourhood. The statement takes finitely many standing pairs `(S i, X i)`, indexed by
`Fin n`, and asserts that the intersection of the neighbourhoods `(S i, X i)^ω`, taken inside the space `(ω)^ω`,
is empty or equal to the neighbourhood `(S', X')^ω` of some standing pair `(S', X')`. The existence of the pair
`(S', X')` is an existential claim, since the book names no such pair. Each neighbourhood is required to come from
a standing pair through `IsDualEllentuckPair`, which restores the standing assumptions dropped by the glossary's
`dualEllentuckNbhd`.

The intersection is taken in `DualEllentuckSpace`, the space `(ω)^ω`, so that for an empty family it is the whole
space, which is itself the neighbourhood of the empty partition and the partition into singletons. The claim is
left unproved here, as the book leaves it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 12.S.dual_ellentuck_intersection. For standing pairs `(S i, X i)` with `i < n`, the intersection in
`(ω)^ω` of the dual Ellentuck neighbourhoods `(S i, X i)^ω` is empty, or it is the dual Ellentuck neighbourhood
`(S', X')^ω` of some standing pair `(S', X')`. -/
theorem iInter_dualEllentuckSet_empty_or_nbhd {n : ℕ} {S X : Fin n → Set (Set ℕ)}
    (hSX : ∀ i, IsDualEllentuckPair (S i) (X i)) :
    (⋂ i, dualEllentuckSet (S i) (X i)) = ∅ ∨
      ∃ S' X' : Set (Set ℕ), IsDualEllentuckPair S' X' ∧
        ⋂ i, dualEllentuckSet (S i) (X i) = dualEllentuckSet S' X' := by
  sorry

end Halbeisen
