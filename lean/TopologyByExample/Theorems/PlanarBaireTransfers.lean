/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTreeBiconnected
public import TopologyByExample.Spaces.LiphamConeCorkscrew
public import TopologyByExample.Spaces.LiphamConeDoubleArrow
public import TopologyByExample.Spaces.LiphamConeFranklin
public import TopologyByExample.Spaces.LiphamConeSums
public import TopologyByExample.Spaces.LiphamConeWitnesses
public import TopologyByExample.Spaces.LiphamDoubledWitnesses
public import TopologyByExample.Spaces.LiphamGluedWitnesses
public import TopologyByExample.Spaces.LiphamMultipliedWitnesses
public import TopologyByExample.Spaces.LiphamRefinedWitnesses

/-!
# Baire transfers for the planar Cantor tree Lipham space and its blow-ups

Because `TopologyByExample.MetricZFC.Planar` is a Baire space, every space containing a dense
open copy of `Planar` or `Planar ∖ {p}` is also a Baire space. This settles the Baire property
for `Planar` together with its doubled, multiplied, glued, refined, and cone blow-up variants.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PlanarBaireTransfers

open MetricZFC LiphamDoubled LiphamMultiplied LiphamGlued LiphamRefined
  LiphamCone LiphamConeSums LiphamConeCorkscrew LiphamConeDoubleArrow LiphamConeFranklin

attribute [local instance] NaturalsContinuumPower.separableSpace
  S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.nonempty

/-! ### General dense open embedding Baire transfer -/

