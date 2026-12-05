/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_not_measurable: the cones over the Hausdorff parts are not measurable

This item states that the cones `Ā`, `B̄`, `C̄` over the three parts `A`, `B`, `C` of the sphere minus its
fixed points cannot be Lebesgue measurable. The parts are the glossary's `hausdorffA`, `hausdorffB` and
`hausdorffC`, formed from a labelling `L` of the Cayley graph of `H` and a set `M` of representatives of
the non-fixed orbits; the cones are the glossary's `coneBar`, the unions of the radial segments from the
origin to the points of a set (the book's "line joining the origin with `x`" read as that segment, as the
glossary records). The claim is a single conjunction of three non-measurability statements, as in the book's sentence.

The claim uses only the four rules of the labelling (the glossary's `HausdorffLabelling`), through the
relations `B = ψ[A]`, `C = ψ⁻¹[A]` and `B ⊔ C = φ[A]` that those rules give. It does not use the
lightface convention of the book's figure, so the statement holds for every labelling obeying the four
rules, which is more general than the book's labelling (flagged as a convention; see `ch07.dropped.json`).

The book's proof compares the three measures of the cones; the proof is left to a later stage of this
formalization. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.hausdorff_not_measurable. Let `L` be a labelling of the Cayley graph of `H` obeying the
four rules, and `M` a set of representatives of the non-fixed orbits in the sphere. Then the cones over the
parts `A`, `B` and `C` of the partition of the sphere minus its fixed points are none of them Lebesgue
measurable. -/
theorem hausdorff_not_measurable (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    ¬ IsLebesgueMeasurable (coneBar (hausdorffA L M)) ∧
      ¬ IsLebesgueMeasurable (coneBar (hausdorffB L M)) ∧
      ¬ IsLebesgueMeasurable (coneBar (hausdorffC L M)) := by
  sorry

end Halbeisen
