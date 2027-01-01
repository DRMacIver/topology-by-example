/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
public import TopologyByExample.Theorems.Condensed.LightComparison
public import TopologyByExample.Theorems.MarkedCoarseningTests

/-!
# Condensation of marked metrizable spaces

The identity from a metrizable space to its marked coarsening induces an isomorphism
on each site.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory TopologicalSpace

namespace TopologyByExample.CondensedTopology

open MarkedCoarsening

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] (A : Set X)

/-- The ordinary condensed set of a metrizable space is unchanged by marking any subset. -/
def Ordinary.markedIso : Ordinary.obj X ≅ Ordinary.obj (MarkedCoarsening A) :=
  Ordinary.isoOfLift (of A) continuous_of fun _ _ _ _ f ↦
    (MarkedCoarsening.continuous_iff (A := A) ((of A).symm ∘ f)).mp f.continuous

/-- The light condensed set of a metrizable space is unchanged by marking any subset. -/
def Light.markedIso :
    (TopCat.of X).toLightCondSet ≅ (TopCat.of (MarkedCoarsening A)).toLightCondSet :=
  Light.isoOfLift (of A) continuous_of fun _ f ↦
    (MarkedCoarsening.continuous_iff (A := A) ((of A).symm ∘ f)).mp f.continuous

/-- On points, the ordinary comparison is the marking bijection. -/
theorem Ordinary.markedIso_hom_point (x : X) :
    (Ordinary.markedIso A).hom.hom.app _ (Ordinary.point x) = Ordinary.point (of A x) :=
  rfl

/-- On points, the light comparison is the marking bijection. -/
theorem Light.markedIso_hom_point (x : X) :
    (Light.markedIso A).hom.hom.app _ (Light.point x) = Light.point (of A x) :=
  rfl

end TopologyByExample.CondensedTopology
