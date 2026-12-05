/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_paradox_sphere: Hausdorff's paradoxical partition of the sphere

The item says that the unit sphere `S₂` splits into four parts `A`, `B`, `C`, `F` that are pairwise disjoint
and cover `S₂`, where `F` is countable, `A` is congruent to `B` and to `C`, and `A` is congruent to `B ⊔ C`.
In the Lean rendering the parts are the glossary objects `hausdorffA`, `hausdorffB` and `hausdorffC` built
from a labelling `L` of the Cayley graph of `H` and a set `M` of representatives of the non-fixed orbits, and
`F` is `hausdorffFixed`. The conjunction of these claims about given `L` and `M` is the local definition
`HausdorffParadoxPartition`. The first theorem states it for every labelling obeying the four rules of
`HausdorffLabelling` and every set of representatives; the book's argument uses only those rules. The second
theorem is the existential form: some labelling that also respects the lightface convention, and some set of
representatives, give the partition.

Claims of the item that are not formalized: none. The item has no deferred parts. The item's proof uses the
earlier items `7.S.hausdorff_fixed_countable` and `7.S.hausdorff_images`; the statement does not depend on
their files, and the proof stage will import them.

Degenerate-case and convention notes: no hypothesis is added beyond those of the glossary notions. The
lightface convention is a condition of the book's labelling, so the existential theorem requires
`HausdorffLightfaceRespected`; the universal theorem does not, because its argument does not use it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF: the claims of the item about the parts built from a labelling `L` and representatives `M`.
/-- Halbeisen 7.S.hausdorff_paradox_sphere. The four parts `A`, `B`, `C`, `F` of the sphere built from
`L` and `M` are pairwise disjoint and cover `S₂`, `F` is countable, and `A` is congruent to `B`, to `C`
and to `B ⊔ C`. new (a grouping of the claims of the item). -/
def HausdorffParadoxPartition (L : HGroup → Fin 3) (M : Set R3) : Prop :=
  Disjoint (hausdorffA L M) (hausdorffB L M) ∧ Disjoint (hausdorffA L M) (hausdorffC L M) ∧
    Disjoint (hausdorffB L M) (hausdorffC L M) ∧
    Disjoint (hausdorffA L M) hausdorffFixed ∧ Disjoint (hausdorffB L M) hausdorffFixed ∧
    Disjoint (hausdorffC L M) hausdorffFixed ∧
    Metric.sphere (0 : R3) 1 =
      hausdorffA L M ∪ hausdorffB L M ∪ hausdorffC L M ∪ hausdorffFixed ∧
    hausdorffFixed.Countable ∧
    IsCongruent (hausdorffA L M) (hausdorffB L M) ∧
    IsCongruent (hausdorffA L M) (hausdorffC L M) ∧
    IsCongruent (hausdorffA L M) (hausdorffB L M ∪ hausdorffC L M)

/-- Halbeisen 7.S.hausdorff_paradox_sphere. For every labelling of the Cayley graph of `H` obeying the four
labelling rules and every set of representatives of the non-fixed orbits in `S₂`, the parts `A`, `B`, `C`,
`F` form the partition claimed by the item. -/
theorem hausdorff_paradox_sphere_partition (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    HausdorffParadoxPartition L M := by
  sorry

/-- Halbeisen 7.S.hausdorff_paradox_sphere. The unit sphere can be partitioned as the item states: there are
a labelling of the Cayley graph of `H` respecting the lightface convention and a set of representatives
of the non-fixed orbits whose parts give the partition. -/
theorem hausdorff_paradox_sphere_exists :
    ∃ L : HGroup → Fin 3, ∃ M : Set R3, HausdorffLabelling L ∧ HausdorffLightfaceRespected L ∧
      IsHausdorffRepresentatives M ∧ HausdorffParadoxPartition L M := by
  sorry

end Halbeisen
