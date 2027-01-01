/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Light.TopCatAdjunction
public import TopologyByExample.Theorems.Condensed.LightSequence
public import TopologyByExample.Operators.Sequentialisation

/-!
# Recovery of the sequentialisation from a light condensed set

Realizing the light condensed set of a space recovers its sequentialisation. The identifying
homeomorphism acts on points by the counit. Its inverse is continuous because the adjunction
unit lifts the probes that detect sequential continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open CategoryTheory Opposite

namespace TopologyByExample.CondensedTopology.Light

universe u
attribute [local instance] LightCondSet.underlyingTopologicalSpace

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- The continuous identity from the sequentialisation induces a light condensed isomorphism. -/
noncomputable def sequentialIso :
    (TopCat.of (Sequentialisation X)).toLightCondSet ≅ (TopCat.of X).toLightCondSet :=
  isoOfLift (Sequentialisation.equiv X) Sequentialisation.continuous_equiv
    fun _ f ↦ Sequentialisation.continuous_iff.mpr f.continuous

/-- The inverse of the light adjunction counit preserves convergence to every specified limit. -/
theorem seqContinuous_counit_symm :
    SeqContinuous (LightCondSet.topCatAdjunctionCounitEquiv (TopCat.of X)).symm := by
  refine (seqContinuous_iff.{u, u} _).mpr fun K f ↦ ?_
  let g : C(K, (TopCat.of X).toLightCondSet.toTopCat) :=
    (LightCondSet.topCatAdjunctionUnit (TopCat.of X).toLightCondSet).hom.app (op K) f
  exact g.continuous

/-- Realization of the light condensed set of a space recovers its sequentialisation. -/
noncomputable def recovery :
    (TopCat.of X).toLightCondSet.toTopCat ≃ₜ Sequentialisation X :=
  Sequentialisation.homeoOfLifts (LightCondSet.topCatAdjunctionCounitEquiv (TopCat.of X))
    (LightCondSet.topCatAdjunctionCounit (TopCat.of X)).hom.continuous
    (seqContinuous_counit_symm X)

/-- The canonical identification of points is evaluation on the one-point space. -/
theorem recovery_apply (x : (TopCat.of X).toLightCondSet.toTopCat) :
    Sequentialisation.equiv X (recovery X x) =
      LightCondSet.topCatAdjunctionCounit (TopCat.of X) x :=
  rfl

/-- Two spaces give isomorphic light condensed sets exactly when their sequentialisations
are homeomorphic. -/
theorem nonempty_iso_iff :
    Nonempty ((TopCat.of X).toLightCondSet ≅ (TopCat.of Y).toLightCondSet) ↔
      Nonempty (Sequentialisation X ≃ₜ Sequentialisation Y) := by
  constructor
  · rintro ⟨i⟩
    exact ⟨((recovery X).symm.trans (TopCat.homeoOfIso
      (lightCondSetToTopCat.mapIso i))).trans (recovery Y)⟩
  · rintro ⟨e⟩
    let i : TopCat.of (Sequentialisation X) ≅ TopCat.of (Sequentialisation Y) :=
      TopCat.isoOfHomeo e
    exact ⟨(sequentialIso X).symm ≪≫ topCatToLightCondSet.mapIso i ≪≫ sequentialIso Y⟩

end TopologyByExample.CondensedTopology.Light
