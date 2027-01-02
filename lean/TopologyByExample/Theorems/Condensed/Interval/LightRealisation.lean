/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Condensed.Light.TopCatAdjunction
public import TopologyByExample.Theorems.Condensed.LightComparison
public import TopologyByExample.Theorems.Condensed.Interval.LightMorphisms
public import TopologyByExample.Theorems.Condensed.Interval.Realisation

/-!
# Light realisation of compactologies on the interval

Every nonempty stage is a quotient of Cantor space. Thus light probes already recover
the usual interval topology when the stages generate it. The light adjunction unit then
detects precisely the full compactology among these examples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory LightCondSet Opposite Set Topology unitInterval

namespace TopologyByExample.CondensedTopology

namespace Light

universe u

/-- Light condensation inverts the counit, since every light profinite probe lifts. -/
theorem isIso_map_counit (X : TopCat.{u}) :
    IsIso (topCatToLightCondSet.map (topCatAdjunction.counit.app X)) := by
  apply (isIso_iff (topCatAdjunction.counit.app X).hom).mpr
  intro K
  refine ⟨fun f g h ↦ ContinuousMap.ext fun k ↦
    (topCatAdjunctionCounit_bijective X).1 (DFunLike.congr_fun h k), fun f ↦ ?_⟩
  exact ⟨(topCatAdjunctionUnit X.toLightCondSet).hom.app (op K) f, rfl⟩

/-- A light condensed set is induced by a space exactly when its unit is invertible. -/
theorem isIso_unit_iff_mem_essImage (S : LightCondSet.{u}) :
    IsIso (topCatAdjunction.unit.app S) ↔ topCatToLightCondSet.essImage S := by
  constructor
  · intro h
    exact ⟨_, ⟨(asIso (topCatAdjunction.unit.app S)).symm⟩⟩
  · rintro ⟨X, ⟨e⟩⟩
    have := isIso_map_counit X
    exact (NatTrans.isIso_app_iff_of_iso topCatAdjunction.unit e).mp
      (isIso_of_comp_hom_eq_id _ (topCatAdjunction.right_triangle_components X))

end Light

namespace Interval

namespace Compactology
attribute [local instance] LightCondSet.underlyingTopologicalSpace

variable (F : Compactology)

/-- Light realisation recovers the interval whenever the stages induce the usual topology.
Continuity on a stage is tested after a quotient from Cantor space. -/
def lightRealization (hF : IsCoherentWith F.stages) : F.light.toTopCat ≃ₜ I where
  toEquiv := F.lightPoint.symm
  continuous_toFun := by
    let f : F.light.toTopCat ⟶ TopCat.of I :=
      lightCondSetToTopCat.map F.lightInclusion ≫ topCatAdjunctionCounit _
    exact f.hom.continuous
  continuous_invFun := by
    refine hF.continuous_iff.mpr fun s hs ↦ ?_
    rw [continuousOn_iff_continuous_domRestrict]
    rcases isEmpty_or_nonempty s with hem | hne
    · exact continuous_of_discreteTopology
    have : CompactSpace s := isCompact_iff_compactSpace.mp (F.compact hs)
    obtain ⟨q, hq, hsQ⟩ := exists_nat_bool_continuous_surjective_of_compact s
    let K := LightProfinite.of (ℕ → Bool)
    let a : F.light.obj.obj (op K) :=
      ⟨Subtype.val ∘ q, continuous_subtypeVal.comp hq, s, hs, fun _ ⟨x, hx⟩ ↦ hx ▸ (q x).property⟩
    let g : C(K, F.light.toTopCat) := (topCatAdjunctionUnit F.light).hom.app (op K) a
    exact (IsQuotientMap.of_surjective_continuous hsQ hq).continuous_iff.mpr g.continuous

/-- For compactologies inducing the interval topology, light condensation of a space
is possible exactly for the full compactology. -/
theorem light_mem_essImage_iff (hF : IsCoherentWith F.stages) :
    topCatToLightCondSet.essImage F.light ↔ F = allCompacts := by
  constructor
  · intro h
    have := (Light.isIso_unit_iff_mem_essImage _).mpr h
    let e : F.light.toTopCat ≅ TopCat.of I := TopCat.isoOfHomeo (F.lightRealization hF)
    exact eq_allCompacts_of_iso (isoOfLightIso
      (asIso (topCatAdjunction.unit.app F.light) ≪≫ topCatToLightCondSet.mapIso e ≪≫
        (asIso allCompacts.lightInclusion).symm))
  · rintro rfl
    exact ⟨_, ⟨(asIso allCompacts.lightInclusion).symm⟩⟩

end Compactology

/-- The countable compactology gives a light condensed set outside the image of spaces. -/
theorem countable_light_not_mem_essImage :
    ¬topCatToLightCondSet.essImage countableCompacts.light := by
  rw [Compactology.light_mem_essImage_iff _ isCoherentWith_countableCompacts,
    ← Compactology.mem_essImage_iff isCoherentWith_countableCompacts]
  exact countable_not_mem_essImage

/-- The nowhere dense compactology gives a light condensed set outside the image of spaces. -/
theorem nowhereDense_light_not_mem_essImage :
    ¬topCatToLightCondSet.essImage nowhereDenseCompacts.light := by
  rw [Compactology.light_mem_essImage_iff _ isCoherentWith_nowhereDenseCompacts,
    ← Compactology.mem_essImage_iff isCoherentWith_nowhereDenseCompacts]
  exact nowhereDense_not_mem_essImage

end Interval

end TopologyByExample.CondensedTopology
