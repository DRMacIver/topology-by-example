/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
public import TopologyByExample.Theorems.Condensed.LightComparison
public import TopologyByExample.Theorems.FinerHausdorffTopology
public import TopologyByExample.Theorems.SparseTwin046

/-!
# Condensation of spaces with a finer Hausdorff topology

Suppose a continuous bijection from a Hausdorff space to a T₁ space has compact preimages
of compact subsets. Compact Hausdorff probes lift along its inverse, so the map induces
isomorphisms on both sites. In particular the discrete copy of a Fortissimo space has
the same ordinary and light condensed sets as the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite

namespace TopologyByExample.CondensedTopology

universe u

section Comparison

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T2Space Y]
  (e : Y ≃ X) (he : Continuous e) (hc : ∀ K, IsCompact K → IsCompact (e ⁻¹' K))

/-- The comparison with a finer Hausdorff topology on compact Hausdorff tests. -/
def Ordinary.isoOfFinerHausdorff : Ordinary.obj Y ≅ Ordinary.obj X :=
  Ordinary.isoOfLift e he fun _ _ _ _ f ↦ FinerHausdorff.continuous_lift hc f.continuous

/-- The comparison with a finer Hausdorff topology on light profinite tests. -/
def Light.isoOfFinerHausdorff : (TopCat.of Y).toLightCondSet ≅ (TopCat.of X).toLightCondSet :=
  Light.isoOfLift e he fun _ f ↦ FinerHausdorff.continuous_lift hc f.continuous

end Comparison

variable (X : Type u) [TopologicalSpace X] [T1Space X] [AnticompactSpace X]

omit [T1Space X] in
/-- A compact subset of an anticompact space is compact in the discrete copy. -/
theorem isCompact_discrete_preimage (K : Set X) (hK : IsCompact K) :
    IsCompact (WithTopology.equiv X ⊥ ⁻¹' K) :=
  ((AnticompactSpace.finite_of_isCompact K hK).preimage
    (WithTopology.equiv X ⊥).injective.injOn).isCompact

/-- Compact Hausdorff probes into an anticompact T₁ space see the discrete topology. -/
def Ordinary.isoOfAnticompact : Ordinary.obj (WithDiscreteTopology X) ≅ Ordinary.obj X :=
  Ordinary.isoOfFinerHausdorff (WithTopology.equiv X ⊥) continuous_of_discreteTopology
    (isCompact_discrete_preimage X)

/-- Light profinite probes into an anticompact T₁ space see the discrete topology. -/
def Light.isoOfAnticompact :
    (TopCat.of (WithDiscreteTopology X)).toLightCondSet ≅ (TopCat.of X).toLightCondSet :=
  Light.isoOfFinerHausdorff (WithTopology.equiv X ⊥) continuous_of_discreteTopology
    (isCompact_discrete_preimage X)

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
    Light.fortissimoIso.hom.hom.app (op (LightProfinite.of PUnit.{1}))
      (ContinuousMap.const _ x) = ContinuousMap.const _ (WithTopology.equiv (Fortissimo ℝ) ⊥ x) :=
  rfl

end TopologyByExample.CondensedTopology
