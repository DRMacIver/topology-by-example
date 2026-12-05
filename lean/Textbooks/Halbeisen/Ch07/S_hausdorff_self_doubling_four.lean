/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_self_doubling_four: the sphere minus its fixed points is four-piece equidecomposable with two copies of itself

The item is an exercise: the three congruences `A ≅ B`, `A ≅ C` and `A ≅ B ⊔ C` between the parts of the
Hausdorff partition of `S₂ \ F` are taken as the premise, and the claim is that they yield a decomposition of
`S₂ \ F` into four pieces that is also a decomposition of a figure `(S₂ \ F) ⊔ (S₂ \ F)`. The parts `A`, `B`, `C`
are the glossary sets `hausdorffA`, `hausdorffB`, `hausdorffC` for a labelling `L` satisfying the four rules of
`HausdorffLabelling` and a set `M` of representatives; the lightface convention is not used by this argument, so it
is not assumed. The book's figure `(S₂ \ F) ⊔ (S₂ \ F)` is indefinite, so the claim is that some two-copy figure `D`
is four-piece equidecomposable with `S₂ \ F`. The local definition `doubledCopy` gives one such figure (the second copy
is a translate of the first by a vector of length three), and the second theorem records that it is a figure of the
required kind. The book also states that the partition
`S₂ = A ⊔ B ⊔ C ⊔ F` and the displayed equations `B = ψ[A]`, `C = ψ⁻¹[A]`, `B ⊔ C = φ[A]` hold; those are not
formalized here, and the exercise is not claimed as proved yet. No item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 7.S.hausdorff_self_doubling_four. A fixed translation vector of length three, used to place a
second copy of a figure away from the first. -/
def translateVec : R3 := WithLp.toLp 2 ![3, 0, 0]

/-- Halbeisen 7.S.hausdorff_self_doubling_four. The figure `X ⊔ X` built from `X`: the set `X` together with
its translate by `translateVec`. -/
def doubledCopy (X : Set R3) : Set R3 :=
  X ∪ (fun x => x + translateVec) '' X

/-- Halbeisen 7.S.hausdorff_self_doubling_four. The translate of the sphere minus its fixed points, together
with that set itself, is a figure made of two disjoint congruent copies of `S₂ \ F`. This gives a witness for the
two-copy figure in the claim below; it is not a claim of the book. -/
theorem isTwoDisjointCopies_doubledCopy_sphere_diff_fixed :
    IsTwoDisjointCopies (Metric.sphere (0 : R3) 1 \ hausdorffFixed)
      (doubledCopy (Metric.sphere (0 : R3) 1 \ hausdorffFixed)) := by
  sorry

/-- Halbeisen 7.S.hausdorff_self_doubling_four. Assume that the parts `A`, `B`, `C` of the Hausdorff partition
of `S₂ \ F` satisfy `A ≅ B`, `A ≅ C` and `A ≅ B ⊔ C`. Then there is a figure `D` made of two disjoint copies of
`S₂ \ F` such that `S₂ \ F` is four-piece equidecomposable with `D`. -/
theorem hausdorff_self_doubling_four (L : HGroup → Fin 3) (M : Set R3)
    (hL : HausdorffLabelling L) (hM : IsHausdorffRepresentatives M)
    (hAB : IsCongruent (hausdorffA L M) (hausdorffB L M))
    (hAC : IsCongruent (hausdorffA L M) (hausdorffC L M))
    (hABC : IsCongruent (hausdorffA L M) (hausdorffB L M ∪ hausdorffC L M)) :
    ∃ D : Set R3, IsTwoDisjointCopies (Metric.sphere (0 : R3) 1 \ hausdorffFixed) D ∧
      EquidecomposableWith 4 (Metric.sphere (0 : R3) 1 \ hausdorffFixed) D := by
  sorry

end Halbeisen
