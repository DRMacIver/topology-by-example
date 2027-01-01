/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.FinerHausdorff
public import TopologyByExample.Theorems.SparseTwin046

/-!
# The discrete copy of Fortissimo

Every compact subset of Fortissimo is finite. Both ordinary and light condensation
therefore identify this space with its discrete copy by the original labelling of points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CondensedTopology

/-- Ordinary condensation of the Fortissimo space on the reals, compared with its discrete copy. -/
def Ordinary.fortissimoIso :
    Ordinary.obj (WithDiscreteTopology (Fortissimo ℝ)) ≅ Ordinary.obj (Fortissimo ℝ) :=
  Ordinary.isoOfAnticompact _

/-- Light condensation of the Fortissimo space on the reals, compared with its discrete copy. -/
def Light.fortissimoIso :
    (TopCat.of (WithDiscreteTopology (Fortissimo ℝ))).toLightCondSet ≅
      (TopCat.of (Fortissimo ℝ)).toLightCondSet :=
  Light.isoOfAnticompact _

/-- The ordinary comparison leaves the points of Fortissimo unchanged. -/
theorem Ordinary.fortissimoIso_hom_point (x : WithDiscreteTopology (Fortissimo ℝ)) :
    Ordinary.fortissimoIso.hom.hom.app _ (Ordinary.point x) =
      Ordinary.point (WithTopology.equiv (Fortissimo ℝ) ⊥ x) :=
  rfl

/-- The light comparison leaves the points of Fortissimo unchanged. -/
theorem Light.fortissimoIso_hom_point (x : WithDiscreteTopology (Fortissimo ℝ)) :
    Light.fortissimoIso.hom.hom.app _ (Light.point x) =
      Light.point (WithTopology.equiv (Fortissimo ℝ) ⊥ x) :=
  rfl

end TopologyByExample.CondensedTopology
