/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFreeCrossModel
import TopologyByExample.Theorems.FiniteT0

/-!
# Two copies of the finite homology three-sphere joined at a maximal point

The two coordinate axes through a pair of maximal points form an open wedge.
The finite wedge theorem gives asphericity and the positive homology groups
split as the direct sums of those of the two copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.DoubleRim

open FinitePoset FinitePoset.HigmanAspherical CWComplexes

/-- A nonempty finite poset contains a maximal element. -/
theorem exists_maximal : ∃ p : FreeRim.unionSpace, IsMax p := by
  obtain ⟨x⟩ := FreeRim.pathConnected.nonempty
  obtain ⟨p, _, hp⟩ := Finite.exists_le_maximal (p := fun _ ↦ True) (a := x) trivial
  exact ⟨p, fun _ h ↦ hp.2 trivial h⟩

/-- The chosen maximal point of the strip union. -/
def point : FreeRim.unionSpace := exists_maximal.choose

/-- The two coordinate axes through the pair of chosen points. -/
abbrev Model : Type := ↥(PerfectWedge.axes point point)

namespace Model

instance : T0Space Model := t0Space_of_isUpperSet

private def left : Set Model := {z | z.val.2 = point}

private def right : Set Model := {z | z.val.1 = point}

private def centre : Model := ⟨(point, point), Or.inl rfl⟩

private theorem wedge : Wedge.IsOpenWedge left right centre := by
  have hp : IsOpen ({point} : Set ↥FreeRim.unionSpace) :=
    (FiniteT0.isOpen_singleton_iff_isMax point).mpr exists_maximal.choose_spec
  refine ⟨hp.preimage continuous_subtypeVal.snd, hp.preimage continuous_subtypeVal.fst,
    eq_univ_of_forall fun z ↦ z.property, ?_⟩
  ext z
  exact ⟨fun h ↦ Subtype.ext (Prod.ext h.2 h.1), fun h ↦
    (show z = centre from h).symm ▸ (show centre ∈ left ∩ right from ⟨rfl, rfl⟩)⟩

private def first : left ≃ₜ ↥FreeRim.unionSpace where
  toFun z := z.val.val.1
  invFun x := ⟨⟨(x, point), Or.inl rfl⟩, rfl⟩
  left_inv z := Subtype.ext (Subtype.ext (Prod.ext rfl (Eq.symm z.property)))
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).fst
  continuous_invFun := ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _

private def second : right ≃ₜ ↥FreeRim.unionSpace where
  toFun z := z.val.val.2
  invFun y := ⟨⟨(point, y), Or.inr rfl⟩, rfl⟩
  left_inv z := Subtype.ext (Subtype.ext (Prod.ext (Eq.symm z.property) rfl))
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).snd
  continuous_invFun := ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _

/-- The axes are path connected and share the chosen point. -/
theorem pathConnected : PathConnectedSpace Model := by
  have := FreeRim.pathConnected
  have hl : IsPathConnected left := isPathConnected_iff_pathConnectedSpace.mpr
    (first.symm.surjective.pathConnectedSpace first.symm.continuous)
  have hr : IsPathConnected right := isPathConnected_iff_pathConnectedSpace.mpr
    (second.symm.surjective.pathConnectedSpace second.symm.continuous)
  exact pathConnectedSpace_iff_univ.mpr
    (wedge.union_eq ▸ hl.union hr ⟨centre, wedge.mem_inter⟩)

/-- An open wedge of these two finite aspherical spaces is aspherical. -/
theorem asph : AsphericalSpace Model := by
  have := pathConnected
  exact wedge.asphericalSpace_iff_finite.mpr
    ⟨(asphericalSpace_iff_of_homotopyEquiv first.toHomotopyEquiv).mpr FreeRim.asph,
     (asphericalSpace_iff_of_homotopyEquiv second.toHomotopyEquiv).mpr FreeRim.asph⟩

/-- In every positive degree the two axes contribute independently to homology. -/
theorem groups (R : Type) [CommRing R] (n : ℕ) :
    Nonempty (SingularHomology R Model (n + 1) ≃ₗ[R]
      SingularHomology R ↥FreeRim.unionSpace (n + 1) ×
        SingularHomology R ↥FreeRim.unionSpace (n + 1)) :=
  ⟨PerfectWedge.split wedge first second R n⟩

end Model

end TopologyByExample.DoubleRim