/-- A space containing a dense open Baire subspace is a Baire space. -/
theorem baireSpace_of_openEmbedding_denseRange {U Y : Type*}
    [TopologicalSpace U] [TopologicalSpace Y] [BaireSpace U]
    {f : U → Y} (hf : IsOpenEmbedding f) (hd : DenseRange f) : BaireSpace Y := by
  refine ⟨fun g hog hdg ↦ dense_iff_inter_open.mpr fun O hO hne ↦ ?_⟩
  obtain ⟨_, hxO, u, rfl⟩ := hd.inter_open_nonempty O hO hne
  have hdense : Dense (⋂ n, f ⁻¹' g n) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hog n).preimage hf.continuous) fun n ↦
      (hdg n).preimage hf.isOpenMap
  obtain ⟨u', hu'O, hu'⟩ :=
    hdense.inter_open_nonempty (f ⁻¹' O) (hO.preimage hf.continuous) ⟨u, hxO⟩
  exact ⟨f u', hu'O, mem_iInter.mpr fun n ↦ mem_iInter.mp hu' n⟩

/-! ### Baire transfers for `ConeBlowUp`, `Glued`, and `Refined` -/

/-- A cone blow-up over a nontrivial connected metric Baire space is a Baire space. -/
theorem coneBlowUp_baireSpace {M D : Type*} [MetricSpace M] [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D]
    [BaireSpace M] [PreconnectedSpace M] [Nontrivial M] {p : M} :
    BaireSpace (ConeBlowUp M p D) := by
  have : BaireSpace ({p}ᶜ : Set M) := isOpen_compl_singleton.baireSpace
  exact baireSpace_of_openEmbedding_denseRange
    (ConeBlowUp.isOpenEmbedding_graph (M := M) (p := p) (D := D))
    (ConeBlowUp.denseRange_graph (M := M) (p := p) (D := D))

/-- A glued point blow-up over a `T₁` Baire space at a non-isolated point is a Baire space. -/
theorem glued_baireSpace {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]
    [T1Space X] [BaireSpace X] {p : X} [(𝓝[≠] p).NeBot] [Nonempty D] :
    BaireSpace (Glued X p D) := by
  let d₀ : D := Classical.arbitrary D
  have : BaireSpace ({p}ᶜ : Set X) := isOpen_compl_singleton.baireSpace
  let f : ({p}ᶜ : Set X) → Glued X p D := fun x ↦ Glued.sigma d₀ x.val
  have hcont : Continuous f := (Glued.continuous_sigma d₀).comp continuous_subtypeVal
  have hinj : Function.Injective f :=
    (Glued.sigma_injective d₀).comp Subtype.val_injective
  have hopen : IsOpenMap f := by
    intro U hU
    have hUo : IsOpen (Subtype.val '' U : Set X) :=
      isOpen_compl_singleton.isOpenMap_subtypeVal U hU
    have hpU : p ∉ (Subtype.val '' U : Set X) := by
      rintro ⟨y, -, hy⟩
      exact y.property hy
    have heq : f '' U = Glued.sigma d₀ '' (Subtype.val '' U) := by
      ext z; simp [f]
    rw [heq]
    exact Glued.isOpen_image_sigma hUo hpU d₀
  have hdense : DenseRange f := by
    rw [DenseRange]
    have hrange : range f = Glued.sigma d₀ '' ({p}ᶜ : Set X) := by
      ext z; simp [f]
    rw [hrange]
    have hcompl : Dense ({p}ᶜ : Set X) := by
      rw [dense_iff_closure_eq, eq_univ_iff_forall]
      intro x
      by_cases hx : x = p
      · subst hx
        exact mem_closure_iff_nhdsWithin_neBot.mpr inferInstance
      · exact subset_closure hx
    exact (Glued.denseRange_sigma d₀).dense_image (Glued.continuous_sigma d₀) hcompl
  exact baireSpace_of_openEmbedding_denseRange
    (.of_continuous_injective_isOpenMap hcont hinj hopen) hdense

/-- A one-point refinement of a `T₁` Baire space keeping `p` non-isolated is a Baire space. -/
theorem refined_baireSpace {X : Type*} [TopologicalSpace X] [T1Space X] [BaireSpace X]
    {p : X} {S : Set X} {G : Filter X} (h : IsRefiner p S G)
    (hni : ¬IsOpen ({Refined.ofX p} : Set (Refined X p G))) :
    BaireSpace (Refined X p G) := by
  have : BaireSpace ({p}ᶜ : Set X) := isOpen_compl_singleton.baireSpace
  let f : ({p}ᶜ : Set X) → Refined X p G := fun x ↦ Refined.ofX x.val
  have hnhds (x : ({p}ᶜ : Set X)) :
      𝓝 (f x) = Filter.map f (𝓝 x) := by
    change 𝓝 (Refined.ofX x.val : Refined X p G) = _
    rw [nhds_ofX h x.val, refinedNhds_of_ne x.property]
    rw [← isOpen_compl_singleton.isOpenEmbedding_subtypeVal.map_nhds_eq x, Filter.map_map]
    rfl
  have hcont : Continuous f := continuous_iff_continuousAt.mpr fun x ↦ by
    rw [ContinuousAt, hnhds x]
    exact le_rfl
  have hinj : Function.Injective f := ofX_injective.comp Subtype.val_injective
  have hopen : IsOpenMap f := by
    intro U hU
    rw [isOpen_iff_mem_nhds]
    rintro _ ⟨x, hxU, rfl⟩
    rw [hnhds x]
    exact Filter.image_mem_map (hU.mem_nhds hxU)
  have hdense : DenseRange f := by
    rw [denseRange_iff_closure_range, eq_univ_iff_forall]
    rintro ⟨x⟩
    by_cases hx : x = p
    · subst hx
      rw [mem_closure_iff]
      intro V hVo hpV
      by_contra hdis
      have hVsub : V ⊆ {Refined.ofX x} := by
        intro y hyV
        by_contra hne
        have hyne : y.toX ≠ x := fun he ↦ hne (by cases y; exact congrArg Refined.ofX he)
        exact hdis ⟨y, hyV, ⟨y.toX, hyne⟩, by cases y; rfl⟩
      have hVeq : V = {Refined.ofX x} :=
        Subset.antisymm hVsub (singleton_subset_iff.mpr hpV)
      exact hni (hVeq ▸ hVo)
    · exact subset_closure ⟨⟨x, hx⟩, rfl⟩
  exact baireSpace_of_openEmbedding_denseRange
    (.of_continuous_injective_isOpenMap hcont hinj hopen) hdense

/-! ### Baire space declarations for `Planar` and all 19 derived Lipham spaces -/

private theorem not_isOpen_singleton_of_connected {Y : Type*} [TopologicalSpace Y]
    [T1Space Y] [PreconnectedSpace Y] [Nontrivial Y] (y : Y) : ¬IsOpen ({y} : Set Y) := by
  intro ho
  have huniv : ({y} : Set Y) = univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, ho⟩).resolve_left (singleton_nonempty y).ne_empty
  obtain ⟨z, hz⟩ := exists_ne y
  exact hz (show z ∈ ({y} : Set Y) from huniv.symm ▸ mem_univ z)

private theorem nhdsWithin_ne_planarPoint : (𝓝[≠] planarPoint).NeBot := by
  rw [Filter.neBot_iff]
  intro hbot
  have hempty : (∅ : Set Planar) ∈ 𝓝[≠] planarPoint := hbot ▸ Filter.mem_bot
  obtain ⟨U, hU, hUdis⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hempty
  have hsub : U ⊆ {planarPoint} := fun y hy ↦ by_contra fun hne ↦ hUdis ⟨hy, hne⟩
  apply not_isOpen_singleton_of_connected planarPoint
  rw [isOpen_singleton_iff_nhds_eq_pure]
  exact le_antisymm (Filter.le_pure_iff.mpr (Filter.mem_of_superset hU hsub)) (pure_le_nhds _)

/-- `MetricZFC.Planar` is a Baire space. -/
theorem planar_baireSpace : BaireSpace Planar := inferInstance

/-- `DoubledPlanar` is a Baire space. -/
theorem doubledPlanar_baireSpace : BaireSpace DoubledPlanar :=
  BaireMiller.DoubledPoint.baireSpace (not_isOpen_singleton_of_connected planarPoint)

/-- `MultipliedPlanar` is a Baire space. -/
theorem multipliedPlanar_baireSpace : BaireSpace MultipliedPlanar :=
  MultipliedPoint.baireSpace

/-- `UncountablyMultipliedPlanar` is a Baire space. -/
theorem uncountablyMultipliedPlanar_baireSpace : BaireSpace UncountablyMultipliedPlanar :=
  MultipliedPoint.baireSpace

/-- `SorgenfreyPlanar` is a Baire space. -/
theorem sorgenfreyPlanar_baireSpace : BaireSpace SorgenfreyPlanar :=
  have := nhdsWithin_ne_planarPoint
  glued_baireSpace

/-- `DoubleArrowPlanar` is a Baire space. -/
theorem doubleArrowPlanar_baireSpace : BaireSpace DoubleArrowPlanar :=
  have := nhdsWithin_ne_planarPoint
  glued_baireSpace

/-- `CantorCubePlanar` is a Baire space. -/
theorem cantorCubePlanar_baireSpace : BaireSpace CantorCubePlanar :=
  have := nhdsWithin_ne_planarPoint
  glued_baireSpace

/-- `SequentialRefinement` is a Baire space. -/
theorem sequentialRefinement_baireSpace : BaireSpace SequentialRefinement := by
  have := SequentialRefinement.t1Space
  have := SequentialRefinement.biconnectedSpace
  have := SequentialRefinement.nontrivial
  exact refined_baireSpace SequentialRefinement.isRefiner
    (not_isOpen_singleton_of_connected _)

/-- `UltrafilterRefinement` is a Baire space. -/
theorem ultrafilterRefinement_baireSpace : BaireSpace UltrafilterRefinement := by
  have := UltrafilterRefinement.t1Space
  have := UltrafilterRefinement.biconnectedSpace
  have := UltrafilterRefinement.nontrivial
  exact refined_baireSpace UltrafilterRefinement.isRefiner
    (not_isOpen_singleton_of_connected _)

/-- `SorgenfreyCone` is a Baire space. -/
theorem sorgenfreyCone_baireSpace : BaireSpace SorgenfreyCone := by exact coneBlowUp_baireSpace

/-- `SorgenfreyPlaneCone` is a Baire space. -/
theorem sorgenfreyPlaneCone_baireSpace : BaireSpace SorgenfreyPlaneCone :=
  by exact coneBlowUp_baireSpace

/-- `NatPowerCone` is a Baire space. -/
theorem natPowerCone_baireSpace : BaireSpace NatPowerCone := by exact coneBlowUp_baireSpace

/-- `ArensNatPowerCone` is a Baire space. -/
theorem arensNatPowerCone_baireSpace : BaireSpace ArensNatPowerCone :=
  by exact coneBlowUp_baireSpace

/-- `ArensSorgenfreyCone` is a Baire space. -/
theorem arensSorgenfreyCone_baireSpace : BaireSpace ArensSorgenfreyCone :=
  by exact coneBlowUp_baireSpace

/-- `ArensSorgenfreyPlaneCone` is a Baire space. -/
theorem arensSorgenfreyPlaneCone_baireSpace : BaireSpace ArensSorgenfreyPlaneCone :=
  by exact coneBlowUp_baireSpace

/-- `FranklinSorgenfreyCone` is a Baire space. -/
theorem franklinSorgenfreyCone_baireSpace : BaireSpace FranklinSorgenfreyCone :=
  by exact coneBlowUp_baireSpace

/-- `CorkscrewCone` is a Baire space. -/
theorem corkscrewCone_baireSpace : BaireSpace CorkscrewCone := by exact coneBlowUp_baireSpace

/-- `CorkscrewNatPowerCone` is a Baire space. -/
theorem corkscrewNatPowerCone_baireSpace : BaireSpace CorkscrewNatPowerCone :=
  by exact coneBlowUp_baireSpace

/-- `DoubleArrowSquareCone` is a Baire space. -/
theorem doubleArrowSquareCone_baireSpace : BaireSpace DoubleArrowSquareCone :=
  by exact coneBlowUp_baireSpace

/-- `FranklinPlusCone` is a Baire space. -/
theorem franklinPlusCone_baireSpace : BaireSpace FranklinPlusCone := by exact coneBlowUp_baireSpace

end TopologyByExample.PlanarBaireTransfers
