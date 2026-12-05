/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.not_four_pieces: the solid ball is not four-piece equidecomposable with two copies of itself

The item says that the decomposition of the solid unit ball into five pieces (7.S.robinson_two_balls) cannot
be improved to four: the solid unit ball `B₁` is not equidecomposable with `B₁ ⊔ B₁` using at most four
pieces. The Lean statement uses the glossary's `Metric.closedBall (0 : R3) 1` for `B₁`, the glossary's
`EquidecomposableWith 4` for "at most four pieces", and quantifies over every set `D` that is a disjoint
union of two congruent copies of `B₁` (`IsTwoDisjointCopies`), as the glossary prescribes for `B₁ ⊔ B₁`.
Congruence is the glossary's `IsCongruent`, which uses rotations and translations only. The book's argument
is phrased with all distance-preserving maps, which would also give the stronger version in which reflections
are allowed; that version is not stated here, since the book's definition of congruence is the one above.
The optimality remark in the book is a comment on the five-piece item and is not a separate claim here. The
item's proof is not given yet.

No degenerate-case hypothesis is needed, no labelling is involved (so the lightface convention does not
apply), and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.not_four_pieces. The solid unit ball is not equidecomposable, using at most four pieces,
with any figure consisting of two disjoint congruent copies of itself. new (the statement of the item,
rendered through the glossary's `EquidecomposableWith` and `IsTwoDisjointCopies`). -/
theorem closedBall_not_equidecomposableWith_four_two_copies :
    ∀ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D →
      ¬ EquidecomposableWith 4 (Metric.closedBall (0 : R3) 1) D := by
  sorry

end Halbeisen
