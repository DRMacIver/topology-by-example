/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle039

/-!
# `TopologyByExample.Theorems.TinyBundle044`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BingMetrization
section _Consolidated_001

/-!
# Bing's metrization criteria

Regular T0 spaces are metrizable exactly when they have sigma-discrete bases.
Collectionwise-normal T1 spaces with developments are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Bing's sigma-discrete basis criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaDiscreteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaDiscreteBase X := by
  constructor
  · intro h
    exact sigmaDiscreteBase_of_metrizableSpace
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- The Nagata–Smirnov criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaLocallyFiniteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaLocallyFiniteBase X := by
  constructor
  · intro h
    let := sigmaDiscreteBase_of_metrizableSpace (X := X)
    infer_instance
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Every collectionwise-normal T1 space with a development is metrizable. -/
theorem metrizableSpace_of_collectionwiseNormal_development
    [CollectionwiseNormalSpace X] [T1Space X] (D : Development X) : MetrizableSpace X := by
  let := sigmaDiscreteBase_of_development D
  exact metrizableSpace_of_sigmaLocallyFiniteBase

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DeletedTychonoffCountablyMetacompact
section _Consolidated_002

/-!
# Countable metacompactness of the deleted Tychonoff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.DeletedTychonoffPlank

/-- The union of the finite-height rows is an open copy of a compact space times
countably many isolated points. -/
theorem isOpenEmbedding_rows :
    IsOpenEmbedding (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) := by
  have hc : Continuous (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) :=
    (continuous_fst.prodMk (continuous_coe.comp continuous_snd)).subtype_mk _
  refine ⟨IsEmbedding.of_comp hc continuous_subtypeVal
    (IsEmbedding.id.prodMap isOpenEmbedding_coe.isEmbedding), ?_⟩
  have he : range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2) =
      (fun z : DeletedTychonoffPlank ↦ z.val.2) ⁻¹' range ((↑) : ℕ → OnePoint ℕ) := by
    ext ⟨⟨x, y⟩, hz⟩
    constructor
    · rintro ⟨⟨a, n⟩, h⟩
      exact ⟨n, congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) h⟩
    · rintro ⟨n, hn⟩
      change (n : OnePoint ℕ) = y at hn
      subst y
      exact ⟨(x, n), rfl⟩
  rw [he]
  exact isOpen_range_coe.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The complement of the finite-height rows is the top edge. -/
theorem compl_range_rows :
    (range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2))ᶜ =
      range (fun x : OmegaOne ↦ mkCoe x ∞) := by
  ext ⟨⟨x, y⟩, hz⟩
  cases y with
  | coe n =>
    simp only [mem_compl_iff, mem_range]
    constructor
    · intro h; exact (h ⟨(x, n), rfl⟩).elim
    · rintro ⟨a, ha⟩
      exact (coe_ne_infty n (congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) ha.symm)).elim
  | infty =>
    cases x with
    | infty => exact (hz rfl).elim
    | coe a =>
      constructor
      · intro _; exact ⟨a, rfl⟩
      · rintro _ ⟨⟨x, n⟩, h⟩
        exact coe_ne_infty n (congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) h)

/-- The deleted Tychonoff plank is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedTychonoffPlank := by
  let O := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  let e : (OnePoint OmegaOne × ℕ) ≃ₜ O := isOpenEmbedding_rows.isEmbedding.toHomeomorph
  let : CountablyMetacompactSpace O :=
    (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff e).mp inferInstance
  apply countablyMetacompactSpace_of_open_of_countablyCompact_compl
    isOpenEmbedding_rows.isOpen_range
  rw [compl_range_rows, ← image_univ]
  exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)

end TopologyByExample.DeletedTychonoffPlank
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DeletedTychonoffMetacompact
section _Consolidated_003

/-!
# Failure of metacompactness in the deleted Tychonoff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.DeletedTychonoffPlank

