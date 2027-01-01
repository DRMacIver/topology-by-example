/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
public import TopologyByExample.Operators.Kelleyfication

/-!
# Recovering the Kelleyfication from a condensed set

The counit on points identifies the realisation of a space's condensed set with its
Kelleyfication. Only the codomain of a test map is lifted to the next universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite

namespace TopologyByExample.CondensedTopology.Ordinary

universe u

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- The canonical map out of the Kelleyfication induces an ordinary condensed isomorphism. -/
def kelleyIso : obj (Kelleyfication X) ≅ obj X :=
  isoOfLift (Kelleyfication.equiv X) Kelleyfication.continuous_equiv fun _ _ _ _ f ↦
    Kelleyfication.continuous_iff.mpr f.continuous

/-- Evaluation at the one point gives a homeomorphism onto the Kelleyfication. -/
def recovery : condensedSetToTopCat.obj (obj X) ≃ₜ Kelleyfication X where
  toEquiv := (pointEquiv X).symm.trans (Kelleyfication.equiv X).symm
  continuous_toFun := by
    let f : condensedSetToTopCat.obj (obj X) ⟶ TopCat.of (ULift.{u + 1} X) :=
      CondensedSet.topCatAdjunctionCounit _
    exact (Kelleyfication.continuous_iff (X := X) (f := ULift.down ∘ f)).mpr
      (continuous_uliftDown.comp f.hom.continuous)
  continuous_invFun := by
    apply Kelleyfication.continuous_from_iff.mpr
    intro K _ _ _ f hf
    let g : C(K, condensedSetToTopCat.obj (obj X)) :=
      (CondensedSet.topCatAdjunctionUnit (obj X)).hom.app (op (CompHaus.of K))
        (sectionEquiv X (CompHaus.of K) ⟨f, hf⟩)
    exact g.continuous

/-- Recovery respects the original labelling of the points. -/
theorem recovery_point (x : X) : recovery X (point x) = (Kelleyfication.equiv X).symm x := rfl

/-- Two spaces have isomorphic ordinary condensed sets exactly when their Kelleyfications
are homeomorphic. -/
theorem nonempty_iso_iff :
    Nonempty (obj X ≅ obj Y) ↔ Nonempty (Kelleyfication X ≃ₜ Kelleyfication Y) := by
  constructor
  · rintro ⟨e⟩
    exact ⟨(recovery X).symm.trans
      ((TopCat.homeoOfIso (condensedSetToTopCat.mapIso e)).trans (recovery Y))⟩
  · rintro ⟨e⟩
    exact ⟨(kelleyIso X).symm ≪≫
      isoOfLift e.toEquiv e.continuous (fun _ _ _ _ f ↦ e.symm.continuous.comp f.continuous) ≪≫
      kelleyIso Y⟩

end TopologyByExample.CondensedTopology.Ordinary
