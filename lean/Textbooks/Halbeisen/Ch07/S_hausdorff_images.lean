/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_images: the parts of the sphere and their rotated images

Fix a labelling of the Cayley graph of `H` and a set `M` of representatives of the non-fixed orbits
in the sphere `S₂`. The labelled parts `A`, `B`, `C` of `S₂ \ F` together with the fixed set `F` form
a disjoint decomposition of `S₂`, and the parts are related by rotations: `B` is the image of `A`
under `ψ`, `C` is the image of `A` under `ψ⁻¹`, and `B ∪ C` is the image of `A` under `φ`. Each
claim uses the four labelling rules of `HausdorffLabelling` only. The lightface clause of the book's
figure is not assumed, because none of these arguments needs it; the statements therefore hold for
every labelling that obeys the four rules, and in particular for the book's labelling. The
representatives `M` are the book's, with `IsHausdorffRepresentatives M`. No claim of the item is left
unformalized.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 7.S.hausdorff_images. For a labelling `L` of the Cayley graph of `H` and a set `M` of
representatives, the sphere `S₂` is the disjoint union of the parts `A`, `B`, `C` and the fixed set
`F`. -/
theorem hausdorff_sphere_disjoint_union (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    Disjoint (hausdorffA L M) (hausdorffB L M) ∧ Disjoint (hausdorffA L M) (hausdorffC L M) ∧
      Disjoint (hausdorffB L M) (hausdorffC L M) ∧
      Disjoint (hausdorffA L M) hausdorffFixed ∧ Disjoint (hausdorffB L M) hausdorffFixed ∧
      Disjoint (hausdorffC L M) hausdorffFixed ∧
      Metric.sphere (0 : R3) 1 =
        hausdorffA L M ∪ hausdorffB L M ∪ hausdorffC L M ∪ hausdorffFixed := by
  sorry

/-- Halbeisen 7.S.hausdorff_images. The part `B` is the image of the part `A` under the rotation `ψ`. -/
theorem hausdorff_B_eq_psi_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    hausdorffB L M = rotate hausdorffPsi '' hausdorffA L M := by
  sorry

/-- Halbeisen 7.S.hausdorff_images. The part `C` is the image of the part `A` under the inverse
rotation `ψ⁻¹`. -/
theorem hausdorff_C_eq_psi_inv_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    hausdorffC L M = rotate hausdorffPsi⁻¹ '' hausdorffA L M := by
  sorry

/-- Halbeisen 7.S.hausdorff_images. The disjoint union of the parts `B` and `C` is the image of the
part `A` under the rotation `φ`. -/
theorem hausdorff_B_union_C_eq_phi_image (L : HGroup → Fin 3) (hL : HausdorffLabelling L)
    (M : Set R3) (hM : IsHausdorffRepresentatives M) :
    Disjoint (hausdorffB L M) (hausdorffC L M) ∧
      hausdorffB L M ∪ hausdorffC L M = rotate hausdorffPhi '' hausdorffA L M := by
  sorry

end Halbeisen