/-- The top edge is a closed embedded copy of the countable ordinals. -/
theorem isClosedEmbedding_mkCoe_infty :
    IsClosedEmbedding (fun x : OmegaOne ↦ mkCoe x ∞) := by
  refine ⟨IsEmbedding.of_comp (continuous_mkCoe_left _)
    (continuous_fst.comp continuous_subtypeVal) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : OmegaOne ↦ mkCoe x ∞) =
      (fun z : DeletedTychonoffPlank ↦ z.val.2) ⁻¹' {∞} := by
    ext ⟨⟨x, y⟩, hz⟩
    constructor
    · rintro ⟨a, ha⟩
      exact congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) ha.symm
    · intro hy
      change y = ∞ at hy
      subst y
      cases x with
      | infty => exact (hz rfl).elim
      | coe a => exact ⟨a, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The deleted Tychonoff plank is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace DeletedTychonoffPlank := by
  intro h
  let := h
  let : MetacompactSpace OmegaOne := isClosedEmbedding_mkCoe_infty.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.DeletedTychonoffPlank
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UniformConeLocalProperties
section _Consolidated_004

/-!
# Local properties of the uniform-height cone

Countable bases and local connectedness pass to the uniform-height cone.
The open positive part and the closed height-one copy reflect local path
connectedness and complete metrizability to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The uniform-height cone over a second-countable space is second countable. -/
theorem secondCountableTopology [SecondCountableTopology X] :
    SecondCountableTopology (UniformCone X) := by
  let B := countableBasis (X × ConeHeight)
  let C : Set (Set (UniformCone X)) :=
    (fun U ↦ of '' U) '' B ∪ range (fun q : ℚ ↦ {z | height z < (q : ℝ)})
  have hC : C.Countable :=
    ((countable_countableBasis _).image _).union (countable_range _)
  apply IsTopologicalBasis.secondCountableTopology (b := C) _ hC
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hU
    rcases hU with ⟨V, hV, rfl⟩ | ⟨q, rfl⟩
    · exact isOpen_image_of ((isBasis_countableBasis _).isOpen hV)
    · exact isOpen_lt continuous_height continuous_const
  · intro z U hz hU
    cases z with
    | none =>
      obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset (hU.mem_nhds hz)
      obtain ⟨q, hq0, hqε⟩ := exists_rat_btwn hε
      refine ⟨{z | height z < (q : ℝ)}, Or.inr ⟨q, rfl⟩, hq0, ?_⟩
      exact fun z hz ↦ hstrip (hz.trans hqε)
    | some p =>
      obtain ⟨V, hV, hp, hVU⟩ := (isBasis_countableBasis (X × ConeHeight)).isOpen_iff.mp
        (isOpen_iff U |>.mp hU |>.1) p hz
      exact ⟨of '' V, Or.inl ⟨V, hV, rfl⟩, ⟨p, hp, rfl⟩,
        image_subset_iff.mpr hVU⟩

/-- A regular Hausdorff second-countable space has a metrizable uniform-height cone. -/
theorem metrizableSpace [T2Space X] [RegularSpace X] [SecondCountableTopology X] :
    MetrizableSpace (UniformCone X) := by
  let := secondCountableTopology (X := X)
  infer_instance

/-- Every positive-height strip is connected through the apex. -/
theorem isPreconnected_strip {ε : ℝ} (hε : 0 < ε) :
    IsPreconnected {z : UniformCone X | height z < ε} := by
  apply isPreconnected_of_forall apex
  intro z hz
  cases z with
  | none =>
    exact ⟨{apex}, singleton_subset_iff.mpr hε, mem_singleton _, mem_singleton _,
      isPreconnected_singleton⟩
  | some p =>
    let t : unitInterval := ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩
    have ht : radial p.1 t = of p := by
      simp only [radial, t, dite_eq_left p.2.property.1]
    refine ⟨radial p.1 '' Icc (0 : unitInterval) t, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      change height (radial p.1 s) < ε
      rw [height_radial]
      exact (show (s : ℝ) ≤ p.2.val from hs.2).trans_lt hz
    · exact ⟨0, ⟨le_rfl, unitInterval.nonneg t⟩, radial_zero _⟩
    · exact ⟨t, ⟨unitInterval.nonneg t, le_rfl⟩, ht⟩
    · exact isPreconnected_Icc.image _ (continuous_radial _).continuousOn

