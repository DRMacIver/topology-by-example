/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Category.LightProfinite.Sequence
public import TopologyByExample.Theorems.Condensed.Interval.Sheaf
public import TopologyByExample.Theorems.Condensed.LightRestriction

/-!
# Restricting interval compactologies to the light site

The restriction has a small model with admissible functions as sections. All three
compactologies on the interval give the same sections on countable light profinite spaces,
in particular on the convergent-sequence space.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite Function Set unitInterval

namespace TopologyByExample.CondensedTopology.Interval.Compactology

variable (F : Compactology)

/-- The presheaf of admissible functions on light profinite spaces. -/
def lightProbes : LightProfinite.{0}ᵒᵖ ⥤ Type where
  obj K := {f : K.unop → I // F.Admissible f}
  map i := ↾fun f ↦ ⟨f.val ∘ i.unop, f.property.1.comp i.unop.hom.hom.continuous, _,
    (F.admissible_iff.mp f.property).2, range_comp_subset_range _ _⟩

/-- The interval sheaf restricted to light profinite spaces, with small values. -/
def light : LightCondSet.{0} :=
  Ordinary.toLightOfEquiv F.condensed F.lightProbes
    (fun K ↦ F.sectionEquiv (lightProfiniteToCompHaus.obj K)) (fun _ _ ↦ rfl)

/-- Identifying the small sections with the ordinary sections at a light test. -/
def lightSectionEquiv (K : LightProfinite.{0}) :
    F.light.obj.obj (op K) ≃ F.condensed.obj.obj (op (lightProfiniteToCompHaus.obj K)) :=
  F.sectionEquiv (lightProfiniteToCompHaus.obj K)

/-- The identification commutes with every restriction map. -/
theorem lightSectionEquiv_map {K L : LightProfinite.{0}} (i : K ⟶ L)
    (s : F.light.obj.obj (op L)) :
    F.lightSectionEquiv K (F.light.obj.map i.op s) =
      F.condensed.obj.map (lightProfiniteToCompHaus.map i).op (F.lightSectionEquiv L s) :=
  rfl

/-- The light section over a point with prescribed value. -/
def lightPoint : I ≃ F.light.obj.obj (op (LightProfinite.of PUnit.{1})) where
  toFun x := ⟨fun _ ↦ x, continuous_const, {x}, F.singleton x, fun _ ⟨_, h⟩ ↦ h.symm⟩
  invFun s := s.val PUnit.unit
  left_inv _ := rfl
  right_inv _ := rfl

/-- The canonical map into the light condensed interval. -/
def lightInclusion : F.light ⟶ (TopCat.of I).toLightCondSet :=
  ⟨⟨fun _ ↦ ↾fun f ↦ (⟨f.val, f.property.1⟩ : C(_, I)), fun {_ _} _ ↦ rfl⟩⟩

/-- On countable probes every continuous interval-valued function is a section of any
compactology containing all countable compacta. -/
theorem bijective_lightInclusion_of_countable (h : countableCompacts.stages ⊆ F.stages)
    (K : LightProfinite.{0}) [Countable K] :
    Bijective (F.lightInclusion.hom.app (op K)) := by
  refine ⟨fun _ _ he ↦ Subtype.ext (congrArg (fun f : C(K, I) ↦ f.toFun) he), fun f ↦ ?_⟩
  change C(K, I) at f
  exact ⟨⟨f, F.admissible_iff.mpr
    ⟨f.continuous, h ⟨isCompact_range f.continuous, countable_range _⟩⟩⟩, rfl⟩

/-- The three interval sheaves agree on the convergent-sequence test. -/
theorem bijective_lightInclusion_sequence :
    Bijective (countableCompacts.lightInclusion.hom.app (op LightProfinite.NatUnionInfty)) ∧
    Bijective (nowhereDenseCompacts.lightInclusion.hom.app (op LightProfinite.NatUnionInfty)) ∧
    Bijective (allCompacts.lightInclusion.hom.app (op LightProfinite.NatUnionInfty)) :=
  ⟨countableCompacts.bijective_lightInclusion_of_countable Subset.rfl _,
    nowhereDenseCompacts.bijective_lightInclusion_of_countable
      countableCompacts_subset_nowhereDenseCompacts _,
    allCompacts.bijective_lightInclusion_of_countable (fun _ h ↦ h.1) _⟩

/-- The full family recovers the light condensed interval. -/
instance : IsIso allCompacts.lightInclusion := by
  rw [← isIso_iff_of_reflects_iso _ (sheafToPresheaf _ _), NatTrans.isIso_iff_isIso_app,
    op_surjective.forall]
  intro K
  rw [isIso_iff_bijective]
  refine ⟨fun _ _ he ↦ Subtype.ext (congrArg (fun f : C(K, I) ↦ f.toFun) he), fun f ↦ ?_⟩
  change C(K, I) at f
  exact ⟨⟨f, allCompacts.admissible_iff.mpr ⟨f.continuous, isCompact_range f.continuous⟩⟩, rfl⟩

end TopologyByExample.CondensedTopology.Interval.Compactology