/-- Local connectedness passes to the uniform-height cone. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] :
    LocallyConnectedSpace (UniformCone X) := by
  let : LocallyPathConnectedSpace ConeHeight :=
    (convex_Ioc (0 : ℝ) 1).locallyPathConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset hU
    exact ⟨{z | height z < ε}, strip_mem_nhds hε, isPreconnected_strip hε, hs⟩
  | some p =>
    have hp : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨V, hV, hc, hs⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp
        (inferInstance : LocallyConnectedSpace (X × ConeHeight)) p _ hp
    refine ⟨of '' V, ?_, hc.image _ continuous_of.continuousOn, image_subset_iff.mpr hs⟩
    change of '' V ∈ 𝓝 (of p)
    rw [← isOpenEmbedding_of.map_nhds_eq p]
    exact Filter.image_mem_map hV

/-- Local path connectedness of the cone forces local path connectedness of its base. -/
theorem locallyPathConnectedSpace_of [LocallyPathConnectedSpace (UniformCone X)] :
    LocallyPathConnectedSpace X := by
  let : LocallyPathConnectedSpace (X × ConeHeight) :=
    isOpenEmbedding_of.locallyPathConnectedSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  exact ((isOpenMap_fst (X := X) (Y := ConeHeight)).isQuotientMap
    continuous_fst Prod.fst_surjective).locallyPathConnectedSpace

/-- Complete metrizability of the cone passes to its closed height-one copy. -/
theorem isCompletelyMetrizableSpace_of [IsCompletelyMetrizableSpace (UniformCone X)] :
    IsCompletelyMetrizableSpace X :=
  isClosedEmbedding_base.IsCompletelyMetrizableSpace

end TopologyByExample.UniformCone
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.UniformConeProduct
section _Consolidated_005

/-!
# The uniform cone as a continuous image of a cylinder

Collapsing the zero-height face is continuous for the uniform cone topology.
With a nonempty base it is surjective, giving pseudocompactness from the compact
factor theorem without identifying the topology with a quotient topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Collapse the cylinder's zero-height face to the apex. -/
def collapse (p : X × unitInterval) : UniformCone X := radial p.1 p.2

/-- Cylinder collapse is continuous even when the base is not compact. -/
theorem continuous_collapse : Continuous (collapse : X × unitInterval → UniformCone X) := by
  have hpositive : ContinuousOn (collapse : X × unitInterval → UniformCone X)
      {p | 0 < p.2.val} := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hx : Continuous (fun p : {p : X × unitInterval | 0 < p.2.val} ↦ p.val.1) :=
      continuous_fst.comp continuous_subtypeVal
    have ht : Continuous (fun p : {p : X × unitInterval | 0 < p.2.val} ↦
        (⟨p.val.2.val, p.property, p.val.2.property.2⟩ : ConeHeight)) :=
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
    convert continuous_of.comp (hx.prodMk ht) using 1
    · funext p
      exact dite_eq_left p.property
  rw [continuous_iff_continuousAt]
  intro p
  have hheight : Continuous (fun p : X × unitInterval ↦ p.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  by_cases hp : 0 < p.2.val
  · exact (hpositive p hp).continuousAt ((isOpen_lt continuous_const hheight).mem_nhds hp)
  · have ht : p.2 = 0 := Subtype.ext (le_antisymm (not_lt.mp hp) p.2.property.1)
    have hc : collapse p = apex := by simp only [collapse, ht, radial_zero]
    rw [continuousAt_def, hc]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_lt hheight continuous_const).mem_nhds
      (show p.2.val < ε by rw [ht]; exact hε))
    intro q hq
    apply hstrip
    simpa only [mem_ofPred_eq, collapse, height_radial] using hq

omit [TopologicalSpace X] in
/-- Every point of a cone over a nonempty space is represented in the cylinder. -/
theorem surjective_collapse [Nonempty X] :
    Function.Surjective (collapse : X × unitInterval → UniformCone X) := by
  intro z
  cases z with
  | none => exact ⟨(Classical.arbitrary X, 0), radial_zero _⟩
  | some p =>
    refine ⟨(p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩), ?_⟩
    simp only [collapse, radial, dite_eq_left p.2.property.1]
    rfl

/-- Pseudocompactness passes from a nonempty base to its uniform-height cone. -/
theorem pseudocompactSpace [Nonempty X] [PseudocompactSpace X] :
    PseudocompactSpace (UniformCone X) := by
  let : PseudocompactSpace (X × unitInterval) := PseudocompactSpace.prod_of_compactSpace
  exact PseudocompactSpace.of_surjective continuous_collapse surjective_collapse

end TopologyByExample.UniformCone
end

end _Consolidated_005
