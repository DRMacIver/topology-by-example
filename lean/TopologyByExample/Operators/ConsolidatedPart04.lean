/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart03
import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.Circle
import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.UniformCone

/-!
# `TopologyByExample.Operators.ConsolidatedPart04`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Operators.GapTransfers
section _Consolidated_001

/-!
# Additional operator transfer theorems

Transfer theorems for cardinality bounds, closed discrete subsets of cardinality `𝔠`,
contractibility, closed points, almost-discreteness, hereditary connectedness, weight at most `𝔠`,
countable tightness, and containing a copy of `βℕ` under standard topological constructions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.GapTransfers

universe u v

/-! ### Pure cardinality transfer theorems -/

section Cardinality

variable {X Y : Type u}

private theorem aleph0_le_two_pow_c : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

private theorem wedgeAt_surjective (x₀ : X) (y₀ : Y) :
    Function.Surjective (Sum.elim (WedgeAt.inl (x₀ := x₀) (y₀ := y₀))
      (WedgeAt.inr (x₀ := x₀) (y₀ := y₀))) := by
  rintro (_ | ⟨x, hx⟩ | ⟨y, hy⟩)
  · exact ⟨Sum.inl x₀, WedgeAt.inl_base⟩
  · exact ⟨Sum.inl x, WedgeAt.inl_of_ne hx⟩
  · exact ⟨Sum.inr y, WedgeAt.inr_of_ne hy⟩

/-- A disjoint sum has cardinality at most `2 ^ 𝔠` iff both summands do. -/
theorem cardinalityAtMostTwoToContinuum_sum_iff :
    #(X ⊕ Y) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 ∧ #Y ≤ 2 ^ 𝔠 :=
  ⟨fun h ↦ ⟨(mk_le_of_injective Sum.inl_injective).trans h,
      (mk_le_of_injective Sum.inr_injective).trans h⟩,
    fun ⟨hX, hY⟩ ↦ cardinalityAtMostTwoToContinuum_sum hX hY⟩

/-- A product of nonempty spaces has cardinality at most `2 ^ 𝔠` iff both factors do. -/
theorem cardinalityAtMostTwoToContinuum_prod_iff [Nonempty X] [Nonempty Y] :
    #(X × Y) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 ∧ #Y ≤ 2 ^ 𝔠 := by
  refine ⟨fun h ↦ ?_, fun ⟨hX, hY⟩ ↦ cardinalityAtMostTwoToContinuum_prod hX hY⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact ⟨(mk_le_of_injective (f := fun x : X ↦ (x, y₀)) fun _ _ h' ↦ congrArg Prod.fst h').trans h,
    (mk_le_of_injective (f := fun y : Y ↦ (x₀, y)) fun _ _ h' ↦ congrArg Prod.snd h').trans h⟩

/-- The open extension has cardinality at most `2 ^ 𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_openExtension_iff :
    #(OpenExtension X) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  ⟨fun h ↦ (mk_le_of_injective OpenExtension.some_injective).trans h,
    cardinalityAtMostTwoToContinuum_openExtension⟩

/-- The closed extension has cardinality at most `2 ^ 𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension_iff :
    #(ClosedExtension X) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  ⟨fun h ↦ (mk_le_of_injective ClosedExtension.some_injective).trans h,
    cardinalityAtMostTwoToContinuum_closedExtension⟩

/-- The one-point compactification has cardinality at most `2 ^ 𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_onePoint_iff :
    #(OnePoint X) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  ⟨fun h ↦ (mk_le_of_injective OnePoint.coe_injective).trans h,
    cardinalityAtMostTwoToContinuum_onePoint⟩

/-- The countable power has cardinality at most `2 ^ 𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_power_iff :
    #(ℕ → X) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  ⟨fun h ↦ (mk_le_of_injective (f := fun x : X ↦ fun _ : ℕ ↦ x)
      fun _ _ h' ↦ congrFun h' 0).trans h,
    cardinalityAtMostTwoToContinuum_power⟩

/-- The uniform cone has cardinality at most `2 ^ 𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_uniformCone_iff [TopologicalSpace X] :
    #(UniformCone X) ≤ (2 : Cardinal.{u}) ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 := by
  constructor
  · intro h
    exact (mk_le_of_injective UniformCone.isEmbedding_base.injective).trans h
  · intro hX
    have hch : #ConeHeight ≤ 𝔠 := by
      have : #ConeHeight ≤ #ℝ := mk_le_of_injective Subtype.val_injective
      simpa only [mk_real] using this
    change #(Option (X × ConeHeight)) ≤ (2 : Cardinal.{u}) ^ 𝔠
    rw [mk_option, mk_prod, lift_uzero]
    have hmul : #X * Cardinal.lift.{u} #ConeHeight ≤ 2 ^ 𝔠 := by
      have hch' : Cardinal.lift.{u} #ConeHeight ≤ (𝔠 : Cardinal.{u}) := by
        simpa [Cardinal.lift_continuum] using Cardinal.lift_le.{u}.mpr hch
      calc #X * Cardinal.lift.{u} #ConeHeight
          ≤ (2 ^ 𝔠) * 𝔠 := mul_le_mul' hX hch'
        _ ≤ (2 ^ 𝔠) * (2 ^ 𝔠) := mul_le_mul' le_rfl (cantor 𝔠).le
        _ = 2 ^ 𝔠 := mul_eq_self aleph0_le_two_pow_c
    exact (add_le_add hmul (one_le_aleph0.trans aleph0_le_two_pow_c)).trans_eq
      (add_eq_self aleph0_le_two_pow_c)

/-- The closed-point wedge of two spaces of cardinality at most `2 ^ 𝔠` has cardinality at most
`2 ^ 𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_wedge [TopologicalSpace X] [TopologicalSpace Y]
    (hX : #X ≤ (2 : Cardinal.{u}) ^ 𝔠) (hY : #Y ≤ (2 : Cardinal.{u}) ^ 𝔠) :
    #(ClosedPointWedge X Y) ≤ (2 : Cardinal.{u}) ^ 𝔠 := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    rw [mk_congr (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).toEquiv]
    exact (mk_le_of_surjective (wedgeAt_surjective _ _)).trans
      (cardinalityAtMostTwoToContinuum_sum hX hY)
  · have : Subsingleton (ClosedPointWedge X Y) := ⟨by
      rintro (⟨h', _⟩ | ⟨_⟩) (⟨h'', _⟩ | ⟨_⟩)
      · exact (h h').elim
      · exact (h h').elim
      · exact (h h'').elim
      · rfl⟩
    exact (Cardinal.le_one_iff_subsingleton.mpr ‹_›).trans
      (one_le_aleph0.trans aleph0_le_two_pow_c)

/-- When both summands have closed points, the closed-point wedge reflects having cardinality at
most `2 ^ 𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_of_wedge [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : #(ClosedPointWedge X Y) ≤ (2 : Cardinal.{u}) ^ 𝔠) :
    #X ≤ (2 : Cardinal.{u}) ^ 𝔠 ∧ #Y ≤ (2 : Cardinal.{u}) ^ 𝔠 := by
  rw [mk_congr (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).toEquiv] at h
  exact ⟨(mk_le_of_injective WedgeAt.inl_injective).trans h,
    (mk_le_of_injective WedgeAt.inr_injective).trans h⟩

/-- A disjoint sum has cardinality less than `𝔠` iff both summands do. -/
theorem cardinalityLessThanContinuum_sum_iff {X : Type u} {Y : Type v} :
    #(X ⊕ Y) < 𝔠 ↔ #X < 𝔠 ∧ #Y < 𝔠 := by
  rw [mk_sum, ← lift_lt_continuum.{u, v} (c := #X), ← lift_lt_continuum.{v, u} (c := #Y)]
  exact ⟨fun h ↦ ⟨(self_le_add_right _ _).trans_lt h, (self_le_add_left _ _).trans_lt h⟩,
    fun ⟨hX, hY⟩ ↦ add_lt_of_lt aleph0_le_continuum hX hY⟩

/-- A product of nonempty spaces has cardinality less than `𝔠` iff both factors do. -/
theorem cardinalityLessThanContinuum_prod_iff {X : Type u} {Y : Type v}
    [Nonempty X] [Nonempty Y] :
    #(X × Y) < (𝔠 : Cardinal.{max u v}) ↔
      #X < (𝔠 : Cardinal.{u}) ∧ #Y < (𝔠 : Cardinal.{v}) := by
  refine ⟨fun h ↦ ?_, fun ⟨hX, hY⟩ ↦ ?_⟩
  · obtain ⟨x₀⟩ := ‹Nonempty X›
    obtain ⟨y₀⟩ := ‹Nonempty Y›
    have hX : Cardinal.lift.{v, u} #X < Cardinal.lift.{v, u} (𝔠 : Cardinal.{u}) := by
      have hle : Cardinal.lift.{v, u} #X ≤ #(X × Y) := by
        rw [← mk_uLift.{u, v}]
        exact mk_le_of_injective (f := fun x : ULift.{v, u} X ↦ (x.down, y₀)) fun _ _ h' ↦
          ULift.ext (congrArg Prod.fst h')
      exact hle.trans_lt (by simpa [lift_continuum] using h)
    have hY : Cardinal.lift.{u, v} #Y < Cardinal.lift.{u, v} (𝔠 : Cardinal.{v}) := by
      have hle : Cardinal.lift.{u, v} #Y ≤ #(X × Y) := by
        rw [← mk_uLift.{v, u}]
        exact mk_le_of_injective (f := fun y : ULift.{u, v} Y ↦ (x₀, y.down)) fun _ _ h' ↦
          ULift.ext (congrArg Prod.snd h')
      exact hle.trans_lt (by simpa [lift_continuum] using h)
    exact ⟨lift_lt.mp hX, lift_lt.mp hY⟩
  · rw [mk_prod]
    have hX' : Cardinal.lift.{v, u} #X < (𝔠 : Cardinal.{max u v}) := by
      simpa [lift_continuum] using lift_lt.{u, v}.mpr hX
    have hY' : Cardinal.lift.{u, v} #Y < (𝔠 : Cardinal.{max u v}) := by
      simpa [lift_continuum] using lift_lt.{v, u}.mpr hY
    exact mul_lt_of_lt aleph0_le_continuum hX' hY'

/-- The open extension has cardinality less than `𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_openExtension_iff :
    #(OpenExtension X) < (𝔠 : Cardinal.{u}) ↔ #X < 𝔠 := by
  refine ⟨fun h ↦ (mk_le_of_injective OpenExtension.some_injective).trans_lt h, fun hX ↦ ?_⟩
  change #(Option X) < 𝔠
  rw [mk_option]
  exact add_lt_of_lt aleph0_le_continuum hX (one_lt_aleph0.trans_le aleph0_le_continuum)

/-- The closed extension has cardinality less than `𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_closedExtension_iff :
    #(ClosedExtension X) < (𝔠 : Cardinal.{u}) ↔ #X < 𝔠 := by
  refine ⟨fun h ↦ (mk_le_of_injective ClosedExtension.some_injective).trans_lt h, fun hX ↦ ?_⟩
  change #(Option X) < 𝔠
  rw [mk_option]
  exact add_lt_of_lt aleph0_le_continuum hX (one_lt_aleph0.trans_le aleph0_le_continuum)

/-- The one-point compactification has cardinality less than `𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_onePoint_iff :
    #(OnePoint X) < (𝔠 : Cardinal.{u}) ↔ #X < 𝔠 := by
  refine ⟨fun h ↦ (mk_le_of_injective OnePoint.coe_injective).trans_lt h, fun hX ↦ ?_⟩
  change #(Option X) < 𝔠
  rw [mk_option]
  exact add_lt_of_lt aleph0_le_continuum hX (one_lt_aleph0.trans_le aleph0_le_continuum)

/-- The closed-point wedge of two spaces of cardinality less than `𝔠` has cardinality less than
`𝔠`. -/
theorem cardinalityLessThanContinuum_wedge [TopologicalSpace X] [TopologicalSpace Y]
    (hX : #X < (𝔠 : Cardinal.{u})) (hY : #Y < (𝔠 : Cardinal.{u})) :
    #(ClosedPointWedge X Y) < (𝔠 : Cardinal.{u}) := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    rw [mk_congr (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).toEquiv]
    exact (mk_le_of_surjective (wedgeAt_surjective _ _)).trans_lt
      (cardinalityLessThanContinuum_sum_iff.2 ⟨hX, hY⟩)
  · have : Subsingleton (ClosedPointWedge X Y) := ⟨by
      rintro (⟨h', _⟩ | ⟨_⟩) (⟨h'', _⟩ | ⟨_⟩)
      · exact (h h').elim
      · exact (h h').elim
      · exact (h h'').elim
      · rfl⟩
    exact (Cardinal.le_one_iff_subsingleton.mpr ‹_›).trans_lt
      (one_lt_aleph0.trans_le aleph0_le_continuum)

/-- When both summands have closed points, the closed-point wedge reflects having cardinality
less than `𝔠`. -/
theorem cardinalityLessThanContinuum_of_wedge [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : #(ClosedPointWedge X Y) < (𝔠 : Cardinal.{u})) :
    #X < (𝔠 : Cardinal.{u}) ∧ #Y < (𝔠 : Cardinal.{u}) := by
  rw [mk_congr (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).toEquiv] at h
  exact ⟨(mk_le_of_injective WedgeAt.inl_injective).trans_lt h,
    (mk_le_of_injective WedgeAt.inr_injective).trans_lt h⟩

end Cardinality

/-! ### Topological transfer theorems -/

section Topological

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem isEmbedding_of_leftInverse {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}
    (hfg : Function.LeftInverse g f) (hf : Continuous f) (hg : Continuous g) :
    IsEmbedding f :=
  ⟨⟨by
    apply le_antisymm
    · exact hf.le_induced
    · intro U hU
      refine ⟨g ⁻¹' U, hU.preimage hg, ?_⟩
      ext x; simp [hfg x]⟩, hfg.injective⟩

private theorem isEmbedding_prodMk_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (y₀ : Y) :
    IsEmbedding (fun x : X ↦ (x, y₀)) :=
  isEmbedding_of_leftInverse (fun _ ↦ rfl) (continuous_id.prodMk continuous_const) continuous_fst

private theorem isEmbedding_prodMk_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (x₀ : X) :
    IsEmbedding (fun y : Y ↦ (x₀, y)) :=
  isEmbedding_of_leftInverse (fun _ ↦ rfl) (continuous_const.prodMk continuous_id) continuous_snd

private theorem isEmbedding_const_pi :
    IsEmbedding (fun x : X ↦ fun _ : ℕ ↦ x) :=
  isEmbedding_of_leftInverse (fun _ ↦ rfl) (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply 0)

/-! ### Closed discrete subset of cardinality `𝔠` -/

private theorem closedDiscreteContinuum_of_isClosedEmbedding {f : X → Y}
    (hf : IsClosedEmbedding f)
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  refine ⟨f '' s, hf.isClosed_iff_image_isClosed.1 hs, hd.image hf.isInducing, ?_⟩
  rw [mk_image_eq hf.injective]
  exact hmk

private theorem isDiscrete_preimage_of_isEmbedding {f : X → Y} (hf : IsEmbedding f)
    {s : Set Y} (hd : IsDiscrete s) : IsDiscrete (f ⁻¹' s) := by
  rw [isDiscrete_iff_discreteTopology] at hd ⊢
  have hinj : Function.Injective (fun x : f ⁻¹' s ↦ (⟨f x.val, x.property⟩ : s)) :=
    fun a b h ↦ Subtype.ext (hf.injective (congrArg Subtype.val h))
  have hcont : Continuous (fun x : f ⁻¹' s ↦ (⟨f x.val, x.property⟩ : s)) :=
    (hf.continuous.comp continuous_subtypeVal).subtype_mk _
  exact discreteTopology_iff_isOpen_singleton.2 fun a ↦ by
    have hopen : IsOpen ({(⟨f a.val, a.property⟩ : s)} : Set s) := isOpen_discrete _
    have heq : ({a} : Set (f ⁻¹' s)) =
        (fun x : f ⁻¹' s ↦ (⟨f x.val, x.property⟩ : s)) ⁻¹' {⟨f a.val, a.property⟩} := by
      ext x; simp [hinj.eq_iff]
    rw [heq]
    exact hopen.preimage hcont

/-- A disjoint sum has a closed discrete subset of cardinality `𝔠` iff one of its summands does. -/
theorem closedDiscreteContinuum_sum_iff :
    (∃ s : Set (X ⊕ Y), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) ↔
      (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) ∨
      (∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) := by
  constructor
  · rintro ⟨s, hs, hd, hmk⟩
    have h1c : IsClosed (Sum.inl ⁻¹' s) := hs.preimage continuous_inl
    have h2c : IsClosed (Sum.inr ⁻¹' s) := hs.preimage continuous_inr
    have h1d : IsDiscrete (Sum.inl ⁻¹' s) :=
      isDiscrete_preimage_of_isEmbedding IsClosedEmbedding.inl.isEmbedding hd
    have h2d : IsDiscrete (Sum.inr ⁻¹' s) :=
      isDiscrete_preimage_of_isEmbedding IsClosedEmbedding.inr.isEmbedding hd
    by_contra h
    have h1 : ¬∃ t : Set X, IsClosed t ∧ IsDiscrete t ∧ (𝔠 : Cardinal.{u}) ≤ #t :=
      fun ht ↦ h (Or.inl ht)
    have h2 : ¬∃ t : Set Y, IsClosed t ∧ IsDiscrete t ∧ (𝔠 : Cardinal.{u}) ≤ #t :=
      fun ht ↦ h (Or.inr ht)
    have hlt1 : #(Sum.inl ⁻¹' s) < (𝔠 : Cardinal.{u}) :=
      lt_of_not_ge fun hge ↦ h1 ⟨Sum.inl ⁻¹' s, h1c, h1d, hge⟩
    have hlt2 : #(Sum.inr ⁻¹' s) < (𝔠 : Cardinal.{u}) :=
      lt_of_not_ge fun hge ↦ h2 ⟨Sum.inr ⁻¹' s, h2c, h2d, hge⟩
    have hle : #s ≤ #(Sum.inl ⁻¹' s) + #(Sum.inr ⁻¹' s) := by
      let g : (Sum.inl ⁻¹' s) ⊕ (Sum.inr ⁻¹' s) → s := fun z ↦ match z with
        | Sum.inl ⟨x, hx⟩ => ⟨Sum.inl x, hx⟩
        | Sum.inr ⟨y, hy⟩ => ⟨Sum.inr y, hy⟩
      have hg : Function.Surjective g := by
        rintro ⟨x | y, hxy⟩
        · exact ⟨Sum.inl ⟨x, hxy⟩, rfl⟩
        · exact ⟨Sum.inr ⟨y, hxy⟩, rfl⟩
      simpa [mk_sum] using mk_le_of_surjective hg
    exact (hle.trans_lt (add_lt_of_lt aleph0_le_continuum hlt1 hlt2)).not_ge hmk
  · rintro (h | h)
    · exact closedDiscreteContinuum_of_isClosedEmbedding IsClosedEmbedding.inl h
    · exact closedDiscreteContinuum_of_isClosedEmbedding IsClosedEmbedding.inr h

/-- If `X` has a closed discrete subset of cardinality `𝔠` and `Y` has a closed point, then
`X × Y` has a closed discrete subset of cardinality `𝔠`. -/
theorem closedDiscreteContinuum_prod_left [hY : HasClosedPoint Y]
    (hX : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (X × Y), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  obtain ⟨y₀, hy₀⟩ := hY.exists_isClosed
  have hemb : IsClosedEmbedding (fun x : X ↦ (x, y₀)) :=
    ⟨isEmbedding_prodMk_left y₀, by
      have : range (fun x : X ↦ (x, y₀)) = Set.univ ×ˢ ({y₀} : Set Y) := by
        ext ⟨x, y⟩; simp [eq_comm]
      rw [this]
      exact isClosed_univ.prod hy₀⟩
  exact closedDiscreteContinuum_of_isClosedEmbedding hemb hX

/-- If `Y` has a closed discrete subset of cardinality `𝔠` and `X` has a closed point, then
`X × Y` has a closed discrete subset of cardinality `𝔠`. -/
theorem closedDiscreteContinuum_prod_right [hX : HasClosedPoint X]
    (hY : ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (X × Y), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  obtain ⟨x₀, hx₀⟩ := hX.exists_isClosed
  have hemb : IsClosedEmbedding (fun y : Y ↦ (x₀, y)) :=
    ⟨isEmbedding_prodMk_right x₀, by
      have : range (fun y : Y ↦ (x₀, y)) = ({x₀} : Set X) ×ˢ Set.univ := by
        ext ⟨x, y⟩; simp [eq_comm]
      rw [this]
      exact hx₀.prod isClosed_univ⟩
  exact closedDiscreteContinuum_of_isClosedEmbedding hemb hY

/-- The closed extension preserves having a closed discrete subset of cardinality `𝔠`. -/
theorem closedDiscreteContinuum_closedExtension
    (hX : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s :=
  closedDiscreteContinuum_of_isClosedEmbedding ClosedExtension.isClosedEmbedding_some hX

/-- The open extension never has a closed discrete subset of cardinality `𝔠` (it is compact). -/
theorem not_closedDiscreteContinuum_openExtension :
    ¬∃ s : Set (OpenExtension X), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  rintro ⟨s, hs, hd, hmk⟩
  have hfin : s.Finite := by
    have : DiscreteTopology s := hd.to_subtype
    have hopen : ∀ x : s, ∃ U : Set (OpenExtension X), IsOpen U ∧ U ∩ s = {x.val} := fun x ↦ by
      have h1 : IsOpen ({x} : Set s) := isOpen_discrete _
      rw [isOpen_induced_iff] at h1
      obtain ⟨U, hU, hUs⟩ := h1
      refine ⟨U, hU, ?_⟩
      ext y
      constructor
      · rintro ⟨hyU, hys⟩
        have : (⟨y, hys⟩ : s) ∈ ({x} : Set s) := hUs ▸ hyU
        exact congrArg Subtype.val this
      · rintro rfl
        have : (⟨x.val, x.property⟩ : s) ∈ Subtype.val ⁻¹' U := by
          rw [hUs]; rfl
        exact ⟨this, x.property⟩
    choose U hU_open hU_inter using hopen
    obtain ⟨t, ht⟩ := hs.isCompact.elim_finite_subcover U hU_open fun y hy ↦
      mem_iUnion.2 ⟨⟨y, hy⟩, by
        have : y ∈ U ⟨y, hy⟩ ∩ s := by rw [hU_inter]; rfl
        exact this.1⟩
    refine (t.finite_toSet.image Subtype.val).subset fun y hy ↦ ?_
    obtain ⟨x, hx, hyU⟩ := mem_iUnion₂.1 (ht hy)
    have hyx : y = x.val := by
      have : y ∈ U x ∩ s := ⟨hyU, hy⟩
      rwa [hU_inter] at this
    exact ⟨x, hx, hyx.symm⟩
  have hlt : #s < ℵ₀ := lt_aleph0_iff_set_finite.2 hfin
  exact (hlt.trans aleph0_lt_continuum).not_ge hmk

/-- If `X` has a closed point and a closed discrete subset of cardinality `𝔠`, then so does
`ℕ → X`. -/
theorem closedDiscreteContinuum_power [hX : HasClosedPoint X]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (ℕ → X), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  obtain ⟨x₀, hx₀⟩ := hX.exists_isClosed
  let f : X → (ℕ → X) := fun x n ↦ if n = 0 then x else x₀
  have hf_cont : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simp only [f, hn, ↓reduceIte]; exact continuous_id
    · simp only [f, hn, ↓reduceIte]; exact continuous_const
  have hf_emb : IsEmbedding f :=
    isEmbedding_of_leftInverse (fun x ↦ by simp [f]) hf_cont (continuous_apply 0)
  have hf_range : range f = ⋂ (n : ℕ) (_ : n ≠ 0), (fun g : ℕ → X ↦ g n) ⁻¹' {x₀} := by
    ext g
    simp only [mem_range, mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨x, rfl⟩ n hn
      simp [f, hn]
    · intro hg
      refine ⟨g 0, funext fun n ↦ ?_⟩
      by_cases hn : n = 0
      · simp [f, hn]
      · simp [f, hn, hg n hn]
  have hf_closed : IsClosed (range f) := by
    rw [hf_range]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ hx₀.preimage (continuous_apply n)
  exact closedDiscreteContinuum_of_isClosedEmbedding ⟨hf_emb, hf_closed⟩ h

/-- The uniform cone preserves having a closed discrete subset of cardinality `𝔠`. -/
theorem closedDiscreteContinuum_uniformCone
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (UniformCone X), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s :=
  closedDiscreteContinuum_of_isClosedEmbedding UniformCone.isClosedEmbedding_base h

/-- When both summands have closed points, the closed-point wedge preserves having a closed
discrete subset of cardinality `𝔠` from the left summand. -/
theorem closedDiscreteContinuum_wedge_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  have hemb : IsClosedEmbedding (WedgeAt.inl (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inl (ClosedPointWedge.isClosed_canonicalBasepoint hY)
  exact closedDiscreteContinuum_of_isClosedEmbedding
    ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp hemb) h

/-- When both summands have closed points, the closed-point wedge preserves having a closed
discrete subset of cardinality `𝔠` from the right summand. -/
theorem closedDiscreteContinuum_wedge_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    ∃ s : Set (ClosedPointWedge X Y), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  have hemb : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inr (ClosedPointWedge.isClosed_canonicalBasepoint hX)
  exact closedDiscreteContinuum_of_isClosedEmbedding
    ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp hemb) h

/-! ### Contractibility -/

/-- Every open extension is contractible (its adjoined point is a specialization maximum). -/
theorem contractibleSpace_openExtension : ContractibleSpace (OpenExtension X) :=
  SpecializationContractions.contractible_of_extremum OpenExtension.point
    (.inl OpenExtension.specializes_point)

/-- Every closed extension is contractible (its adjoined point is a specialization minimum). -/
theorem contractibleSpace_closedExtension : ContractibleSpace (ClosedExtension X) :=
  SpecializationContractions.contractible_of_extremum ClosedExtension.point
    (.inr fun y ↦ specializes_iff_mem_closure.mpr <|
      by rw [ClosedExtension.dense_singleton_point.closure_eq]; exact mem_univ y)

/-- Every uniform cone is contractible via radial contraction to the apex. -/
theorem contractibleSpace_uniformCone : ContractibleSpace (UniformCone X) := by
  classical
  let Hfun : I × UniformCone X → UniformCone X := fun p ↦
    match p.2 with
    | none => UniformCone.apex
    | some (x, h) =>
      if ht : (1 - (p.1 : ℝ)) * h.val > 0 then
        UniformCone.of (x, ⟨(1 - (p.1 : ℝ)) * h.val, ht,
          (mul_le_of_le_one_left h.property.1.le (by linarith [unitInterval.nonneg p.1])).trans
            h.property.2⟩)
      else UniformCone.apex
  refine (contractible_iff_id_nullhomotopic (UniformCone X)).mpr ⟨UniformCone.apex, ⟨{
    toFun := Hfun
    continuous_toFun := by
      rw [continuous_iff_continuousAt]
      rintro ⟨t, z⟩
      cases z with
      | none =>
        change Tendsto Hfun (𝓝 (t, UniformCone.apex)) (𝓝 (Hfun (t, UniformCone.apex)))
        intro U hU
        rw [Filter.mem_map]
        obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset hU
        have hmem : {p : I × UniformCone X | UniformCone.height p.2 < ε} ∈
            𝓝 (t, UniformCone.apex) :=
          (isOpen_lt (UniformCone.continuous_height.comp continuous_snd) continuous_const).mem_nhds
            (by simpa using hε)
        filter_upwards [hmem] with ⟨t', z'⟩ hz'
        apply hstrip
        cases z' with
        | none => exact hε
        | some q =>
          change UniformCone.height (if ht : (1 - (t' : ℝ)) * q.2.val > 0 then
            UniformCone.of (q.1, ⟨(1 - (t' : ℝ)) * q.2.val, ht,
              (mul_le_of_le_one_left q.2.property.1.le
                (by linarith [unitInterval.nonneg t'])).trans q.2.property.2⟩)
            else UniformCone.apex) < ε
          split_ifs with ht'
          · rw [UniformCone.height_of]
            have hle : (1 - (t' : ℝ)) * q.2.val ≤ q.2.val :=
              mul_le_of_le_one_left q.2.property.1.le (by linarith [unitInterval.nonneg t'])
            exact hle.trans_lt hz'
          · exact hε
      | some q =>
        obtain ⟨x, h⟩ := q
        by_cases ht1 : (t : ℝ) = 1
        · change Tendsto Hfun (𝓝 (t, UniformCone.of (x, h)))
              (𝓝 (Hfun (t, UniformCone.of (x, h))))
          have hval : Hfun (t, UniformCone.of (x, h)) = UniformCone.apex := by
            simp [Hfun, UniformCone.of, ht1]
          rw [hval]
          intro U hU
          rw [Filter.mem_map]
          obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset hU
          have hmem : {p : I × UniformCone X | 1 - (p.1 : ℝ) < ε} ∈
              𝓝 (t, UniformCone.of (x, h)) :=
            (isOpen_lt (continuous_const.sub (continuous_subtypeVal.comp continuous_fst))
              continuous_const).mem_nhds (by simp [ht1, hε])
          filter_upwards [hmem] with ⟨t', z'⟩ ht'
          apply hstrip
          cases z' with
          | none => exact hε
          | some q' =>
            change UniformCone.height (if ht : (1 - (t' : ℝ)) * q'.2.val > 0 then
              UniformCone.of (q'.1, ⟨(1 - (t' : ℝ)) * q'.2.val, ht,
                (mul_le_of_le_one_left q'.2.property.1.le
                  (by linarith [unitInterval.nonneg t'])).trans q'.2.property.2⟩)
              else UniformCone.apex) < ε
            split_ifs with hpos
            · rw [UniformCone.height_of]
              calc (1 - (t' : ℝ)) * q'.2.val
                  ≤ (1 - (t' : ℝ)) * 1 :=
                    mul_le_mul_of_nonneg_left q'.2.property.2
                      (by linarith [unitInterval.le_one t'])
                _ = 1 - (t' : ℝ) := mul_one _
                _ < ε := ht'
            · exact hε
        · have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne (unitInterval.le_one t) ht1
          let Wset : Set (I × UniformCone X) :=
            {p | (p.1 : ℝ) < 1} ∩ Prod.snd ⁻¹' (range UniformCone.of)
          have hW_open : IsOpen Wset :=
            (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const).inter
              (UniformCone.isOpenEmbedding_of.isOpen_range.preimage continuous_snd)
          have hW_mem : Wset ∈ 𝓝 (t, UniformCone.of (x, h)) :=
            hW_open.mem_nhds ⟨ht_lt, ⟨(x, h), rfl⟩⟩
          have hcont_on : ContinuousOn Hfun Wset := by
            intro p hp
            rcases p with ⟨t', z'⟩
            rcases hp with ⟨ht'1, ⟨⟨x', h'⟩, rfl⟩⟩
            have hpos' : 0 < (1 - (t' : ℝ)) * h'.val := mul_pos (sub_pos.2 ht'1) h'.property.1
            rw [ContinuousWithinAt]
            intro U hU
            have hU' : U ∈ 𝓝 (UniformCone.of (x', ⟨(1 - (t' : ℝ)) * h'.val, hpos',
                (mul_le_of_le_one_left h'.property.1.le
                  (by linarith [unitInterval.nonneg t'])).trans h'.property.2⟩)) := by
              simpa [Hfun, UniformCone.of, hpos'] using hU
            have hpre := UniformCone.continuous_of.continuousAt.preimage_mem_nhds hU'
            rw [nhds_prod_eq] at hpre
            obtain ⟨V₁, hV₁, V₂, hV₂, hV12⟩ := Filter.mem_prod_iff.1 hpre
            have hmul_cont : Continuous (fun q : I × ConeHeight ↦
                (1 - (q.1 : ℝ)) * q.2.val) :=
              (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
                (continuous_subtypeVal.comp continuous_snd)
            rw [nhds_subtype_eq_comap] at hV₂
            obtain ⟨S, hS, hSV₂⟩ := hV₂
            have hS_pre : (fun q : I × ConeHeight ↦ (1 - (q.1 : ℝ)) * q.2.val) ⁻¹' S ∈
                𝓝 (t', h') :=
              hmul_cont.continuousAt.preimage_mem_nhds hS
            rw [nhds_prod_eq] at hS_pre
            obtain ⟨T₁, hT₁, T₂, hT₂, hT12⟩ := Filter.mem_prod_iff.1 hS_pre
            have hopen_of : UniformCone.of '' (V₁ ×ˢ T₂) ∈ 𝓝 (UniformCone.of (x', h')) :=
              UniformCone.isOpenEmbedding_of.image_mem_nhds.2 (prod_mem_nhds hV₁ hT₂)
            have hnhds : (T₁ ∩ {s : I | (s : ℝ) < 1}) ×ˢ (UniformCone.of '' (V₁ ×ˢ T₂)) ∈
                𝓝 (t', UniformCone.of (x', h')) :=
              prod_mem_nhds
                (Filter.inter_mem hT₁
                  ((isOpen_lt continuous_subtypeVal continuous_const).mem_nhds ht'1))
                hopen_of
            rw [Filter.mem_map]
            refine Filter.mem_of_superset (mem_nhdsWithin_of_mem_nhds hnhds) ?_
            rintro ⟨s, w⟩ ⟨⟨hsT₁, hs1⟩, ⟨⟨x'', h''⟩, ⟨hx''V₁, hh''T₂⟩, rfl⟩⟩
            have hpos'' : 0 < (1 - (s : ℝ)) * h''.val := mul_pos (sub_pos.2 hs1) h''.property.1
            simp only [mem_preimage, Hfun, UniformCone.of, hpos'', ↓reduceDIte]
            apply hV12
            exact ⟨hx''V₁, hSV₂ (hT12 (show (s, h'') ∈ T₁ ×ˢ T₂ from ⟨hsT₁, hh''T₂⟩))⟩
          exact hcont_on.continuousAt hW_mem
    map_zero_left := fun z ↦ by
      cases z with
      | none => rfl
      | some q =>
        obtain ⟨x, h⟩ := q
        simp [Hfun, UniformCone.of, h.property.1]
        rfl
    map_one_left := fun z ↦ by
      cases z with
      | none => rfl
      | some q => simp [Hfun, UniformCone.of]; rfl }⟩⟩

/-- A countable power `ℕ → X` is contractible iff `X` is contractible. -/
theorem contractibleSpace_power_iff : ContractibleSpace (ℕ → X) ↔ ContractibleSpace X := by
  constructor
  · intro h
    have hr : Continuous (fun f : ℕ → X ↦ f 0) := continuous_apply 0
    have hs : Continuous (fun x : X ↦ fun _ : ℕ ↦ x) := continuous_pi fun _ ↦ continuous_id
    obtain ⟨f₀, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic (ℕ → X)).mp h
    refine (contractible_iff_id_nullhomotopic X).mpr ⟨f₀ 0, ⟨{
      toFun := fun p ↦ H (p.1, fun _ ↦ p.2) 0
      continuous_toFun :=
        hr.comp (H.continuous.comp (continuous_fst.prodMk (hs.comp continuous_snd)))
      map_zero_left := fun x ↦ by
        simp [congrFun (H.apply_zero (fun _ ↦ x)) 0]
      map_one_left := fun x ↦ by
        simp [congrFun (H.apply_one (fun _ ↦ x)) 0] }⟩⟩
  · intro h
    obtain ⟨x₀, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic X).mp h
    refine (contractible_iff_id_nullhomotopic (ℕ → X)).mpr ⟨fun _ ↦ x₀, ⟨{
      toFun := fun p n ↦ H (p.1, p.2 n)
      continuous_toFun := continuous_pi fun n ↦
        H.continuous.comp (continuous_fst.prodMk ((continuous_apply n).comp continuous_snd))
      map_zero_left := fun f ↦ funext fun n ↦ H.map_zero_left (f n)
      map_one_left := fun f ↦ funext fun n ↦ H.map_one_left (f n) }⟩⟩

/-! ### Closed points -/

/-- A disjoint sum has a closed point iff one of its summands does. -/
theorem hasClosedPoint_sum_iff :
    HasClosedPoint (X ⊕ Y) ↔ HasClosedPoint X ∨ HasClosedPoint Y := by
  constructor
  · rintro ⟨x | y, h⟩
    · left
      refine ⟨x, ?_⟩
      have heq : ({x} : Set X) = Sum.inl ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) := by ext; simp
      rw [heq]
      exact h.preimage continuous_inl
    · right
      refine ⟨y, ?_⟩
      have heq : ({y} : Set Y) = Sum.inr ⁻¹' ({Sum.inr y} : Set (X ⊕ Y)) := by ext; simp
      rw [heq]
      exact h.preimage continuous_inr
  · rintro (h | h)
    · exact hasClosedPoint_sum_left
    · exact hasClosedPoint_sum_right

/-- A product has a closed point iff both factors do. -/
theorem hasClosedPoint_prod_iff :
    HasClosedPoint (X × Y) ↔ HasClosedPoint X ∧ HasClosedPoint Y := by
  constructor
  · rintro ⟨⟨x, y⟩, h⟩
    refine ⟨⟨x, ?_⟩, ⟨y, ?_⟩⟩
    · have : ({x} : Set X) = (fun x' ↦ (x', y)) ⁻¹' {(x, y)} := by ext; simp
      rw [this]
      exact h.preimage (continuous_id.prodMk continuous_const)
    · have : ({y} : Set Y) = (fun y' ↦ (x, y')) ⁻¹' {(x, y)} := by ext; simp
      rw [this]
      exact h.preimage (continuous_const.prodMk continuous_id)
  · rintro ⟨_, _⟩
    exact hasClosedPoint_prod

/-- The closed extension of a nonempty space has a closed point iff the base space does. -/
theorem hasClosedPoint_closedExtension_iff [Nonempty X] :
    HasClosedPoint (ClosedExtension X) ↔ HasClosedPoint X := by
  constructor
  · rintro ⟨z, hz⟩
    cases z with
    | point =>
      obtain ⟨x₀⟩ := ‹Nonempty X›
      have hne : (ClosedExtension.some x₀ : ClosedExtension X) ∈
          closure ({ClosedExtension.point} : Set (ClosedExtension X)) := by
        rw [ClosedExtension.dense_singleton_point.closure_eq]
        exact mem_univ _
      rw [hz.closure_eq, mem_singleton_iff] at hne
      exact (Option.some_ne_none x₀ hne).elim
    | coe x =>
      refine ⟨x, ?_⟩
      have : ({x} : Set X) = ClosedExtension.some ⁻¹' {ClosedExtension.some x} := by ext; simp
      rw [this]
      exact hz.preimage ClosedExtension.continuous_some
  · intro _
    exact hasClosedPoint_closedExtension

/-- A countable power has a closed point iff the base space does. -/
theorem hasClosedPoint_power_iff :
    HasClosedPoint (ℕ → X) ↔ HasClosedPoint X := by
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f 0, ?_⟩
    have : ({f 0} : Set X) = (fun x : X ↦ Function.update f 0 x) ⁻¹' {f} := by
      ext x
      simp only [mem_singleton_iff, mem_preimage]
      constructor
      · rintro rfl; exact Function.update_eq_self 0 f
      · intro h; simpa using congrFun h 0
    rw [this]
    refine hf.preimage (continuous_pi fun n ↦ ?_)
    by_cases hn : n = 0
    · subst hn
      simp only [Function.update_self]; exact continuous_id
    · simp only [Function.update_of_ne hn]; exact continuous_const
  · rintro ⟨x, hx⟩
    refine ⟨fun _ ↦ x, ?_⟩
    have : ({fun _ : ℕ ↦ x} : Set (ℕ → X)) = ⋂ n : ℕ, (fun f : ℕ → X ↦ f n) ⁻¹' {x} := by
      ext f
      simp [funext_iff]
    rw [this]
    exact isClosed_iInter fun n ↦ hx.preimage (continuous_apply n)

/-! ### Almost discrete spaces -/

private theorem isOpen_singleton_inl_iff (x : X) :
    IsOpen ({Sum.inl x} : Set (X ⊕ Y)) ↔ IsOpen ({x} : Set X) := by
  rw [isOpen_sum_iff]
  have h1 : Sum.inl ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) = {x} := by ext; simp
  have h2 : Sum.inr ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) = ∅ := by ext; simp
  simp [h1, h2]

private theorem isOpen_singleton_inr_iff (y : Y) :
    IsOpen ({Sum.inr y} : Set (X ⊕ Y)) ↔ IsOpen ({y} : Set Y) := by
  rw [isOpen_sum_iff]
  have h1 : Sum.inl ⁻¹' ({Sum.inr y} : Set (X ⊕ Y)) = ∅ := by ext; simp
  have h2 : Sum.inr ⁻¹' ({Sum.inr y} : Set (X ⊕ Y)) = {y} := by ext; simp
  simp [h1, h2]

/-- The disjoint sum of an almost discrete space and a discrete space is almost discrete. -/
theorem almostDiscreteSpace_sum_of_left [hX : AlmostDiscreteSpace X] [DiscreteTopology Y] :
    AlmostDiscreteSpace (X ⊕ Y) := by
  obtain ⟨p, hp, hiso⟩ := hX.exists_not_isOpen_singleton
  refine ⟨Sum.inl p, by rwa [isOpen_singleton_inl_iff], fun z hz ↦ ?_⟩
  cases z with
  | inl x =>
    rw [isOpen_singleton_inl_iff]
    exact hiso x fun h ↦ hz (congrArg Sum.inl h)
  | inr y =>
    rw [isOpen_singleton_inr_iff]
    exact isOpen_discrete _

/-- The disjoint sum of a discrete space and an almost discrete space is almost discrete. -/
theorem almostDiscreteSpace_sum_of_right [DiscreteTopology X] [hY : AlmostDiscreteSpace Y] :
    AlmostDiscreteSpace (X ⊕ Y) := by
  obtain ⟨p, hp, hiso⟩ := hY.exists_not_isOpen_singleton
  refine ⟨Sum.inr p, by rwa [isOpen_singleton_inr_iff], fun z hz ↦ ?_⟩
  cases z with
  | inl x =>
    rw [isOpen_singleton_inl_iff]
    exact isOpen_discrete _
  | inr y =>
    rw [isOpen_singleton_inr_iff]
    exact hiso y fun h ↦ hz (congrArg Sum.inr h)

/-- A disjoint sum is almost discrete iff one summand is almost discrete and the other is
discrete. -/
theorem almostDiscreteSpace_sum_iff :
    AlmostDiscreteSpace (X ⊕ Y) ↔
      (AlmostDiscreteSpace X ∧ DiscreteTopology Y) ∨
      (DiscreteTopology X ∧ AlmostDiscreteSpace Y) := by
  constructor
  · rintro ⟨p, hp, hiso⟩
    cases p with
    | inl x =>
      left
      refine ⟨⟨x, (isOpen_singleton_inl_iff x).not.1 hp, fun x' hx' ↦
          (isOpen_singleton_inl_iff x').1 (hiso (Sum.inl x') (by simp [hx']))⟩,
        discreteTopology_iff_isOpen_singleton.2 fun y ↦
          (isOpen_singleton_inr_iff y).1 (hiso (Sum.inr y) (by simp))⟩
    | inr y =>
      right
      refine ⟨discreteTopology_iff_isOpen_singleton.2 fun x ↦
          (isOpen_singleton_inl_iff x).1 (hiso (Sum.inl x) (by simp)),
        ⟨y, (isOpen_singleton_inr_iff y).not.1 hp, fun y' hy' ↦
          (isOpen_singleton_inr_iff y').1 (hiso (Sum.inr y') (by simp [hy']))⟩⟩
  · rintro (⟨_, _⟩ | ⟨_, _⟩)
    · exact almostDiscreteSpace_sum_of_left
    · exact almostDiscreteSpace_sum_of_right

/-- A product of a non-discrete space with a nontrivial space is not almost discrete. -/
theorem not_almostDiscreteSpace_prod_left (hX : ¬DiscreteTopology X) [Nontrivial Y] :
    ¬AlmostDiscreteSpace (X × Y) := by
  rw [discreteTopology_iff_isOpen_singleton] at hX
  push Not at hX
  obtain ⟨x, hx⟩ := hX
  obtain ⟨y₁, y₂, hne⟩ := exists_pair_ne Y
  rintro ⟨p, -, hiso⟩
  have hnot : ∀ y : Y, ¬IsOpen ({(x, y)} : Set (X × Y)) := fun y hopen ↦ by
    apply hx
    have : ({x} : Set X) = (fun x' ↦ (x', y)) ⁻¹' {(x, y)} := by ext; simp
    rw [this]
    exact hopen.preimage (continuous_id.prodMk continuous_const)
  by_cases h1 : (x, y₁) = p
  · exact hnot y₂ (hiso (x, y₂) fun h2 ↦ hne (congrArg Prod.snd (h1.trans h2.symm)))
  · exact hnot y₁ (hiso (x, y₁) h1)

/-- A product of a nontrivial space with a non-discrete space is not almost discrete. -/
theorem not_almostDiscreteSpace_prod_right [Nontrivial X] (hY : ¬DiscreteTopology Y) :
    ¬AlmostDiscreteSpace (X × Y) := by
  rw [discreteTopology_iff_isOpen_singleton] at hY
  push Not at hY
  obtain ⟨y, hy⟩ := hY
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  rintro ⟨p, -, hiso⟩
  have hnot : ∀ x : X, ¬IsOpen ({(x, y)} : Set (X × Y)) := fun x hopen ↦ by
    apply hy
    have : ({y} : Set Y) = (fun y' ↦ (x, y')) ⁻¹' {(x, y)} := by ext; simp
    rw [this]
    exact hopen.preimage (continuous_const.prodMk continuous_id)
  by_cases h1 : (x₁, y) = p
  · exact hnot x₂ (hiso (x₂, y) fun h2 ↦ hne (congrArg Prod.fst (h1.trans h2.symm)))
  · exact hnot x₁ (hiso (x₁, y) h1)

/-- The open extension of a nonempty space is almost discrete iff the base space is discrete. -/
theorem almostDiscreteSpace_openExtension_iff [Nonempty X] :
    AlmostDiscreteSpace (OpenExtension X) ↔ DiscreteTopology X := by
  have hnot_pt : ¬IsOpen ({OpenExtension.point} : Set (OpenExtension X)) := by
    intro h
    rw [OpenExtension.isOpen_iff] at h
    have huniv : ({OpenExtension.point} : Set (OpenExtension X)) = Set.univ := h.2 rfl
    obtain ⟨x₀⟩ := ‹Nonempty X›
    have : OpenExtension.some x₀ ∈ ({OpenExtension.point} : Set (OpenExtension X)) :=
      huniv.symm ▸ mem_univ _
    exact Option.some_ne_none x₀ this
  constructor
  · rintro ⟨p, hp, hiso⟩
    have hpeq : p = OpenExtension.point := by
      by_contra hne
      exact hnot_pt (hiso OpenExtension.point (Ne.symm hne))
    subst hpeq
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hopen := hiso (OpenExtension.some x) (Option.some_ne_none x)
    have : ({x} : Set X) = OpenExtension.some ⁻¹' {OpenExtension.some x} := by ext; simp
    rw [this]
    exact hopen.preimage OpenExtension.continuous_some
  · intro _
    refine ⟨OpenExtension.point, hnot_pt, fun z hz ↦ ?_⟩
    cases z with
    | point => exact (hz rfl).elim
    | coe x =>
      simpa only [image_singleton] using
        OpenExtension.isOpenEmbedding_some.isOpenMap _ (isOpen_discrete {x})

/-- The closed extension of a nontrivial space is never almost discrete. -/
theorem not_almostDiscreteSpace_closedExtension [Nontrivial X] :
    ¬AlmostDiscreteSpace (ClosedExtension X) := by
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  have hnot : ∀ x : X, ¬IsOpen ({ClosedExtension.some x} : Set (ClosedExtension X)) := fun x h ↦ by
    rw [ClosedExtension.isOpen_iff] at h
    have hpt : ClosedExtension.point ∈ ({ClosedExtension.some x} : Set (ClosedExtension X)) :=
      h.2 ⟨ClosedExtension.some x, rfl⟩
    exact Option.some_ne_none x hpt.symm
  rintro ⟨p, -, hiso⟩
  by_cases h1 : ClosedExtension.some x₁ = p
  · exact hnot x₂ (hiso (ClosedExtension.some x₂) fun h2 ↦
      hne (Option.some_injective _ (h1.trans h2.symm)))
  · exact hnot x₁ (hiso (ClosedExtension.some x₁) h1)

/-- The countable power of a nontrivial space is never almost discrete (no point is isolated). -/
theorem not_almostDiscreteSpace_power [Nontrivial X] :
    ¬AlmostDiscreteSpace (ℕ → X) := by
  classical
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  have hnot : ∀ f : ℕ → X, ¬IsOpen ({f} : Set (ℕ → X)) := fun f hf ↦ by
    rw [isOpen_pi_iff] at hf
    obtain ⟨J, u, hu, hsub⟩ := hf f rfl
    let n : ℕ := (J.sup id) + 1
    have hn : n ∉ J := fun hmem ↦
      Nat.not_succ_le_self (J.sup id) (Finset.le_sup (f := id) hmem)
    let y : X := if f n = x₁ then x₂ else x₁
    have hy : y ≠ f n := by
      dsimp only [y]
      split_ifs with h
      · exact h ▸ hne.symm
      · exact Ne.symm h
    let g : ℕ → X := Function.update f n y
    have hg : g ∈ Set.pi (J : Set ℕ) u := fun i hi ↦ by
      have hne' : i ≠ n := fun heq ↦ hn (heq ▸ hi)
      simpa [g, Function.update, hne'] using (hu i hi).2
    have hgf : g = f := hsub hg
    exact hy (by simpa [g] using congrFun hgf n)
  rintro ⟨p, -, hiso⟩
  let q : ℕ → X := fun n ↦ if p n = x₁ then x₂ else x₁
  have hqp : q ≠ p := fun h ↦ by
    have h0 := congrFun h 0
    dsimp only [q] at h0
    split_ifs at h0 with hc
    · exact hne (hc.symm.trans h0.symm)
    · exact hc h0.symm
  exact hnot q (hiso q hqp)

/-! ### Hereditary connectedness -/

/-- A disjoint sum of two nonempty spaces is not hereditarily connected. -/
theorem not_hereditarilyConnectedSpace_sum {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ¬HereditarilyConnectedSpace (X ⊕ Y) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  rcases h.subset_or_subset (isOpen_range_inl (X := X) (Y := Y))
      (isOpen_range_inr (X := X) (Y := Y)) with hsub | hsub
  · obtain ⟨y', hy'⟩ := hsub ⟨x, rfl⟩
    exact Sum.inl_ne_inr hy'.symm
  · obtain ⟨x', hx'⟩ := hsub ⟨y, rfl⟩
    exact Sum.inl_ne_inr hx'

/-- Hereditary connectedness is inherited by subspaces via embeddings. -/
private theorem hereditarilyConnectedSpace_of_isEmbedding {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [hY : HereditarilyConnectedSpace Y] : HereditarilyConnectedSpace X := by
  rw [hereditarilyConnectedSpace_iff_isChain_isOpen]
  intro u hu v hv _
  change IsOpen u at hu
  change IsOpen v at hv
  rw [hf.isInducing.isOpen_iff] at hu hv
  obtain ⟨U, hU, rfl⟩ := hu
  obtain ⟨V, hV, rfl⟩ := hv
  rcases hY.subset_or_subset hU hV with hUV | hVU
  · exact Or.inl (preimage_mono hUV)
  · exact Or.inr (preimage_mono hVU)

/-- A product of nonempty spaces is hereditarily connected only if both factors are. -/
theorem hereditarilyConnectedSpace_of_prod {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y]
    [HereditarilyConnectedSpace (X × Y)] :
    HereditarilyConnectedSpace X ∧ HereditarilyConnectedSpace Y := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact ⟨hereditarilyConnectedSpace_of_isEmbedding (isEmbedding_prodMk_left y₀),
    hereditarilyConnectedSpace_of_isEmbedding (isEmbedding_prodMk_right x₀)⟩

/-- A countable power is hereditarily connected only if the base space is. -/
theorem hereditarilyConnectedSpace_of_power [HereditarilyConnectedSpace (ℕ → X)] :
    HereditarilyConnectedSpace X :=
  hereditarilyConnectedSpace_of_isEmbedding isEmbedding_const_pi

/-! ### Weight at most `𝔠` -/

private theorem weightAtMostContinuum_of_isEmbedding {f : X → Y} (hf : IsEmbedding f)
    [hY : WeightAtMostContinuum Y] : WeightAtMostContinuum X := by
  obtain ⟨B, hB, hcard⟩ := hY.out
  refine ⟨(fun U ↦ f ⁻¹' U) '' B, ?_, (mk_image_le).trans hcard⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hU, rfl⟩
    exact (hB.isOpen hU).preimage hf.continuous
  · intro x U hxU hU
    rw [hf.isInducing.isOpen_iff] at hU
    obtain ⟨V, hV, rfl⟩ := hU
    obtain ⟨W, hWB, hfxW, hWV⟩ := hB.exists_subset_of_mem_open hxU hV
    exact ⟨f ⁻¹' W, ⟨W, hWB, rfl⟩, hfxW, preimage_mono hWV⟩

/-- The open extension has weight at most `𝔠` iff the base space does. -/
theorem weightAtMostContinuum_openExtension_iff :
    WeightAtMostContinuum (OpenExtension X) ↔ WeightAtMostContinuum X := by
  constructor
  · intro _
    exact weightAtMostContinuum_of_isEmbedding OpenExtension.isOpenEmbedding_some.isEmbedding
  · rintro ⟨B, hB, hcard⟩
    let B' : Set (Set (OpenExtension X)) :=
      insert Set.univ ((fun U ↦ OpenExtension.some '' U) '' B)
    refine ⟨B', ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ (rfl | ⟨U, hU, rfl⟩)
        · exact isOpen_univ
        · exact OpenExtension.isOpenEmbedding_some.isOpenMap U (hB.isOpen hU)
      · intro z U hz hU
        cases z with
        | point =>
          rw [OpenExtension.isOpen_iff] at hU
          exact ⟨Set.univ, mem_insert _ _, mem_univ _, by rw [hU.2 hz]⟩
        | coe x =>
          have hpre : IsOpen (OpenExtension.some ⁻¹' U) := hU.preimage OpenExtension.continuous_some
          obtain ⟨V, hVB, hxV, hVU⟩ := hB.exists_subset_of_mem_open hz hpre
          refine ⟨OpenExtension.some '' V, mem_insert_of_mem _ ⟨V, hVB, rfl⟩, ⟨x, hxV, rfl⟩, ?_⟩
          rintro _ ⟨y, hyV, rfl⟩
          exact hVU hyV
    · calc #B' ≤ #((fun U ↦ OpenExtension.some '' U) '' B) + 1 := mk_insert_le
        _ ≤ #B + 1 := add_le_add_left mk_image_le 1
        _ ≤ 𝔠 + 𝔠 := add_le_add hcard (one_le_aleph0.trans aleph0_le_continuum)
        _ = 𝔠 := add_eq_self aleph0_le_continuum

/-- The closed extension has weight at most `𝔠` iff the base space does. -/
theorem weightAtMostContinuum_closedExtension_iff :
    WeightAtMostContinuum (ClosedExtension X) ↔ WeightAtMostContinuum X := by
  constructor
  · intro _
    exact weightAtMostContinuum_of_isEmbedding ClosedExtension.isClosedEmbedding_some.isEmbedding
  · rintro ⟨B, hB, hcard⟩
    let B' : Set (Set (ClosedExtension X)) :=
      insert {ClosedExtension.point}
        ((fun U ↦ insert ClosedExtension.point (ClosedExtension.some '' U)) '' B)
    refine ⟨B', ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro _ (rfl | ⟨U, hU, rfl⟩)
        · exact ClosedExtension.isOpen_singleton_point
        · rw [ClosedExtension.isOpen_iff]
          refine ⟨?_, fun _ ↦ mem_insert _ _⟩
          have : ClosedExtension.some ⁻¹'
              insert ClosedExtension.point (ClosedExtension.some '' U) = U := by
            ext x; simp
          rw [this]
          exact hB.isOpen hU
      · intro z U hz hU
        cases z with
        | point =>
          exact ⟨{ClosedExtension.point}, mem_insert _ _, rfl, singleton_subset_iff.2 hz⟩
        | coe x =>
          have hpre : IsOpen (ClosedExtension.some ⁻¹' U) :=
            hU.preimage ClosedExtension.continuous_some
          obtain ⟨V, hVB, hxV, hVU⟩ := hB.exists_subset_of_mem_open hz hpre
          refine ⟨insert ClosedExtension.point (ClosedExtension.some '' V),
            mem_insert_of_mem _ ⟨V, hVB, rfl⟩, Or.inr ⟨x, hxV, rfl⟩, ?_⟩
          rintro _ (rfl | ⟨y, hyV, rfl⟩)
          · exact (ClosedExtension.isOpen_iff.1 hU).2 ⟨ClosedExtension.some x, hz⟩
          · exact hVU hyV
    · calc #B' ≤ #((fun U ↦ insert ClosedExtension.point (ClosedExtension.some '' U)) '' B) + 1 :=
            mk_insert_le
        _ ≤ #B + 1 := add_le_add_left mk_image_le 1
        _ ≤ 𝔠 + 𝔠 := add_le_add hcard (one_le_aleph0.trans aleph0_le_continuum)
        _ = 𝔠 := add_eq_self aleph0_le_continuum

/-- A countable power has weight at most `𝔠` only if the base space does. -/
theorem weightAtMostContinuum_of_power [WeightAtMostContinuum (ℕ → X)] :
    WeightAtMostContinuum X :=
  weightAtMostContinuum_of_isEmbedding isEmbedding_const_pi

/-! ### Countable tightness -/

private theorem countablyTightSpace_of_isEmbedding {f : X → Y} (hf : IsEmbedding f)
    [hY : CountablyTightSpace Y] : CountablyTightSpace X where
  out A x hx := by
    have hfx : f x ∈ closure (f '' A) := by
      rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
      exact hx
    obtain ⟨C, hCA, hCcnt, hfxC⟩ := hY.out (f '' A) (f x) hfx
    refine ⟨f ⁻¹' C, fun a ha ↦ ?_, hCcnt.preimage hf.injective, ?_⟩
    · obtain ⟨a', ha'A, ha'eq⟩ := hCA ha
      rwa [← hf.injective ha'eq]
    · rw [hf.isInducing.closure_eq_preimage_closure_image]
      have hsub : C ⊆ f '' (f ⁻¹' C) := fun y hy ↦ by
        obtain ⟨a, _, rfl⟩ := hCA hy
        exact ⟨a, hy, rfl⟩
      exact closure_mono hsub hfxC

/-- The open extension has countable tightness iff the base space does. -/
theorem countablyTightSpace_openExtension_iff :
    CountablyTightSpace (OpenExtension X) ↔ CountablyTightSpace X := by
  constructor
  · intro _
    exact countablyTightSpace_of_isEmbedding OpenExtension.isOpenEmbedding_some.isEmbedding
  · intro hX
    refine ⟨fun A z hz ↦ ?_⟩
    cases z with
    | point =>
      have hne : A.Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty] at hempty
        subst hempty
        simp at hz
      obtain ⟨a, ha⟩ := hne
      refine ⟨{a}, singleton_subset_iff.2 ha, countable_singleton a, ?_⟩
      exact OpenExtension.point_mem_closure (singleton_nonempty a)
    | coe x =>
      have hx : x ∈ closure (OpenExtension.some ⁻¹' A) := by
        have hind := (OpenExtension.isOpenEmbedding_some (X := X)).isEmbedding.isInducing
        rw [hind.closure_eq_preimage_closure_image]
        have hsub :
            OpenExtension.some '' (OpenExtension.some ⁻¹' A) = A \ {OpenExtension.point} := by
          ext w; cases w <;> simp
        rw [mem_preimage, hsub]
        rw [mem_closure_iff] at hz ⊢
        intro U hU hxU
        obtain ⟨w, hwU, hwA⟩ := hz (U ∩ range OpenExtension.some)
          (hU.inter OpenExtension.isOpenEmbedding_some.isOpen_range) ⟨hxU, ⟨x, rfl⟩⟩
        refine ⟨w, hwU.1, hwA, ?_⟩
        rintro rfl
        obtain ⟨y, hy⟩ := hwU.2
        exact Option.some_ne_none y hy
      obtain ⟨C, hCA, hCcnt, hxC⟩ := hX.out _ x hx
      refine ⟨OpenExtension.some '' C, image_subset_iff.2 hCA, hCcnt.image _, ?_⟩
      have hind := (OpenExtension.isOpenEmbedding_some (X := X)).isEmbedding.isInducing
      rw [hind.closure_eq_preimage_closure_image] at hxC
      exact hxC

/-- The closed extension has countable tightness iff the base space does. -/
theorem countablyTightSpace_closedExtension_iff :
    CountablyTightSpace (ClosedExtension X) ↔ CountablyTightSpace X := by
  constructor
  · intro _
    exact countablyTightSpace_of_isEmbedding ClosedExtension.isClosedEmbedding_some.isEmbedding
  · intro hX
    refine ⟨fun A z hz ↦ ?_⟩
    by_cases hpt : ClosedExtension.point ∈ A
    · refine ⟨{ClosedExtension.point}, singleton_subset_iff.2 hpt, countable_singleton _, ?_⟩
      rw [ClosedExtension.dense_singleton_point.closure_eq]
      exact mem_univ _
    · cases z with
      | point =>
        rw [mem_closure_iff] at hz
        obtain ⟨w, hw, hwA⟩ := hz {ClosedExtension.point} ClosedExtension.isOpen_singleton_point rfl
        exact (hpt (hw ▸ hwA)).elim
      | coe x =>
        have hA : A = ClosedExtension.some '' (ClosedExtension.some ⁻¹' A) := by
          ext w
          cases w with
          | point => simp [hpt]
          | coe y => simp
        have hx : x ∈ closure (ClosedExtension.some ⁻¹' A) := by
          have hind := (ClosedExtension.isClosedEmbedding_some (X := X)).isEmbedding.isInducing
          rw [hind.closure_eq_preimage_closure_image, mem_preimage, ← hA]
          exact hz
        obtain ⟨C, hCA, hCcnt, hxC⟩ := hX.out _ x hx
        refine ⟨ClosedExtension.some '' C, image_subset_iff.2 hCA, hCcnt.image _, ?_⟩
        have hind := (ClosedExtension.isClosedEmbedding_some (X := X)).isEmbedding.isInducing
        rw [hind.closure_eq_preimage_closure_image] at hxC
        exact hxC

/-- A countable power has countable tightness only if the base space does. -/
theorem countablyTightSpace_of_power [CountablyTightSpace (ℕ → X)] :
    CountablyTightSpace X :=
  countablyTightSpace_of_isEmbedding isEmbedding_const_pi

/-! ### Containing `βℕ` -/

/-- The closed extension preserves containing a copy of `βℕ`. -/
theorem containsBetaNat_closedExtension [hX : ContainsBetaNat X] :
    ContainsBetaNat (ClosedExtension X) := by
  obtain ⟨f, hf⟩ := hX.out
  exact ⟨ClosedExtension.some ∘ f, ClosedExtension.isClosedEmbedding_some.isEmbedding.comp hf⟩

end Topological

end TopologyByExample.GapTransfers

end

end _Consolidated_001

-- Source: TopologyByExample.Operators.PointBlowUp
section _Consolidated_002

/-!
# Single-point indiscrete blow-up, tail blow-up, and loop blow-up

Given a topological space `X` and a point `p : X`, `PointBlowUp X p` duplicates `p` into an
indiscrete pair `{dup, of p}` carrying the topology induced by the retraction `retract` sending
both copies to `p` and every other `of x` to `x`. Because every open and closed set is saturated
with respect to `retract`, `PointBlowUp X p` destroys `T₀` while preserving and reflecting
regularity, complete regularity, normality, complete normality, perfect normality, connectedness,
path connectedness, local connectedness, local path connectedness, strong connectedness,
ultraconnectedness, hyperconnectedness, and countable metacompactness.

Combining `PointBlowUp` with a closed-point wedge yields two universal non-`T₀` operators on
spaces with a closed point (`HasClosedPoint X`):
* `IndiscreteTailBlowUp X`: wedges `X` at its canonical closed point with the unit interval
  `[0, 1]` at `1`, then blows up the free endpoint `0`. This destroys `T₀`, arc connectedness, and
  local arc connectedness while preserving and reflecting all separation axioms from regularity
  through perfect normality, connectedness, path connectedness, local connectedness, local path
  connectedness, and countable metacompactness.
* `IndiscreteLoopBlowUp X`: wedges `X` at its canonical closed point with the circle `S¹` at `1`,
  then blows up the antipodal point `-1`. This destroys `T₀` and local arc connectedness while
  preserving and reflecting arc connectedness (via paths bypassing `-1` along the two arcs of the
  circle), regularity through perfect normality, connectedness, path connectedness, local
  connectedness, local path connectedness, and countable metacompactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval Real

universe u

namespace TopologyByExample

/-! ### Generic single-point indiscrete blow-up -/

/-- The single-point indiscrete blow-up of `X` at `p : X`, adding a duplicate `dup` inseparable
from `of p`. -/
inductive PointBlowUp (X : Type u) (p : X) : Type u
  | dup : PointBlowUp X p
  | of (x : X) : PointBlowUp X p

namespace PointBlowUp

variable {X : Type u} {p : X}

/-- Retraction collapsing the indiscrete pair `{dup, of p}` back to `p`. -/
def retract : PointBlowUp X p → X
  | dup => p
  | of x => x

@[simp] theorem retract_dup : retract (X := X) (p := p) dup = p := rfl
@[simp] theorem retract_of (x : X) : retract (X := X) (p := p) (of x) = x := rfl

/-- `retract` is surjective. -/
theorem retract_surjective : Function.Surjective (retract (X := X) (p := p)) :=
  fun x ↦ ⟨of x, rfl⟩

/-- `of` is injective. -/
theorem of_injective : Function.Injective (of (X := X) (p := p)) :=
  fun _ _ h ↦ of.inj h

/-- If `retract z ≠ p`, then `z = of (retract z)`. -/
theorem eq_of_of_retract_ne {z : PointBlowUp X p} (hz : retract z ≠ p) :
    z = of (retract z) := by
  cases z with
  | dup => exact False.elim (hz rfl)
  | of x => rfl

/-- `PointBlowUp X p` is always nonempty. -/
instance : Nonempty (PointBlowUp X p) := ⟨dup⟩

/-- `PointBlowUp X p` is always nontrivial. -/
instance : Nontrivial (PointBlowUp X p) := ⟨⟨dup, of p, fun h ↦ by cases h⟩⟩

variable [TopologicalSpace X]

/-- Topology on `PointBlowUp X p`, induced by `retract : PointBlowUp X p → X`. -/
instance : TopologicalSpace (PointBlowUp X p) :=
  TopologicalSpace.induced (retract (p := p)) inferInstance

/-- `retract` is an inducing map. -/
theorem isInducing_retract : IsInducing (retract (X := X) (p := p)) := ⟨rfl⟩

/-- `retract` is continuous. -/
theorem continuous_retract : Continuous (retract (X := X) (p := p)) :=
  isInducing_retract.continuous

/-- A map into `PointBlowUp X p` is continuous iff its composition with `retract` is. -/
theorem continuous_iff_retract {Z : Type*} [TopologicalSpace Z] {f : Z → PointBlowUp X p} :
    Continuous f ↔ Continuous (retract ∘ f) :=
  continuous_induced_rng

/-- `of : X → PointBlowUp X p` is an embedding. -/
theorem isEmbedding_of : IsEmbedding (of (X := X) (p := p)) := by
  refine ⟨⟨?_⟩, of_injective⟩
  change _ = TopologicalSpace.induced of (TopologicalSpace.induced retract _)
  rw [induced_compose]
  exact induced_id.symm

/-- `of : X → PointBlowUp X p` is continuous. -/
theorem continuous_of : Continuous (of (X := X) (p := p)) := isEmbedding_of.continuous

/-- Every open set in `PointBlowUp X p` is saturated (`retract ⁻¹' (of ⁻¹' U) = U`). -/
theorem preimage_retract_of_isOpen {U : Set (PointBlowUp X p)} (hU : IsOpen U) :
    retract ⁻¹' (of ⁻¹' U) = U := by
  obtain ⟨V, _, rfl⟩ := isOpen_induced_iff.mp hU
  ext z
  cases z <;> rfl

/-- Every closed set in `PointBlowUp X p` is saturated. -/
theorem preimage_retract_of_isClosed {F : Set (PointBlowUp X p)} (hF : IsClosed F) :
    retract ⁻¹' (of ⁻¹' F) = F := by
  rw [← compl_inj_iff, ← preimage_compl, ← preimage_compl]
  exact preimage_retract_of_isOpen hF.isOpen_compl

/-- `dup` and `of p` are topologically inseparable. -/
theorem inseparable_dup_of : Inseparable (dup : PointBlowUp X p) (of p) := by
  rw [← isInducing_retract.inseparable_iff]
  rfl

/-- `PointBlowUp X p` is never `T₀`. -/
theorem not_t0Space : ¬T0Space (PointBlowUp X p) := fun _ ↦ by
  have h : (dup : PointBlowUp X p) = of p := inseparable_dup_of.eq
  cases h

/-- If `{q}` is closed in `X` and `q ≠ p`, then `{of q}` is closed in `PointBlowUp X p`. -/
theorem isClosed_singleton_of {q : X} (hq : IsClosed ({q} : Set X)) (hqp : q ≠ p) :
    IsClosed ({of q} : Set (PointBlowUp X p)) := by
  have hEq : ({of q} : Set (PointBlowUp X p)) = retract ⁻¹' {q} := by
    ext z
    cases z with
    | dup => exact ⟨fun h ↦ (by cases h), fun h ↦ False.elim (hqp h.symm)⟩
    | of x => simp [retract]
  rw [hEq]
  exact hq.preimage continuous_retract

/-- Regularity is preserved and reflected by `PointBlowUp`. -/
theorem regularSpace_iff : RegularSpace (PointBlowUp X p) ↔ RegularSpace X :=
  ⟨fun _ ↦ (isEmbedding_of (p := p)).isInducing.regularSpace,
   fun _ ↦ (isInducing_retract (p := p)).regularSpace⟩

/-- Complete regularity is preserved and reflected by `PointBlowUp`. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (PointBlowUp X p) ↔ CompletelyRegularSpace X :=
  ⟨fun _ ↦ (isEmbedding_of (p := p)).isInducing.completelyRegularSpace,
   fun _ ↦ (isInducing_retract (p := p)).completelyRegularSpace⟩

/-- Normality is preserved and reflected by `PointBlowUp`. -/
theorem normalSpace_iff : NormalSpace (PointBlowUp X p) ↔ NormalSpace X := by
  constructor
  · intro _
    refine ⟨fun A B hA hB hAB ↦ ?_⟩
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation
      (hA.preimage (continuous_retract (p := p))) (hB.preimage continuous_retract)
      (hAB.preimage retract)
    refine ⟨of ⁻¹' U, of ⁻¹' V, hU.preimage continuous_of, hV.preimage continuous_of,
      fun x hx ↦ hAU hx, fun x hx ↦ hBV hx, hUV.preimage of⟩
  · intro _
    refine ⟨fun A B hA hB hAB ↦ ?_⟩
    have hA' : IsClosed (of ⁻¹' A) := hA.preimage continuous_of
    have hB' : IsClosed (of ⁻¹' B) := hB.preimage continuous_of
    have hdis : Disjoint (of ⁻¹' A) (of ⁻¹' B) := hAB.preimage of
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA' hB' hdis
    refine ⟨retract ⁻¹' U, retract ⁻¹' V,
      hU.preimage continuous_retract, hV.preimage continuous_retract, ?_, ?_, hUV.preimage retract⟩
    · rw [← preimage_retract_of_isClosed hA]; exact preimage_mono hAU
    · rw [← preimage_retract_of_isClosed hB]; exact preimage_mono hBV

/-- Complete normality is preserved and reflected by `PointBlowUp`. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (PointBlowUp X p) ↔ CompletelyNormalSpace X :=
  ⟨fun _ ↦ (isEmbedding_of (p := p)).isInducing.completelyNormalSpace,
   fun _ ↦ (isInducing_retract (p := p)).completelyNormalSpace⟩

/-- Perfect normality is preserved and reflected by `PointBlowUp`. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (PointBlowUp X p) ↔ PerfectlyNormalSpace X :=
  ⟨fun _ ↦ (isEmbedding_of (p := p)).isInducing.perfectlyNormalSpace,
   fun _ ↦ (isInducing_retract (p := p)).perfectlyNormalSpace⟩

/-- A preimage `retract ⁻¹' s` is preconnected whenever `s` is preconnected. -/
theorem isPreconnected_preimage_retract {s : Set X} (hs : IsPreconnected s) :
    IsPreconnected (retract (p := p) ⁻¹' s) := by
  intro U V hU hV hsub ⟨a, ha, haU⟩ ⟨b, hb, hbV⟩
  have h1 : s ⊆ of ⁻¹' U ∪ of ⁻¹' V := fun x hx ↦ hsub (show retract (of x) ∈ s from hx)
  obtain ⟨x, hxs, hxU, hxV⟩ := hs _ _ (hU.preimage continuous_of) (hV.preimage continuous_of) h1
    ⟨retract a, ha, by rwa [← preimage_retract_of_isOpen hU] at haU⟩
    ⟨retract b, hb, by rwa [← preimage_retract_of_isOpen hV] at hbV⟩
  exact ⟨of x, hxs, hxU, hxV⟩

/-- Connectedness is preserved and reflected by `PointBlowUp`. -/
theorem preconnectedSpace_iff : PreconnectedSpace (PointBlowUp X p) ↔ PreconnectedSpace X := by
  constructor
  · intro _
    exact ⟨by simpa [retract_surjective.range_eq] using
      isPreconnected_range (continuous_retract (p := p))⟩
  · intro _
    exact ⟨by simpa only [preimage_univ] using
      isPreconnected_preimage_retract (p := p) (isPreconnected_univ (α := X))⟩

/-- Any path in `X` lifts to a path in `PointBlowUp X p` between arbitrary preimages of its
endpoints. -/
theorem joinedIn_preimage_retract {s : Set X} {a b : PointBlowUp X p}
    (h : JoinedIn s (retract a) (retract b)) :
    JoinedIn (retract (p := p) ⁻¹' s) a b := by
  classical
  obtain ⟨γ, hγ⟩ := h
  refine ⟨⟨⟨fun t ↦ if t = 0 then a else if t = 1 then b else of (γ t), ?_⟩,
    by simp, by simp⟩, fun t ↦ ?_⟩
  · rw [continuous_iff_retract]
    convert γ.continuous using 1
    ext t
    by_cases h0 : t = 0
    · subst h0; simp [γ.source]
    · by_cases h1 : t = 1
      · subst h1; simp [h0, γ.target]
      · simp [h0, h1]
  · change retract (if t = 0 then a else if t = 1 then b else of (γ t)) ∈ s
    split_ifs with h0 h1
    · subst h0; simpa [γ.source] using hγ 0
    · subst h1; simpa [γ.target] using hγ 1
    · exact hγ t

/-- Path connectedness is preserved and reflected by `PointBlowUp`. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (PointBlowUp X p) ↔ PathPreconnectedSpace X := by
  constructor
  · intro _
    exact ⟨fun a b ↦ (PathPreconnectedSpace.joined (of (p := p) a) (of b)).map continuous_retract⟩
  · intro _
    refine ⟨fun a b ↦ ?_⟩
    have h := joinedIn_preimage_retract (s := univ) (a := a) (b := b)
      (joinedIn_univ.mpr (PathPreconnectedSpace.joined (retract a) (retract b)))
    exact joinedIn_univ.mp (by simpa only [preimage_univ] using h)

/-- Local connectedness is preserved and reflected by `PointBlowUp`. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (PointBlowUp X p) ↔ LocallyConnectedSpace X := by
  constructor
  · intro hLC
    rw [locallyConnectedSpace_iff_connected_subsets]
    intro x U hU
    obtain ⟨V, hVn, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.mp hLC
      (of x) (retract ⁻¹' U) (continuous_retract.continuousAt.preimage_mem_nhds hU)
    obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.mp hVn
    refine ⟨retract '' V,
      mem_of_superset ((hOo.preimage continuous_of).mem_nhds hxO) fun u hu ↦
        ⟨of u, hOV hu, rfl⟩,
      hVc.image _ continuous_retract.continuousOn, image_subset_iff.mpr hVU⟩
  · intro hLC
    rw [locallyConnectedSpace_iff_connected_subsets]
    intro z W hW
    obtain ⟨O, hOW, hOo, hzO⟩ := mem_nhds_iff.mp hW
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.mp hOo
    obtain ⟨V, hVn, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.mp hLC
      (retract z) U (hUo.mem_nhds hzO)
    exact ⟨retract ⁻¹' V, continuous_retract.continuousAt.preimage_mem_nhds hVn,
      isPreconnected_preimage_retract hVc, (preimage_mono hVU).trans hOW⟩

/-- Local path connectedness is preserved and reflected by `PointBlowUp`. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (PointBlowUp X p) ↔ LocallyPathConnectedSpace X := by
  constructor
  · intro _
    constructor; intro x; rw [hasBasis_self]; intro U hU
    obtain ⟨V, hVn, hVpc, hVU⟩ := (hasBasis_self.mp
      (LocallyPathConnectedSpace.path_connected_basis (of (p := p) x)))
      (retract ⁻¹' U) (continuous_retract.continuousAt.preimage_mem_nhds hU)
    obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.mp hVn
    exact ⟨retract '' V,
      mem_of_superset ((hOo.preimage continuous_of).mem_nhds hxO) fun u hu ↦
        ⟨of u, hOV hu, rfl⟩,
      hVpc.image continuous_retract, image_subset_iff.mpr hVU⟩
  · intro _
    constructor; intro z; rw [hasBasis_self]; intro W hW
    obtain ⟨O, hOW, hOo, hzO⟩ := mem_nhds_iff.mp hW
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.mp hOo
    obtain ⟨V, hVn, hVpc, hVU⟩ := (hasBasis_self.mp
      (LocallyPathConnectedSpace.path_connected_basis (retract z))) U (hUo.mem_nhds hzO)
    refine ⟨retract ⁻¹' V, continuous_retract.continuousAt.preimage_mem_nhds hVn,
      ⟨z, show retract z ∈ V from mem_of_mem_nhds hVn, fun w hw ↦
        joinedIn_preimage_retract (hVpc.joinedIn (retract z) (mem_of_mem_nhds hVn) (retract w) hw)⟩,
      (preimage_mono hVU).trans hOW⟩

/-- Strong connectedness is preserved and reflected by `PointBlowUp`. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (PointBlowUp X p) ↔ StronglyConnectedSpace X := by
  constructor
  · intro _
    refine ⟨fun f a b ↦ StronglyConnectedSpace.apply_eq_apply
      ⟨f ∘ retract, f.continuous.comp continuous_retract⟩ (of (p := p) a) (of b)⟩
  · intro _
    refine ⟨fun f a b ↦ ?_⟩
    have hfactor : ∀ z : PointBlowUp X p, f z = f (of (retract z)) := by
      intro z
      cases z with
      | dup => exact (inseparable_dup_of.map f.continuous).eq
      | of x => rfl
    rw [hfactor a, hfactor b]
    exact StronglyConnectedSpace.apply_eq_apply
      ⟨f ∘ of, f.continuous.comp continuous_of⟩ (retract a) (retract b)

/-- Countable metacompactness is preserved and reflected by `PointBlowUp`. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (PointBlowUp X p) ↔ CountablyMetacompactSpace X := by
  constructor
  · intro _
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    let U' : Set (Set (PointBlowUp X p)) := (fun u ↦ retract (p := p) ⁻¹' u) '' U
    have hcov : ⋃₀ U' = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨u, hu, hzu⟩ := mem_sUnion.mp (hUcov.symm ▸ trivial : retract z ∈ ⋃₀ U)
      exact mem_sUnion.mpr ⟨retract ⁻¹' u, mem_image_of_mem _ hu, hzu⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := CountablyMetacompactSpace.pointFinite_refinement
      U' (hUc.image _) (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_retract) hcov
    refine ⟨(fun v ↦ of ⁻¹' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage continuous_of
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hVcov.symm ▸ trivial : of (p := p) x ∈ ⋃₀ V)
      exact mem_sUnion.mpr ⟨of ⁻¹' v, mem_image_of_mem _ hv, hxv⟩
    · intro x
      have hfin : {v : V | of x ∈ (v : Set (PointBlowUp X p))}.Finite := hVpf (of x)
      refine (hfin.image (fun v : V ↦ (⟨of ⁻¹' v.val, mem_image_of_mem _ v.property⟩ :
        ((fun v ↦ of ⁻¹' v) '' V)))).subset ?_
      rintro ⟨_, ⟨v, hv, rfl⟩⟩ hx
      exact ⟨⟨v, hv⟩, hx, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      exact ⟨u, hu, preimage_mono hvu⟩
  · intro _
    refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
    let U' : Set (Set X) := (fun u ↦ of (p := p) ⁻¹' u) '' U
    have hcov : ⋃₀ U' = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUcov.symm ▸ trivial : of (p := p) x ∈ ⋃₀ U)
      exact mem_sUnion.mpr ⟨of ⁻¹' u, mem_image_of_mem _ hu, hxu⟩
    obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := CountablyMetacompactSpace.pointFinite_refinement
      U' (hUc.image _) (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_of) hcov
    refine ⟨(fun v ↦ retract ⁻¹' v) '' V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; exact (hVo v hv).preimage continuous_retract
    · refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨v, hv, hzv⟩ := mem_sUnion.mp (hVcov.symm ▸ trivial : retract z ∈ ⋃₀ V)
      exact mem_sUnion.mpr ⟨retract ⁻¹' v, mem_image_of_mem _ hv, hzv⟩
    · intro z
      have hfin : {v : V | retract z ∈ (v : Set X)}.Finite := hVpf (retract z)
      refine (hfin.image (fun v : V ↦ (⟨retract ⁻¹' v.val, mem_image_of_mem _ v.property⟩ :
        ((fun v ↦ retract ⁻¹' v) '' V)))).subset ?_
      rintro ⟨_, ⟨v, hv, rfl⟩⟩ hz
      exact ⟨⟨v, hv⟩, hz, rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVref v hv
      refine ⟨u, hu, ?_⟩
      rw [← preimage_retract_of_isOpen (hUo u hu)]
      exact preimage_mono hvu

end PointBlowUp

/-! ### Indiscrete tail blow-up -/

/-- The indiscrete tail blow-up of `X`: when `X` has a closed point, wedges `X` at its canonical
closed point with `[0, 1]` at `1` and blows up the free endpoint `0` into an indiscrete pair;
otherwise a degenerate singleton. -/
inductive IndiscreteTailBlowUp (X : Type u) [TopologicalSpace X] : Type u
  | ofBlowUp (h : HasClosedPoint X)
      (z : PointBlowUp (WedgeAt X unitInterval (ClosedPointWedge.canonicalBasepoint h) 1)
        (WedgeAt.inr (0 : unitInterval))) : IndiscreteTailBlowUp X
  | fallback (h : ¬HasClosedPoint X) : IndiscreteTailBlowUp X

namespace IndiscreteTailBlowUp

variable {X : Type u} [TopologicalSpace X]

/-- Topology on `IndiscreteTailBlowUp X`. -/
instance : TopologicalSpace (IndiscreteTailBlowUp X) where
  IsOpen s := ∀ h : HasClosedPoint X, IsOpen (ofBlowUp h ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht h := (hs h).inter (ht h)
  isOpen_sUnion S hS h := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ hS s hs h

/-- `IndiscreteTailBlowUp X` is always nonempty. -/
instance : Nonempty (IndiscreteTailBlowUp X) := by
  by_cases h : HasClosedPoint X
  · exact ⟨ofBlowUp h .dup⟩
  · exact ⟨fallback h⟩

/-- Homeomorphism identifying `IndiscreteTailBlowUp X` with the underlying `PointBlowUp` when
`X` has a closed point. -/
def equivBlowUp [hX : HasClosedPoint X] :
    IndiscreteTailBlowUp X ≃ₜ
      PointBlowUp (WedgeAt X unitInterval (ClosedPointWedge.canonicalBasepoint hX) 1)
        (WedgeAt.inr (0 : unitInterval)) where
  toFun
    | ofBlowUp _ z => z
    | fallback h => (h hX).elim
  invFun := ofBlowUp hX
  left_inv
    | ofBlowUp _ _ => rfl
    | fallback h => (h hX).elim
  right_inv _ := rfl
  continuous_toFun := continuous_def.mpr fun _ hs _ ↦ hs
  continuous_invFun := continuous_def.mpr fun _ hs ↦ hs hX

/-- `IndiscreteTailBlowUp X` always has a closed point. -/
theorem hasClosedPoint : HasClosedPoint (IndiscreteTailBlowUp X) := by
  by_cases h : HasClosedPoint X
  · have : HasClosedPoint X := h
    refine (Homeomorph.hasClosedPoint_iff (equivBlowUp (X := X))).mpr ?_
    refine ⟨.of .glue, PointBlowUp.isClosed_singleton_of
      (WedgeAt.isClosed_singleton_glue (ClosedPointWedge.isClosed_canonicalBasepoint h)
        isClosed_singleton) ?_⟩
    intro heq
    have h01 : (0 : unitInterval) = 1 :=
      WedgeAt.inr_injective (heq.symm.trans WedgeAt.inr_base.symm)
    exact zero_ne_one h01
  · exact ⟨fallback h, ⟨fun h' ↦ (h h').elim⟩⟩

section Transfers

variable [hX : HasClosedPoint X]

private abbrev Base (X : Type u) [TopologicalSpace X] (hX : HasClosedPoint X) :=
  WedgeAt X unitInterval (ClosedPointWedge.canonicalBasepoint hX) (1 : unitInterval)

private abbrev Blow (X : Type u) [TopologicalSpace X] (hX : HasClosedPoint X) :=
  PointBlowUp (Base X hX) (WedgeAt.inr (0 : unitInterval))

/-- Continuous height map `φ : Blow X hX → ℝ` sending `X` to `1` and `t ∈ [0, 1]` to `t`. -/
private def tailHeight : Blow X hX → ℝ :=
  (WedgeAt.paste (fun _ : X ↦ (1 : ℝ)) (fun t : unitInterval ↦ (t : ℝ))) ∘ PointBlowUp.retract

private theorem continuous_tailHeight : Continuous (tailHeight (hX := hX)) :=
  (WedgeAt.continuous_paste continuous_const continuous_subtypeVal rfl).comp
    PointBlowUp.continuous_retract

private theorem tailHeight_dup : tailHeight (hX := hX) .dup = 0 := by
  simp only [tailHeight, Function.comp_apply, PointBlowUp.retract_dup]
  rw [WedgeAt.paste_inr (fun _ : X ↦ (1 : ℝ)) (fun t : unitInterval ↦ (t : ℝ)) rfl]
  rfl

private theorem tailHeight_of_zero :
    tailHeight (hX := hX) (.of (WedgeAt.inr 0)) = 0 := tailHeight_dup

private theorem tailHeight_eq_of_lt_one {z : Blow X hX} {c : ℝ}
    (hc0 : 0 < c) (hc1 : c < 1) (hz : tailHeight z = c) :
    z = .of (WedgeAt.inr ⟨c, hc0.le, hc1.le⟩) := by
  have hret : PointBlowUp.retract z = WedgeAt.inr ⟨c, hc0.le, hc1.le⟩ := by
    cases h : PointBlowUp.retract z with
    | glue =>
      have : tailHeight z = 1 := by
        simp only [tailHeight, Function.comp_apply, h]; rfl
      linarith
    | left x =>
      have : tailHeight z = 1 := by
        simp only [tailHeight, Function.comp_apply, h]; rfl
      linarith
    | right t =>
      have ht : (t.val : ℝ) = c := by
        simp only [tailHeight, Function.comp_apply, h] at hz; exact hz
      have hteq : t.val = ⟨c, hc0.le, hc1.le⟩ := Subtype.ext ht
      rw [← hteq, WedgeAt.inr_of_ne t.property]
  have hne : PointBlowUp.retract z ≠ WedgeAt.inr (0 : unitInterval) := by
    rw [hret]
    intro heq
    have := congrArg Subtype.val (WedgeAt.inr_injective heq)
    change c = 0 at this
    linarith
  rw [PointBlowUp.eq_of_of_retract_ne hne, hret]

/-- No injective path connects the two copies `dup` and `of (inr 0)` of the blown-up endpoint. -/
private theorem not_exists_injective_path_dup_of :
    ¬∃ γ : Path (PointBlowUp.dup : Blow X hX) (.of (WedgeAt.inr 0)), Function.Injective γ := by
  rintro ⟨γ, hγ⟩
  let mid : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid0 : mid ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
  have hmid1 : mid ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [mid] at this
  have hne_dup : γ mid ≠ .dup := fun h ↦ hmid0 (hγ (h.trans γ.source.symm))
  have hne_of0 : γ mid ≠ .of (WedgeAt.inr 0) := fun h ↦ hmid1 (hγ (h.trans γ.target.symm))
  have hret_ne : PointBlowUp.retract (γ mid) ≠ WedgeAt.inr (0 : unitInterval) := by
    intro h
    cases hz : γ mid with
    | dup => exact hne_dup hz
    | of w =>
      rw [hz] at h
      exact hne_of0 (hz.trans (congrArg PointBlowUp.of h))
  have hpos : 0 < tailHeight (γ mid) := by
    cases hw : PointBlowUp.retract (γ mid) with
    | glue =>
      have : tailHeight (γ mid) = 1 := by
        simp only [tailHeight, Function.comp_apply, hw]; rfl
      linarith
    | left x =>
      have : tailHeight (γ mid) = 1 := by
        simp only [tailHeight, Function.comp_apply, hw]; rfl
      linarith
    | right t =>
      have ht0 : t.val ≠ 0 := fun h ↦ hret_ne (hw.trans (by rw [← h, WedgeAt.inr_of_ne t.property]))
      have htpos : (0 : ℝ) < t.val := lt_of_le_of_ne t.val.property.1
        (fun h ↦ ht0 (Subtype.ext h.symm))
      simp only [tailHeight, Function.comp_apply, hw]
      exact htpos
  have hle1 : tailHeight (γ mid) ≤ 1 := by
    cases hw : PointBlowUp.retract (γ mid) with
    | glue =>
      have : tailHeight (γ mid) = 1 := by
        simp only [tailHeight, Function.comp_apply, hw]; rfl
      linarith
    | left x =>
      have : tailHeight (γ mid) = 1 := by
        simp only [tailHeight, Function.comp_apply, hw]; rfl
      linarith
    | right t =>
      simp only [tailHeight, Function.comp_apply, hw]
      exact t.val.property.2
  let c : ℝ := tailHeight (γ mid) / 2
  have hc0 : 0 < c := by positivity
  have hc1 : c < 1 := by change tailHeight (γ mid) / 2 < 1; linarith
  have hclt : c < tailHeight (γ mid) := by change tailHeight (γ mid) / 2 < _; linarith
  let f : unitInterval → ℝ := tailHeight ∘ γ
  have hf : Continuous f := continuous_tailHeight.comp γ.continuous
  have hf0 : f 0 = 0 := by change tailHeight (γ 0) = 0; rw [γ.source]; exact tailHeight_dup
  have hf1 : f 1 = 0 := by change tailHeight (γ 1) = 0; rw [γ.target]; exact tailHeight_of_zero
  have h0mid : (0 : unitInterval) ≤ mid := unitInterval.nonneg mid
  have hmid1le : mid ≤ 1 := unitInterval.le_one mid
  have hc_mem1 : c ∈ Icc (f 0) (f mid) := ⟨by linarith, hclt.le⟩
  obtain ⟨s₁, hs₁, hfs₁⟩ := intermediate_value_Icc h0mid hf.continuousOn hc_mem1
  have hc_mem2 : c ∈ Icc (f 1) (f mid) := ⟨by linarith, hclt.le⟩
  obtain ⟨s₂, hs₂, hfs₂⟩ := intermediate_value_Icc' hmid1le hf.continuousOn hc_mem2
  have heq : γ s₁ = γ s₂ :=
    (tailHeight_eq_of_lt_one hc0 hc1 hfs₁).trans (tailHeight_eq_of_lt_one hc0 hc1 hfs₂).symm
  have hs12 : s₁ = s₂ := hγ heq
  have hsmid : s₁ = mid := le_antisymm hs₁.2 (hs12 ▸ hs₂.1)
  rw [hsmid] at hfs₁
  change tailHeight (γ mid) = c at hfs₁
  linarith

/-- `IndiscreteTailBlowUp X` is never `T₀`. -/
theorem not_t0Space : ¬T0Space (IndiscreteTailBlowUp X) := fun h ↦
  PointBlowUp.not_t0Space ((Homeomorph.t0Space_iff (equivBlowUp (X := X))).mp h)

/-- `IndiscreteTailBlowUp X` is never arc-connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace (IndiscreteTailBlowUp X)
    := by
  intro h
  have hB : InjectivelyPathConnectedSpace (Blow X hX) :=
    (Homeomorph.injectivelyPathConnectedSpace_iff (equivBlowUp (X := X))).mp h
  exact not_exists_injective_path_dup_of (hB.exists_injective_path .dup (.of (WedgeAt.inr 0))
    (fun e ↦ by cases e))

/-- `IndiscreteTailBlowUp X` is never locally arc-connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    (IndiscreteTailBlowUp X) := by
  intro h
  have hB : LocallyInjectivelyPathConnectedSpace (Blow X hX) :=
    (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (equivBlowUp (X := X))).mp h
  obtain ⟨V, hVo, hdupV, _, hVarc⟩ := hB.exists_open .dup univ isOpen_univ trivial
  have hofV : PointBlowUp.of (WedgeAt.inr (0 : unitInterval)) ∈ V := by
    rw [← PointBlowUp.preimage_retract_of_isOpen hVo] at hdupV ⊢
    exact hdupV
  obtain ⟨p, hp⟩ := hVarc.exists_injective_path ⟨.dup, hdupV⟩ ⟨.of (WedgeAt.inr 0), hofV⟩
    (fun e ↦ by cases congrArg Subtype.val e)
  exact not_exists_injective_path_dup_of
    ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

/-- `IndiscreteTailBlowUp X` is never strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (IndiscreteTailBlowUp X) := by
  intro h
  have hB : StronglyConnectedSpace (Blow X hX) :=
    (Homeomorph.stronglyConnectedSpace_iff (equivBlowUp (X := X))).mp h
  have h01 : tailHeight (hX := hX) .dup = tailHeight (hX := hX) (.of .glue) :=
    StronglyConnectedSpace.apply_eq_apply
      ⟨tailHeight (hX := hX), continuous_tailHeight⟩ .dup (.of .glue)
  have hd0 : tailHeight (hX := hX) .dup = 0 := tailHeight_dup
  have hg1 : tailHeight (hX := hX) (.of .glue) = 1 := rfl
  linarith

/-- `IndiscreteTailBlowUp X` is never totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace (IndiscreteTailBlowUp X) := by
  intro h
  have hB : TotallyPathDisconnectedSpace (Blow X hX) :=
    (Homeomorph.totallyPathDisconnectedSpace_iff (equivBlowUp (X := X))).mp h
  have hpc : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have hjoin : Joined (PointBlowUp.of (WedgeAt.inr (0 : unitInterval)) : Blow X hX)
      (.of (WedgeAt.inr 1)) :=
    (PathConnectedSpace.joined (0 : unitInterval) 1).map
      (PointBlowUp.continuous_of.comp WedgeAt.continuous_inr)
  have heq := TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoin
  exact zero_ne_one (WedgeAt.inr_injective (PointBlowUp.of_injective heq))

/-- `IndiscreteTailBlowUp X` is never hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace (IndiscreteTailBlowUp X) := by
  intro h
  have hB : PreirreducibleSpace (Blow X hX) :=
    (Homeomorph.preirreducibleSpace_iff (equivBlowUp (X := X))).mp h
  have h1 : IsOpen (PointBlowUp.retract ⁻¹'
      (WedgeAt.inr '' Ioo (0 : unitInterval) ⟨1 / 2, by norm_num, by norm_num⟩) :
      Set (Blow X hX)) :=
    (WedgeAt.isOpen_image_inr_of_notMem isOpen_Ioo (fun h ↦ by
      have : (1 : ℝ) < 1 / 2 := h.2; norm_num at this)).preimage PointBlowUp.continuous_retract
  have h2 : IsOpen (PointBlowUp.retract ⁻¹'
      (WedgeAt.inr '' Ioo (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval) 1) :
      Set (Blow X hX)) :=
    (WedgeAt.isOpen_image_inr_of_notMem isOpen_Ioo (fun h ↦ lt_irrefl _ h.2)).preimage
      PointBlowUp.continuous_retract
  have hne1 : (univ ∩ (PointBlowUp.retract ⁻¹'
      (WedgeAt.inr '' Ioo (0 : unitInterval) ⟨1 / 2, by norm_num, by norm_num⟩) :
      Set (Blow X hX))).Nonempty :=
    ⟨.of (WedgeAt.inr ⟨1 / 4, by norm_num, by norm_num⟩), trivial,
      ⟨⟨1 / 4, by norm_num, by norm_num⟩,
        ⟨by change (0 : ℝ) < 1 / 4; norm_num, by change (1 / 4 : ℝ) < 1 / 2; norm_num⟩, rfl⟩⟩
  have hne2 : (univ ∩ (PointBlowUp.retract ⁻¹'
      (WedgeAt.inr '' Ioo (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval) 1) :
      Set (Blow X hX))).Nonempty :=
    ⟨.of (WedgeAt.inr ⟨3 / 4, by norm_num, by norm_num⟩), trivial,
      ⟨⟨3 / 4, by norm_num, by norm_num⟩,
        ⟨by change (1 / 2 : ℝ) < 3 / 4; norm_num, by change (3 / 4 : ℝ) < 1; norm_num⟩, rfl⟩⟩
  obtain ⟨z, -, ⟨a, ha, haeq⟩, ⟨b, hb, hbeq⟩⟩ := hB.isPreirreducible_univ _ _ h1 h2 hne1 hne2
  have hab : a = b := WedgeAt.inr_injective (haeq.trans hbeq.symm)
  subst hab
  exact absurd (hb.1.trans ha.2) (lt_irrefl _)

/-- `IndiscreteTailBlowUp X` is never biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (IndiscreteTailBlowUp X) := by
  intro h
  have hB : BiconnectedSpace (Blow X hX) :=
    (Homeomorph.biconnectedSpace_iff (equivBlowUp (X := X))).mp h
  let f : unitInterval → Blow X hX := PointBlowUp.of ∘ WedgeAt.inr
  have hf : Continuous f := PointBlowUp.continuous_of.comp WedgeAt.continuous_inr
  have hfinj : Function.Injective f := PointBlowUp.of_injective.comp WedgeAt.inr_injective
  let s₁ : Set unitInterval := Icc 0 ⟨1 / 3, by norm_num, by norm_num⟩
  let s₂ : Set unitInterval := Icc ⟨2 / 3, by norm_num, by norm_num⟩ 1
  have hdis : Disjoint (f '' s₁) (f '' s₂) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
    have hba : b = a := hfinj hab
    subst b
    have h1 : (a : ℝ) ≤ 1 / 3 := ha.2
    have h2 : (2 / 3 : ℝ) ≤ a := hb.1
    linarith
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_Icc.image f hf.continuousOn)
      (isPreconnected_Icc.image f hf.continuousOn) hdis with hs1 | hs2
  · have := hfinj (hs1 (mem_image_of_mem f ⟨le_rfl, by change (0 : ℝ) ≤ 1 / 3; norm_num⟩)
      (mem_image_of_mem f ⟨by change (0 : ℝ) ≤ 1 / 3; norm_num, le_rfl⟩))
    have := congrArg Subtype.val this
    norm_num at this
  · have := hfinj (hs2 (mem_image_of_mem f ⟨le_rfl, by change (2 / 3 : ℝ) ≤ 1; norm_num⟩)
      (mem_image_of_mem f ⟨by change (2 / 3 : ℝ) ≤ 1; norm_num, le_rfl⟩))
    have := congrArg Subtype.val this
    norm_num at this

/-- `IndiscreteTailBlowUp X` is never zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (IndiscreteTailBlowUp X) := by
  intro h
  have hB : ZeroDimensionalSpace (Blow X hX) :=
    (Homeomorph.zeroDimensionalSpace_iff (equivBlowUp (X := X))).mp h
  have hI : ZeroDimensionalSpace unitInterval :=
    zeroDimensionalSpace_of_isInducing
      ((PointBlowUp.isEmbedding_of (p := WedgeAt.inr (0 : unitInterval))).isInducing.comp
        (WedgeAt.isClosedEmbedding_inr (y₀ := (1 : unitInterval))
          (ClosedPointWedge.isClosed_canonicalBasepoint hX)).isInducing)
  have htd : TotallyDisconnectedSpace unitInterval := inferInstance
  exact zero_ne_one (htd.isTotallyDisconnected_univ _ (subset_univ _) isPreconnected_univ
    trivial trivial)

/-- Regularity is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem regularSpace_iff : RegularSpace (IndiscreteTailBlowUp X) ↔ RegularSpace X := by
  rw [Homeomorph.regularSpace_iff (equivBlowUp (X := X)), PointBlowUp.regularSpace_iff,
    WedgeAt.regularSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Complete regularity is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (IndiscreteTailBlowUp X) ↔ CompletelyRegularSpace X := by
  rw [Homeomorph.completelyRegularSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.completelyRegularSpace_iff,
    WedgeAt.completelyRegularSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Normality is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem normalSpace_iff : NormalSpace (IndiscreteTailBlowUp X) ↔ NormalSpace X := by
  rw [Homeomorph.normalSpace_iff (equivBlowUp (X := X)), PointBlowUp.normalSpace_iff,
    WedgeAt.normalSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Complete normality is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (IndiscreteTailBlowUp X) ↔ CompletelyNormalSpace X := by
  rw [Homeomorph.completelyNormalSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.completelyNormalSpace_iff,
    WedgeAt.completelyNormalSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Perfect normality is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (IndiscreteTailBlowUp X) ↔ PerfectlyNormalSpace X := by
  rw [Homeomorph.perfectlyNormalSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.perfectlyNormalSpace_iff,
    WedgeAt.perfectlyNormalSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Connectedness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (IndiscreteTailBlowUp X) ↔ PreconnectedSpace X := by
  rw [Homeomorph.preconnectedSpace_iff (equivBlowUp (X := X)), PointBlowUp.preconnectedSpace_iff,
    WedgeAt.preconnectedSpace_iff]
  exact and_iff_left inferInstance

/-- Path connectedness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (IndiscreteTailBlowUp X) ↔ PathPreconnectedSpace X := by
  have : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have : PathPreconnectedSpace unitInterval := ⟨PathConnectedSpace.joined⟩
  rw [Homeomorph.pathPreconnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.pathPreconnectedSpace_iff, WedgeAt.pathPreconnectedSpace_iff]
  exact and_iff_left inferInstance

/-- Local connectedness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (IndiscreteTailBlowUp X) ↔ LocallyConnectedSpace X := by
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace unitInterval := inferInstance
  rw [Homeomorph.locallyConnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.locallyConnectedSpace_iff,
    WedgeAt.locallyConnectedSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Local path connectedness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (IndiscreteTailBlowUp X) ↔ LocallyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  rw [Homeomorph.locallyPathConnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.locallyPathConnectedSpace_iff,
    WedgeAt.locallyPathConnectedSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Countable metacompactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (IndiscreteTailBlowUp X) ↔ CountablyMetacompactSpace X := by
  rw [Homeomorph.countablyMetacompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.countablyMetacompactSpace_iff,
    WedgeAt.countablyMetacompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end Transfers

end IndiscreteTailBlowUp

/-! ### Indiscrete loop blow-up -/

/-- The indiscrete loop blow-up of `X`: when `X` has a closed point, wedges `X` at its canonical
closed point with `Circle` at `1` and blows up the antipodal point `-1` into an indiscrete pair;
otherwise a degenerate singleton. -/
inductive IndiscreteLoopBlowUp (X : Type u) [TopologicalSpace X] : Type u
  | ofBlowUp (h : HasClosedPoint X)
      (z : PointBlowUp (WedgeAt X Circle (ClosedPointWedge.canonicalBasepoint h) (1 : Circle))
        (WedgeAt.inr (-1 : Circle))) : IndiscreteLoopBlowUp X
  | fallback (h : ¬HasClosedPoint X) : IndiscreteLoopBlowUp X

namespace IndiscreteLoopBlowUp

variable {X : Type u} [TopologicalSpace X]

/-- Topology on `IndiscreteLoopBlowUp X`. -/
instance : TopologicalSpace (IndiscreteLoopBlowUp X) where
  IsOpen s := ∀ h : HasClosedPoint X, IsOpen (ofBlowUp h ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht h := (hs h).inter (ht h)
  isOpen_sUnion S hS h := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ hS s hs h

/-- `IndiscreteLoopBlowUp X` is always nonempty. -/
instance : Nonempty (IndiscreteLoopBlowUp X) := by
  by_cases h : HasClosedPoint X
  · exact ⟨ofBlowUp h .dup⟩
  · exact ⟨fallback h⟩

/-- Homeomorphism identifying `IndiscreteLoopBlowUp X` with the underlying `PointBlowUp` when
`X` has a closed point. -/
def equivBlowUp [hX : HasClosedPoint X] :
    IndiscreteLoopBlowUp X ≃ₜ
      PointBlowUp (WedgeAt X Circle (ClosedPointWedge.canonicalBasepoint hX) (1 : Circle))
        (WedgeAt.inr (-1 : Circle)) where
  toFun
    | ofBlowUp _ z => z
    | fallback h => (h hX).elim
  invFun := ofBlowUp hX
  left_inv
    | ofBlowUp _ _ => rfl
    | fallback h => (h hX).elim
  right_inv _ := rfl
  continuous_toFun := continuous_def.mpr fun _ hs _ ↦ hs
  continuous_invFun := continuous_def.mpr fun _ hs ↦ hs hX

private theorem neg_one_ne_one_circle : (-1 : Circle) ≠ (1 : Circle) := by
  intro h
  have h1 := congrArg Subtype.val h
  change (-1 : ℂ) = 1 at h1
  norm_num at h1

/-- `IndiscreteLoopBlowUp X` always has a closed point. -/
theorem hasClosedPoint : HasClosedPoint (IndiscreteLoopBlowUp X) := by
  by_cases h : HasClosedPoint X
  · have : HasClosedPoint X := h
    refine (Homeomorph.hasClosedPoint_iff (equivBlowUp (X := X))).mpr ?_
    refine ⟨.of .glue, PointBlowUp.isClosed_singleton_of
      (WedgeAt.isClosed_singleton_glue (ClosedPointWedge.isClosed_canonicalBasepoint h)
        isClosed_singleton) ?_⟩
    intro heq
    exact neg_one_ne_one_circle (WedgeAt.inr_injective (heq.symm.trans WedgeAt.inr_base.symm))
  · exact ⟨fallback h, ⟨fun h' ↦ (h h').elim⟩⟩

section Transfers

variable [hX : HasClosedPoint X]

private abbrev Base (X : Type u) [TopologicalSpace X] (hX : HasClosedPoint X) :=
  WedgeAt X Circle (ClosedPointWedge.canonicalBasepoint hX) (1 : Circle)

private abbrev Blow (X : Type u) [TopologicalSpace X] (hX : HasClosedPoint X) :=
  PointBlowUp (Base X hX) (WedgeAt.inr (-1 : Circle))

/-- Continuous map `loopIm : Blow X hX → ℝ` sending `X` to `0` and `c ∈ Circle` to `c.val.im`. -/
private def loopIm : Blow X hX → ℝ :=
  (WedgeAt.paste (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)) ∘ PointBlowUp.retract

private theorem continuous_circle_coe : Continuous (fun c : Circle ↦ (c : ℂ)) :=
  continuous_induced_dom

private theorem continuous_loopIm : Continuous (loopIm (hX := hX)) :=
  (WedgeAt.continuous_paste continuous_const
    (Complex.continuous_im.comp continuous_circle_coe)
    (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)).comp
    PointBlowUp.continuous_retract

/-- On the open left semicircle `{c : Circle | (c : ℂ).re < 0}`, `c ↦ (c : ℂ).im` is injective. -/
private theorem circle_eq_of_im_eq_of_re_neg {c₁ c₂ : Circle}
    (h1 : (c₁ : ℂ).re < 0) (h2 : (c₂ : ℂ).re < 0) (him : (c₁ : ℂ).im = (c₂ : ℂ).im) :
    c₁ = c₂ := by
  have hnorm1 : ‖(c₁ : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.mp c₁.property
  have hnorm2 : ‖(c₂ : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.mp c₂.property
  have hn1 : (c₁ : ℂ).re ^ 2 + (c₁ : ℂ).im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq (c₁ : ℂ)
    rw [hnorm1, Complex.normSq_apply] at this
    nlinarith
  have hn2 : (c₂ : ℂ).re ^ 2 + (c₂ : ℂ).im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq (c₂ : ℂ)
    rw [hnorm2, Complex.normSq_apply] at this
    nlinarith
  have hsq : (c₁ : ℂ).re ^ 2 = (c₂ : ℂ).re ^ 2 := by rw [him] at hn1; linarith
  have hre : (c₁ : ℂ).re = (c₂ : ℂ).re := by nlinarith
  exact Subtype.ext (Complex.ext hre him)

/-- `IndiscreteLoopBlowUp X` is never `T₀`. -/
theorem not_t0Space : ¬T0Space (IndiscreteLoopBlowUp X) := fun h ↦
  PointBlowUp.not_t0Space ((Homeomorph.t0Space_iff (equivBlowUp (X := X))).mp h)

/-- `IndiscreteLoopBlowUp X` is never locally arc-connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : LocallyInjectivelyPathConnectedSpace (Blow X hX) :=
    (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (equivBlowUp (X := X))).mp h
  let S : Set Circle := {c : Circle | (c : ℂ).re < 0}
  have hSo : IsOpen S :=
    isOpen_lt (Complex.continuous_re.comp continuous_circle_coe) continuous_const
  have h1S : (1 : Circle) ∉ S := by
    change ¬((1 : ℂ).re < 0); norm_num
  have hm1S : (-1 : Circle) ∈ S := by
    change ((-1 : ℂ).re < 0); norm_num
  let W : Set (Blow X hX) := PointBlowUp.retract ⁻¹' (WedgeAt.inr '' S)
  have hWo : IsOpen W :=
    (WedgeAt.isOpen_image_inr_of_notMem hSo h1S).preimage PointBlowUp.continuous_retract
  obtain ⟨V, hVo, hdupV, hVW, hVarc⟩ := hB.exists_open .dup W hWo ⟨-1, hm1S, rfl⟩
  have hofV : PointBlowUp.of (WedgeAt.inr (-1 : Circle)) ∈ V := by
    rw [← PointBlowUp.preimage_retract_of_isOpen hVo] at hdupV ⊢
    exact hdupV
  obtain ⟨p, hp⟩ := hVarc.exists_injective_path ⟨.dup, hdupV⟩ ⟨.of (WedgeAt.inr (-1)), hofV⟩
    (fun e ↦ by cases congrArg Subtype.val e)
  let γ : Path (PointBlowUp.dup : Blow X hX) (.of (WedgeAt.inr (-1))) := p.map continuous_subtypeVal
  have hγ : Function.Injective γ := Subtype.val_injective.comp hp
  have hγW : ∀ t, γ t ∈ W := fun t ↦ hVW (p t).property
  have hcircle : ∀ t, ∃ c ∈ S, PointBlowUp.retract (γ t) = WedgeAt.inr c := fun t ↦ by
    obtain ⟨c, hcS, hc⟩ := hγW t
    exact ⟨c, hcS, hc.symm⟩
  let mid : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid0 : mid ≠ 0 := by intro e; have := congrArg Subtype.val e; norm_num [mid] at this
  have hmid1 : mid ≠ 1 := by intro e; have := congrArg Subtype.val e; norm_num [mid] at this
  have hne_dup : γ mid ≠ .dup := fun e ↦ hmid0 (hγ (e.trans γ.source.symm))
  have hne_of : γ mid ≠ .of (WedgeAt.inr (-1)) := fun e ↦ hmid1 (hγ (e.trans γ.target.symm))
  obtain ⟨cm, hcmS, hcm⟩ := hcircle mid
  have hcm_ne : cm ≠ -1 := by
    intro heq
    rw [heq] at hcm
    cases hz : γ mid with
    | dup => exact hne_dup hz
    | of w => rw [hz] at hcm; exact hne_of (hz.trans (congrArg PointBlowUp.of hcm))
  have hcm_im_ne : (cm : ℂ).im ≠ 0 := by
    intro him
    exact hcm_ne (circle_eq_of_im_eq_of_re_neg hcmS hm1S (by simpa using him))
  let f : unitInterval → ℝ := loopIm ∘ γ
  have hf : Continuous f := continuous_loopIm.comp γ.continuous
  have hf0 : f 0 = 0 := by
    simp only [f, loopIm, Function.comp_apply, γ.source, PointBlowUp.retract_dup]
    rw [WedgeAt.paste_inr (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)
      (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)]
    simp
  have hf1 : f 1 = 0 := by
    simp only [f, loopIm, Function.comp_apply, γ.target, PointBlowUp.retract_of]
    rw [WedgeAt.paste_inr (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)
      (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)]
    simp
  have hfmid : f mid = (cm : ℂ).im := by
    simp only [f, loopIm, Function.comp_apply, hcm]
    rw [WedgeAt.paste_inr (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)
      (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)]
  have h_eq_of_f_eq : ∀ {s₁ s₂ : unitInterval}, f s₁ = f s₂ → f s₁ ≠ 0 → γ s₁ = γ s₂ := by
    intro s₁ s₂ hfeq hfne
    obtain ⟨c₁, hc₁S, hc₁⟩ := hcircle s₁
    obtain ⟨c₂, hc₂S, hc₂⟩ := hcircle s₂
    have hf1' : f s₁ = (c₁ : ℂ).im := by
      simp only [f, loopIm, Function.comp_apply, hc₁]
      rw [WedgeAt.paste_inr (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)
        (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)]
    have hf2' : f s₂ = (c₂ : ℂ).im := by
      simp only [f, loopIm, Function.comp_apply, hc₂]
      rw [WedgeAt.paste_inr (fun _ : X ↦ (0 : ℝ)) (fun c : Circle ↦ (c : ℂ).im)
        (show (0 : ℝ) = ((1 : Circle) : ℂ).im by simp)]
    have hc12 : c₁ = c₂ :=
      circle_eq_of_im_eq_of_re_neg hc₁S hc₂S (hf1'.symm.trans (hfeq.trans hf2'))
    have hc1_ne : c₁ ≠ -1 := by
      intro e; rw [e] at hf1'
      exact hfne (hf1'.trans (by simp))
    have hret1_ne : PointBlowUp.retract (γ s₁) ≠ WedgeAt.inr (-1 : Circle) := by
      rw [hc₁]; exact fun e ↦ hc1_ne (WedgeAt.inr_injective e)
    have hret2_ne : PointBlowUp.retract (γ s₂) ≠ WedgeAt.inr (-1 : Circle) := by
      rw [hc₂, ← hc12]; exact fun e ↦ hc1_ne (WedgeAt.inr_injective e)
    rw [PointBlowUp.eq_of_of_retract_ne hret1_ne, PointBlowUp.eq_of_of_retract_ne hret2_ne,
      hc₁, hc₂, hc12]
  have h0mid : (0 : unitInterval) ≤ mid := unitInterval.nonneg mid
  have hmid1le : mid ≤ 1 := unitInterval.le_one mid
  let c : ℝ := f mid / 2
  have hc_ne : c ≠ 0 := by
    change f mid / 2 ≠ 0; rw [hfmid]; exact div_ne_zero hcm_im_ne two_ne_zero
  rcases lt_or_gt_of_ne hcm_im_ne with hneg | hpos
  · have hfmid_neg : f mid < 0 := hfmid.symm ▸ hneg
    have h1 : c ∈ Icc (f mid) (f 0) := ⟨by change f mid ≤ f mid / 2; linarith,
      by change f mid / 2 ≤ f 0; linarith⟩
    have h2 : c ∈ Icc (f mid) (f 1) := ⟨by change f mid ≤ f mid / 2; linarith,
      by change f mid / 2 ≤ f 1; linarith⟩
    obtain ⟨s₁, hs₁, hfs₁⟩ := intermediate_value_Icc' h0mid hf.continuousOn h1
    obtain ⟨s₂, hs₂, hfs₂⟩ := intermediate_value_Icc hmid1le hf.continuousOn h2
    have hs12 : s₁ = s₂ := hγ (h_eq_of_f_eq (hfs₁.trans hfs₂.symm) (hfs₁.symm ▸ hc_ne))
    have hsmid : s₁ = mid := le_antisymm hs₁.2 (hs12 ▸ hs₂.1)
    rw [hsmid] at hfs₁
    change f mid = f mid / 2 at hfs₁
    linarith
  · have hfmid_pos : 0 < f mid := hfmid.symm ▸ hpos
    have h1 : c ∈ Icc (f 0) (f mid) := ⟨by change f 0 ≤ f mid / 2; linarith,
      by change f mid / 2 ≤ f mid; linarith⟩
    have h2 : c ∈ Icc (f 1) (f mid) := ⟨by change f 1 ≤ f mid / 2; linarith,
      by change f mid / 2 ≤ f mid; linarith⟩
    obtain ⟨s₁, hs₁, hfs₁⟩ := intermediate_value_Icc h0mid hf.continuousOn h1
    obtain ⟨s₂, hs₂, hfs₂⟩ := intermediate_value_Icc' hmid1le hf.continuousOn h2
    have hs12 : s₁ = s₂ := hγ (h_eq_of_f_eq (hfs₁.trans hfs₂.symm) (hfs₁.symm ▸ hc_ne))
    have hsmid : s₁ = mid := le_antisymm hs₁.2 (hs12 ▸ hs₂.1)
    rw [hsmid] at hfs₁
    change f mid = f mid / 2 at hfs₁
    linarith

/-- Circle parametrization `s ↦ exp(i (π + 2π s))` starting and ending at `-1`, passing `1` at
`s = 1/2`. -/
private def circleLoop (s : ℝ) : Circle := Circle.exp (π + 2 * π * s)

private theorem continuous_circleLoop : Continuous circleLoop := by
  unfold circleLoop; fun_prop

private theorem circleLoop_zero : circleLoop 0 = -1 := by
  apply Subtype.ext
  simp [circleLoop, Circle.coe_exp, Complex.exp_pi_mul_I]

private theorem circleLoop_one : circleLoop 1 = -1 := by
  apply Subtype.ext
  have h : π + 2 * π * (1 : ℝ) = π + 2 * π := by ring
  rw [circleLoop, h, Circle.exp_add_two_pi]
  simp [Circle.coe_exp, Complex.exp_pi_mul_I]

private theorem circleLoop_half : circleLoop (1 / 2) = 1 := by
  apply Subtype.ext
  have h : π + 2 * π * (1 / 2 : ℝ) = 2 * π := by ring
  rw [circleLoop, h]
  simp

private theorem circleLoop_injOn_Ico : InjOn circleLoop (Ico (0 : ℝ) 1) := by
  intro s hs t ht he
  have hpi : (0 : ℝ) < 2 * π := by positivity
  have hmem : ∀ u ∈ Ico (0 : ℝ) 1, π + 2 * π * u ∈ Ico π (π + 2 * π) := fun u hu ↦
    ⟨by nlinarith [hu.1], by nlinarith [hu.2]⟩
  have hh := Circle.exp_injOn_Ico (a := π) (b := π + 2 * π) (by linarith) (hmem s hs) (hmem t ht) he
  linarith [mul_left_cancel₀ hpi.ne' (show 2 * π * s = 2 * π * t by linarith)]

private theorem exists_circleLoop_of_ne_neg_one {c : Circle} (hc : c ≠ -1) :
    ∃ s ∈ Ioo (0 : ℝ) 1, circleLoop s = c := by
  let θ : ℝ := Complex.arg (c : ℂ)
  have hθ_gt : -π < θ := Complex.neg_pi_lt_arg (c : ℂ)
  have hθ_le : θ ≤ π := Complex.arg_le_pi (c : ℂ)
  have hnorm : ‖(c : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.mp c.property
  have hθ_ne : θ ≠ π := by
    intro hpi
    have hcval : (c : ℂ) = -1 := by
      have := Complex.norm_mul_exp_arg_mul_I (c : ℂ)
      rw [hnorm, Complex.ofReal_one, one_mul] at this
      rw [← this, show Complex.arg (c : ℂ) = π from hpi, Complex.exp_pi_mul_I]
    exact hc (Subtype.ext hcval)
  have hθ_lt : θ < π := lt_of_le_of_ne hθ_le hθ_ne
  let s : ℝ := (θ + π) / (2 * π)
  have hpi_pos : (0 : ℝ) < π := Real.pi_pos
  have hs0 : 0 < s := div_pos (by linarith) (by positivity)
  have hs1 : s < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  refine ⟨s, ⟨hs0, hs1⟩, ?_⟩
  have harg : π + 2 * π * s = θ + 2 * π := by
    dsimp only [s]; field_simp [hpi_pos.ne']; ring
  unfold circleLoop
  rw [harg, Circle.exp_add_two_pi]
  apply Subtype.ext
  have := Complex.norm_mul_exp_arg_mul_I (c : ℂ)
  rw [hnorm, Complex.ofReal_one, one_mul] at this
  exact this

/-- Injective path in `Blow X hX` from `dup` to `of glue` along the lower half of `Circle`. -/
private def dupToGluePath : Path (PointBlowUp.dup : Blow X hX) (.of .glue) where
  toFun t := if t = 0 then .dup else .of (WedgeAt.inr (circleLoop ((t : ℝ) / 2)))
  continuous_toFun := by
    rw [PointBlowUp.continuous_iff_retract]
    have hcont : Continuous fun t : unitInterval ↦
        WedgeAt.inr (X := X) (x₀ := ClosedPointWedge.canonicalBasepoint hX) (y₀ := (1 : Circle))
          (circleLoop ((t : ℝ) / 2)) :=
      WedgeAt.continuous_inr.comp (continuous_circleLoop.comp (continuous_subtypeVal.div_const 2))
    convert hcont using 1
    ext t
    by_cases h0 : t = 0
    · subst h0; simp [circleLoop_zero]
    · simp [h0]
  source' := by simp
  target' := by
    have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
    simp only [h10, ↓reduceIte, Set.Icc.coe_one, circleLoop_half, WedgeAt.inr_base]

private theorem dupToGluePath_injective : Function.Injective (dupToGluePath (hX := hX)) := by
  intro s t hst
  by_cases hs : s = 0 <;> by_cases ht : t = 0
  · exact hs.trans ht.symm
  · simp [dupToGluePath, hs, ht] at hst
  · simp [dupToGluePath, hs, ht] at hst
  · simp only [dupToGluePath, Path.coe_mk_mk, hs, ht, ↓reduceIte] at hst
    have hc := WedgeAt.inr_injective (PointBlowUp.of_injective hst)
    have hmem : ∀ u : unitInterval, (u : ℝ) / 2 ∈ Ico (0 : ℝ) 1 := fun u ↦
      ⟨by linarith [u.property.1], by linarith [u.property.2]⟩
    have hdiv := circleLoop_injOn_Ico (hmem s) (hmem t) hc
    exact Subtype.ext (by linarith)

/-- Arc connectedness of `Blow X hX` passes down to `X`. -/
private theorem injectivelyPathConnectedSpace_of_blow [h : InjectivelyPathConnectedSpace
    (Blow X hX)] :
    InjectivelyPathConnectedSpace X := by
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_injective_path
    (.of (WedgeAt.inl a)) (.of (WedgeAt.inl b))
    (fun e ↦ hab (WedgeAt.inl_injective (PointBlowUp.of_injective e)))
  let q : Path (WedgeAt.inl a : Base X hX) (WedgeAt.inl b) :=
    p.map PointBlowUp.continuous_retract
  have hnoC : ∀ t : unitInterval, q t ∈ range (WedgeAt.inl (Y := Circle)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX) (y₀ := (1 : Circle))) := by
    intro t
    by_contra hnot
    let S : Set unitInterval := q ⁻¹' (WedgeAt.inr '' ({(1 : Circle)}ᶜ : Set Circle))
    have hopen : IsOpen S :=
      (WedgeAt.isOpen_image_inr_of_notMem isClosed_singleton.isOpen_compl
        (by simp)).preimage q.continuous
    have htS : t ∈ S := by
      cases hqt : q t with
      | glue => exact False.elim (hnot ⟨_, WedgeAt.inl_base.trans hqt.symm⟩)
      | left x => exact False.elim (hnot ⟨x.val, (WedgeAt.inl_of_ne x.property).trans hqt.symm⟩)
      | right c => exact ⟨c.val, c.property, (WedgeAt.inr_of_ne c.property).trans hqt.symm⟩
    have h0_notS : (0 : unitInterval) ∉ S := by
      rintro ⟨c, hc, hceq⟩
      change WedgeAt.inr c = q 0 at hceq
      rw [q.source] at hceq
      exact hc (WedgeAt.inl_eq_inr_iff.mp hceq.symm).2
    have h1_notS : (1 : unitInterval) ∉ S := by
      rintro ⟨c, hc, hceq⟩
      change WedgeAt.inr c = q 1 at hceq
      rw [q.target] at hceq
      exact hc (WedgeAt.inl_eq_inr_iff.mp hceq.symm).2
    let L : Set unitInterval := {s | s ≤ t ∧ s ∉ S}
    let R : Set unitInterval := {s | t ≤ s ∧ s ∉ S}
    have hLcl : IsClosed L :=
      (isClosed_le continuous_id continuous_const).inter hopen.isClosed_compl
    have hRcl : IsClosed R :=
      (isClosed_le continuous_const continuous_id).inter hopen.isClosed_compl
    obtain ⟨s₁, hs₁⟩ := hLcl.isCompact.exists_isGreatest ⟨0, unitInterval.nonneg t, h0_notS⟩
    obtain ⟨s₂, hs₂⟩ := hRcl.isCompact.exists_isLeast ⟨1, unitInterval.le_one t, h1_notS⟩
    have hs₁_lt : s₁ < t := lt_of_le_of_ne hs₁.1.1 (fun e ↦ hs₁.1.2 (e ▸ htS))
    have hs₂_gt : t < s₂ := lt_of_le_of_ne hs₂.1.1 (fun e ↦ hs₂.1.2 (e.symm ▸ htS))
    have hmem_cl : ∀ s : unitInterval, s ∈ closure S → s ∉ S → q s = .glue := by
      intro s hscl hsnot
      have hq_cl :
          q s ∈ closure (WedgeAt.inr '' ({(1 : Circle)}ᶜ : Set Circle) : Set (Base X hX)) :=
        closure_mono (image_preimage_subset q _)
          (mem_closure_image q.continuous.continuousAt hscl)
      rw [WedgeAt.closure_image_inr hx₀] at hq_cl
      obtain ⟨c, _, hceq⟩ := hq_cl
      cases hqs : q s with
      | glue => rfl
      | left x =>
        rw [hqs] at hceq
        exact False.elim
          (x.property (WedgeAt.inl_eq_inr_iff.mp
            ((WedgeAt.inl_of_ne x.property).trans hceq.symm)).1)
      | right c' =>
        exact False.elim
          (hsnot ⟨c'.val, c'.property, (WedgeAt.inr_of_ne c'.property).trans hqs.symm⟩)
    have hs₁_cl : s₁ ∈ closure S := by
      rw [mem_closure_iff]
      intro W hW hs₁W
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hW s₁ hs₁W
      let ε := min (δ / 2) ((t.val - s₁.val) / 2)
      have hε : 0 < ε := lt_min (half_pos hδ) (half_pos (sub_pos.mpr hs₁_lt))
      let u : unitInterval := ⟨s₁.val + ε, by linarith [s₁.property.1],
        by have : ε ≤ (t.val - s₁.val) / 2 := min_le_right _ _; linarith [t.property.2]⟩
      have hu_lt : u < t := by
        change s₁.val + ε < t.val
        have : ε ≤ (t.val - s₁.val) / 2 := min_le_right _ _
        linarith [show (s₁ : ℝ) < t from hs₁_lt]
      have hu_gt : s₁ < u := by change s₁.val < s₁.val + ε; linarith
      refine ⟨u, hball ?_, ?_⟩
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have : ε ≤ δ / 2 := min_le_left _ _
        have : |(s₁.val + ε) - s₁.val| = ε := by rw [add_sub_cancel_left, abs_of_pos hε]
        change |(s₁.val + ε) - s₁.val| < δ; linarith
      · by_contra hu_not
        exact not_lt.mpr (hs₁.2 ⟨le_of_lt hu_lt, hu_not⟩) hu_gt
    have hs₂_cl : s₂ ∈ closure S := by
      rw [mem_closure_iff]
      intro W hW hs₂W
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hW s₂ hs₂W
      let ε := min (δ / 2) ((s₂.val - t.val) / 2)
      have hε : 0 < ε := lt_min (half_pos hδ) (half_pos (sub_pos.mpr hs₂_gt))
      let u : unitInterval := ⟨s₂.val - ε,
        by have : ε ≤ (s₂.val - t.val) / 2 := min_le_right _ _; linarith [t.property.1],
        by linarith [s₂.property.2]⟩
      have hu_gt : t < u := by
        change t.val < s₂.val - ε
        have : ε ≤ (s₂.val - t.val) / 2 := min_le_right _ _
        linarith [show (t : ℝ) < s₂ from hs₂_gt]
      have hu_lt : u < s₂ := by change s₂.val - ε < s₂.val; linarith
      refine ⟨u, hball ?_, ?_⟩
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have : ε ≤ δ / 2 := min_le_left _ _
        have : |(s₂.val - ε) - s₂.val| = ε := by
          rw [sub_sub_cancel_left, abs_neg, abs_of_pos hε]
        change |(s₂.val - ε) - s₂.val| < δ; linarith
      · by_contra hu_not
        exact not_lt.mpr (hs₂.2 ⟨le_of_lt hu_gt, hu_not⟩) hu_lt
    have hglue_ne : (WedgeAt.glue : Base X hX) ≠ WedgeAt.inr (-1 : Circle) := fun e ↦
      neg_one_ne_one_circle (WedgeAt.inr_injective (e.symm.trans WedgeAt.inr_base.symm))
    have hps₁ : p s₁ = .of .glue := by
      have h1 : PointBlowUp.retract (p s₁) = .glue := hmem_cl s₁ hs₁_cl hs₁.1.2
      exact (PointBlowUp.eq_of_of_retract_ne (h1.symm ▸ hglue_ne)).trans
        (congrArg PointBlowUp.of h1)
    have hps₂ : p s₂ = .of .glue := by
      have h2 : PointBlowUp.retract (p s₂) = .glue := hmem_cl s₂ hs₂_cl hs₂.1.2
      exact (PointBlowUp.eq_of_of_retract_ne (h2.symm ▸ hglue_ne)).trans
        (congrArg PointBlowUp.of h2)
    exact (ne_of_lt (hs₁_lt.trans hs₂_gt)) (hp (hps₁.trans hps₂.symm))
  refine ⟨(q.map WedgeAt.continuous_retractLeft).cast
    (WedgeAt.retractLeft_inl a).symm (WedgeAt.retractLeft_inl b).symm, ?_⟩
  intro s t hst
  obtain ⟨xs, hxs⟩ := hnoC s
  obtain ⟨xt, hxt⟩ := hnoC t
  change WedgeAt.retractLeft (q s) = WedgeAt.retractLeft (q t) at hst
  rw [← hxs, ← hxt, WedgeAt.retractLeft_inl, WedgeAt.retractLeft_inl] at hst
  have hqst : PointBlowUp.retract (p s) = PointBlowUp.retract (p t) :=
    hxs.symm.trans ((congrArg WedgeAt.inl hst).trans hxt)
  have hns : PointBlowUp.retract (p s) ≠ WedgeAt.inr (-1 : Circle) := by
    change q s ≠ WedgeAt.inr (-1 : Circle)
    rw [← hxs]
    intro e
    exact neg_one_ne_one_circle (WedgeAt.inl_eq_inr_iff.mp e).2
  have hpst : p s = p t := by
    have h1 := PointBlowUp.eq_of_of_retract_ne hns
    have h2 := PointBlowUp.eq_of_of_retract_ne (hqst ▸ hns)
    exact h1.trans ((congrArg PointBlowUp.of hqst).trans h2.symm)
  exact hp hpst

/-- Arc connectedness of `X` passes up to `Blow X hX`. -/
private theorem injectivelyPathConnectedSpace_blow_of [hArcX : InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (Blow X hX) := by
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have hArcBase : InjectivelyPathConnectedSpace (Base X hX) :=
    (WedgeAt.injectivelyPathConnectedSpace_iff hx₀ isClosed_singleton).mpr ⟨hArcX, inferInstance⟩
  have from_dup : ∀ w : Base X hX,
      ∃ p : Path (PointBlowUp.dup : Blow X hX) (.of w), Function.Injective p := by
    intro w
    cases w with
    | glue => exact ⟨dupToGluePath, dupToGluePath_injective⟩
    | left x =>
      obtain ⟨q, hq⟩ := hArcX.exists_injective_path
        (ClosedPointWedge.canonicalBasepoint hX) x.val x.property.symm
      let b' : Path (PointBlowUp.of .glue : Blow X hX) (.of (.left x)) :=
        (q.map (PointBlowUp.continuous_of.comp WedgeAt.continuous_inl)).cast
          (congrArg PointBlowUp.of WedgeAt.inl_base).symm
          (congrArg PointBlowUp.of (WedgeAt.inl_of_ne x.property)).symm
      have hb' : Function.Injective b' :=
        (PointBlowUp.of_injective.comp WedgeAt.inl_injective).comp hq
      refine ⟨dupToGluePath.trans b',
        injective_path_trans dupToGluePath b' dupToGluePath_injective hb' ?_⟩
      intro s t hst
      by_cases hs0 : s = 0
      · simp [dupToGluePath, hs0, b'] at hst
      · simp only [dupToGluePath, Path.coe_mk_mk, hs0, ↓reduceIte, b', Path.cast_coe,
          Path.map_coe, Function.comp_apply] at hst
        have h1 := WedgeAt.inl_eq_inr_iff.mp (PointBlowUp.of_injective hst).symm
        have hqt : q t = ClosedPointWedge.canonicalBasepoint hX := h1.1
        have hcs : circleLoop ((s : ℝ) / 2) = 1 := h1.2
        have hmem : ∀ u : unitInterval, (u : ℝ) / 2 ∈ Ico (0 : ℝ) 1 := fun u ↦
          ⟨by linarith [u.property.1], by linarith [u.property.2]⟩
        have hs1 : s = 1 := by
          have hdiv := circleLoop_injOn_Ico (hmem s) (hmem 1) (hcs.trans circleLoop_half.symm)
          have h1val : ((1 : unitInterval) : ℝ) = 1 := rfl
          rw [h1val] at hdiv
          exact Subtype.ext (by linarith)
        exact ⟨hs1, hq (hqt.trans q.source.symm)⟩
    | right c =>
      by_cases hc : c.val = -1
      · let p : Path (PointBlowUp.dup : Blow X hX) (.of (.right c)) :=
          { toFun := fun t ↦ if t = 0 then .dup
              else .of (WedgeAt.inr (circleLoop (t : ℝ)))
            continuous_toFun := by
              rw [PointBlowUp.continuous_iff_retract]
              have hcont : Continuous fun t : unitInterval ↦
                  WedgeAt.inr (X := X) (x₀ := ClosedPointWedge.canonicalBasepoint hX)
                    (y₀ := (1 : Circle)) (circleLoop (t : ℝ)) :=
                WedgeAt.continuous_inr.comp (continuous_circleLoop.comp continuous_subtypeVal)
              convert hcont using 1
              ext t
              by_cases h0 : t = 0
              · subst h0; simp [circleLoop_zero]
              · simp [h0]
            source' := by simp
            target' := by
              have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
              simp [h10, circleLoop_one, ← hc, WedgeAt.inr_of_ne c.property] }
        refine ⟨p, fun s t hst ↦ ?_⟩
        by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
        · exact hs0.trans ht0.symm
        · simp [p, hs0, ht0] at hst
        · simp [p, hs0, ht0] at hst
        · simp only [p, Path.coe_mk_mk, hs0, ht0, ↓reduceIte] at hst
          have hce := WedgeAt.inr_injective (PointBlowUp.of_injective hst)
          by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
          · exact hs1.trans ht1.symm
          · exfalso
            rw [hs1, Set.Icc.coe_one, circleLoop_one] at hce
            have hlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ ht1 (Subtype.ext e))
            have := circleLoop_injOn_Ico ⟨le_rfl, zero_lt_one⟩ ⟨t.property.1, hlt⟩
              (circleLoop_zero.trans hce)
            exact ht0 (Subtype.ext this.symm)
          · exfalso
            rw [ht1, Set.Icc.coe_one, circleLoop_one] at hce
            have hlt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun e ↦ hs1 (Subtype.ext e))
            have := circleLoop_injOn_Ico ⟨s.property.1, hlt⟩ ⟨le_rfl, zero_lt_one⟩
              (hce.trans circleLoop_zero.symm)
            exact hs0 (Subtype.ext this)
          · have hls : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun e ↦ hs1 (Subtype.ext e))
            have hlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ ht1 (Subtype.ext e))
            exact Subtype.ext (circleLoop_injOn_Ico ⟨s.property.1, hls⟩ ⟨t.property.1, hlt⟩ hce)
      · obtain ⟨r, ⟨hr0, hr1⟩, hcr⟩ := exists_circleLoop_of_ne_neg_one hc
        let p : Path (PointBlowUp.dup : Blow X hX) (.of (.right c)) :=
          { toFun := fun t ↦ if t = 0 then .dup
              else .of (WedgeAt.inr (circleLoop ((t : ℝ) * r)))
            continuous_toFun := by
              rw [PointBlowUp.continuous_iff_retract]
              have hcont : Continuous fun t : unitInterval ↦
                  WedgeAt.inr (X := X) (x₀ := ClosedPointWedge.canonicalBasepoint hX)
                    (y₀ := (1 : Circle)) (circleLoop ((t : ℝ) * r)) :=
                WedgeAt.continuous_inr.comp
                  (continuous_circleLoop.comp (continuous_subtypeVal.mul continuous_const))
              convert hcont using 1
              ext t
              by_cases h0 : t = 0
              · subst h0; simp [circleLoop_zero]
              · simp [h0]
            source' := by simp
            target' := by
              have h10 : (1 : unitInterval) ≠ 0 := one_ne_zero
              simp [h10, hcr, WedgeAt.inr_of_ne c.property] }
        refine ⟨p, fun s t hst ↦ ?_⟩
        by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
        · exact hs0.trans ht0.symm
        · simp [p, hs0, ht0] at hst
        · simp [p, hs0, ht0] at hst
        · simp only [p, Path.coe_mk_mk, hs0, ht0, ↓reduceIte] at hst
          have hce := WedgeAt.inr_injective (PointBlowUp.of_injective hst)
          have hmem : ∀ u : unitInterval, (u : ℝ) * r ∈ Ico (0 : ℝ) 1 := fun u ↦
            ⟨mul_nonneg u.property.1 hr0.le, by nlinarith [u.property.2]⟩
          have hmul := circleLoop_injOn_Ico (hmem s) (hmem t) hce
          exact Subtype.ext (mul_right_cancel₀ hr0.ne' hmul)
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | dup =>
    cases b with
    | dup => exact False.elim (hab rfl)
    | of w => exact from_dup w
  | of w =>
    cases b with
    | dup =>
      obtain ⟨p, hp⟩ := from_dup w
      refine ⟨p.symm, fun s t hst ↦ ?_⟩
      have hσ := congrArg Subtype.val (hp hst)
      simp only [unitInterval.coe_symm_eq] at hσ
      exact Subtype.ext (by linarith)
    | of w' =>
      have hne : w ≠ w' := fun e ↦ hab (congrArg PointBlowUp.of e)
      obtain ⟨p, hp⟩ := hArcBase.exists_injective_path w w' hne
      exact ⟨p.map PointBlowUp.continuous_of, PointBlowUp.of_injective.comp hp⟩

/-- Arc connectedness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem injectivelyPathConnectedSpace_iff :
    InjectivelyPathConnectedSpace (IndiscreteLoopBlowUp X) ↔ InjectivelyPathConnectedSpace X := by
  rw [Homeomorph.injectivelyPathConnectedSpace_iff (equivBlowUp (X := X))]
  exact ⟨fun _ ↦ injectivelyPathConnectedSpace_of_blow,
      fun _ ↦ injectivelyPathConnectedSpace_blow_of⟩

/-- `IndiscreteLoopBlowUp X` is never strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : StronglyConnectedSpace (Blow X hX) :=
    (Homeomorph.stronglyConnectedSpace_iff (equivBlowUp (X := X))).mp h
  let f : C(Blow X hX, ℝ) :=
    ⟨(WedgeAt.paste (fun _ : X ↦ (1 : ℝ)) (fun c : Circle ↦ (c : ℂ).re)) ∘ PointBlowUp.retract,
      (WedgeAt.continuous_paste continuous_const
        (Complex.continuous_re.comp continuous_circle_coe)
        (show (1 : ℝ) = ((1 : Circle) : ℂ).re by simp)).comp
        PointBlowUp.continuous_retract⟩
  have h1 := StronglyConnectedSpace.apply_eq_apply f .dup (.of .glue)
  have hd : f .dup = -1 := by
    simp only [f, ContinuousMap.coe_mk, Function.comp_apply, PointBlowUp.retract_dup]
    rw [WedgeAt.paste_inr (fun _ : X ↦ (1 : ℝ)) (fun c : Circle ↦ (c : ℂ).re)
      (show (1 : ℝ) = ((1 : Circle) : ℂ).re by simp)]
    simp
  have hg : f (.of .glue) = 1 := rfl
  linarith

/-- `IndiscreteLoopBlowUp X` is never totally path-disconnected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : TotallyPathDisconnectedSpace (Blow X hX) :=
    (Homeomorph.totallyPathDisconnectedSpace_iff (equivBlowUp (X := X))).mp h
  have hjoin : Joined (PointBlowUp.of (WedgeAt.inr (-1 : Circle)) : Blow X hX)
      (.of (WedgeAt.inr 1)) :=
    (PathPreconnectedSpace.joined (-1 : Circle) 1).map
      (PointBlowUp.continuous_of.comp WedgeAt.continuous_inr)
  have heq := TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoin
  exact neg_one_ne_one_circle (WedgeAt.inr_injective (PointBlowUp.of_injective heq))

/-- `IndiscreteLoopBlowUp X` is never hyperconnected. -/
theorem not_preirreducibleSpace : ¬PreirreducibleSpace (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : PreirreducibleSpace (Blow X hX) :=
    (Homeomorph.preirreducibleSpace_iff (equivBlowUp (X := X))).mp h
  let S₁ : Set Circle := {c : Circle | 0 < (c : ℂ).im}
  let S₂ : Set Circle := {c : Circle | (c : ℂ).im < 0}
  have hS₁o : IsOpen S₁ :=
    isOpen_lt continuous_const (Complex.continuous_im.comp continuous_circle_coe)
  have hS₂o : IsOpen S₂ :=
    isOpen_lt (Complex.continuous_im.comp continuous_circle_coe) continuous_const
  have h1S₁ : (1 : Circle) ∉ S₁ := by change ¬((0 : ℝ) < (1 : ℂ).im); simp
  have h1S₂ : (1 : Circle) ∉ S₂ := by change ¬((1 : ℂ).im < 0); simp
  have h1 : IsOpen (PointBlowUp.retract ⁻¹' (WedgeAt.inr '' S₁) : Set (Blow X hX)) :=
    (WedgeAt.isOpen_image_inr_of_notMem hS₁o h1S₁).preimage PointBlowUp.continuous_retract
  have h2 : IsOpen (PointBlowUp.retract ⁻¹' (WedgeAt.inr '' S₂) : Set (Blow X hX)) :=
    (WedgeAt.isOpen_image_inr_of_notMem hS₂o h1S₂).preimage PointBlowUp.continuous_retract
  have hc₁ : Circle.exp (π / 2) ∈ S₁ := by
    change 0 < (Complex.exp (↑(π / 2) * Complex.I)).im
    rw [Complex.exp_mul_I]; simp
  have hc₂ : Circle.exp (-(π / 2)) ∈ S₂ := by
    change (Complex.exp (↑(-(π / 2)) * Complex.I)).im < 0
    rw [Complex.exp_mul_I]; simp
  obtain ⟨z, -, ⟨a, ha, haeq⟩, ⟨b, hb, hbeq⟩⟩ := hB.isPreirreducible_univ _ _ h1 h2
    ⟨.of (WedgeAt.inr (Circle.exp (π / 2))), trivial, ⟨_, hc₁, rfl⟩⟩
    ⟨.of (WedgeAt.inr (Circle.exp (-(π / 2)))), trivial, ⟨_, hc₂, rfl⟩⟩
  have hab : a = b := WedgeAt.inr_injective (haeq.trans hbeq.symm)
  subst hab
  have ha' : 0 < (a : ℂ).im := ha
  have hb' : (a : ℂ).im < 0 := hb
  linarith

/-- `IndiscreteLoopBlowUp X` is never biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : BiconnectedSpace (Blow X hX) :=
    (Homeomorph.biconnectedSpace_iff (equivBlowUp (X := X))).mp h
  let f : ℝ → Blow X hX := fun s ↦ PointBlowUp.of (WedgeAt.inr (circleLoop s))
  have hf : Continuous f :=
    PointBlowUp.continuous_of.comp (WedgeAt.continuous_inr.comp continuous_circleLoop)
  let s₁ : Set ℝ := Icc (1 / 8) (3 / 8)
  let s₂ : Set ℝ := Icc (5 / 8) (7 / 8)
  have hdis : Disjoint (f '' s₁) (f '' s₂) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
    dsimp only [s₁, s₂, mem_Icc] at ha hb
    have hc := WedgeAt.inr_injective (PointBlowUp.of_injective hab)
    have hEq := circleLoop_injOn_Ico ⟨by linarith [hb.1], by linarith [hb.2]⟩
      ⟨by linarith [ha.1], by linarith [ha.2]⟩ hc
    linarith [ha.2, hb.1]
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_Icc.image f hf.continuousOn)
      (isPreconnected_Icc.image f hf.continuousOn) hdis with hs1 | hs2
  · have hc := WedgeAt.inr_injective (PointBlowUp.of_injective
      (hs1 (mem_image_of_mem f ⟨le_rfl, by norm_num⟩) (mem_image_of_mem f ⟨by norm_num, le_rfl⟩)))
    have hEq := circleLoop_injOn_Ico ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ hc
    norm_num at hEq
  · have hc := WedgeAt.inr_injective (PointBlowUp.of_injective
      (hs2 (mem_image_of_mem f ⟨le_rfl, by norm_num⟩) (mem_image_of_mem f ⟨by norm_num, le_rfl⟩)))
    have hEq := circleLoop_injOn_Ico ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ hc
    norm_num at hEq

/-- `IndiscreteLoopBlowUp X` is never zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (IndiscreteLoopBlowUp X) := by
  intro h
  have hB : ZeroDimensionalSpace (Blow X hX) :=
    (Homeomorph.zeroDimensionalSpace_iff (equivBlowUp (X := X))).mp h
  have hC : ZeroDimensionalSpace Circle :=
    zeroDimensionalSpace_of_isInducing
      ((PointBlowUp.isEmbedding_of (p := WedgeAt.inr (-1 : Circle))).isInducing.comp
        (WedgeAt.isClosedEmbedding_inr (y₀ := (1 : Circle))
          (ClosedPointWedge.isClosed_canonicalBasepoint hX)).isInducing)
  have htd : TotallyDisconnectedSpace Circle := inferInstance
  exact neg_one_ne_one_circle (htd.isTotallyDisconnected_univ _ (subset_univ _)
    isPreconnected_univ trivial trivial)

/-- Regularity is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem regularSpace_iff : RegularSpace (IndiscreteLoopBlowUp X) ↔ RegularSpace X := by
  rw [Homeomorph.regularSpace_iff (equivBlowUp (X := X)), PointBlowUp.regularSpace_iff,
    WedgeAt.regularSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Complete regularity is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (IndiscreteLoopBlowUp X) ↔ CompletelyRegularSpace X := by
  rw [Homeomorph.completelyRegularSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.completelyRegularSpace_iff,
    WedgeAt.completelyRegularSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Normality is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem normalSpace_iff : NormalSpace (IndiscreteLoopBlowUp X) ↔ NormalSpace X := by
  rw [Homeomorph.normalSpace_iff (equivBlowUp (X := X)), PointBlowUp.normalSpace_iff,
    WedgeAt.normalSpace_iff (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Complete normality is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (IndiscreteLoopBlowUp X) ↔ CompletelyNormalSpace X := by
  rw [Homeomorph.completelyNormalSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.completelyNormalSpace_iff,
    WedgeAt.completelyNormalSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Perfect normality is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (IndiscreteLoopBlowUp X) ↔ PerfectlyNormalSpace X := by
  rw [Homeomorph.perfectlyNormalSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.perfectlyNormalSpace_iff,
    WedgeAt.perfectlyNormalSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Connectedness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (IndiscreteLoopBlowUp X) ↔ PreconnectedSpace X := by
  rw [Homeomorph.preconnectedSpace_iff (equivBlowUp (X := X)), PointBlowUp.preconnectedSpace_iff,
    WedgeAt.preconnectedSpace_iff]
  exact and_iff_left inferInstance

/-- Path connectedness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (IndiscreteLoopBlowUp X) ↔ PathPreconnectedSpace X := by
  rw [Homeomorph.pathPreconnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.pathPreconnectedSpace_iff, WedgeAt.pathPreconnectedSpace_iff]
  exact and_iff_left inferInstance

/-- Local connectedness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (IndiscreteLoopBlowUp X) ↔ LocallyConnectedSpace X := by
  rw [Homeomorph.locallyConnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.locallyConnectedSpace_iff,
    WedgeAt.locallyConnectedSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Local path connectedness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (IndiscreteLoopBlowUp X) ↔ LocallyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace Circle := inferInstance
  rw [Homeomorph.locallyPathConnectedSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.locallyPathConnectedSpace_iff,
    WedgeAt.locallyPathConnectedSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Countable metacompactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (IndiscreteLoopBlowUp X) ↔ CountablyMetacompactSpace X := by
  rw [Homeomorph.countablyMetacompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.countablyMetacompactSpace_iff,
    WedgeAt.countablyMetacompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end Transfers

end IndiscreteLoopBlowUp

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Operators.WedgeBlowUpCovering
section _Consolidated_003

/-!
# Countability and compactness transfers for wedges and indiscrete blow-ups

This file proves exact preservation and reflection (`iff`) theorems for the eight countability and
compactness properties:

* first countability (`FirstCountableTopology`),
* second countability (`SecondCountableTopology`),
* separability (`TopologicalSpace.SeparableSpace`),
* the Lindelöf property (`LindelofSpace`),
* σ-compactness (`SigmaCompactSpace`),
* countable compactness (`CountablyCompactSpace`),
* sequential compactness (`SeqCompactSpace`),
* weak local compactness (`WeaklyLocallyCompactSpace`),

across surjective inducing maps, `PointBlowUp`, `WedgeAt` (at closed basepoints where needed),
`ClosedPointWedge`, `IndiscreteTailBlowUp`, and `IndiscreteLoopBlowUp`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

universe u v

/-! ### Countability and compactness along surjective inducing maps -/

namespace Topology.IsInducing

variable {X' : Type u} {X : Type v} [TopologicalSpace X'] [TopologicalSpace X] {f : X' → X}

private theorem isInducing_surjInv (hf : IsInducing f) (hs : Surjective f) :
    IsInducing (surjInv hs) := by
  have hcomp : f ∘ surjInv hs = id := funext (surjInv_eq hs)
  have hg : Continuous (surjInv hs) := hf.continuous_iff.2 (by rw [hcomp]; exact continuous_id)
  exact .of_comp hg hf.continuous (by rw [hcomp]; exact .id)

/-- Along a surjective inducing map, the domain is first countable if and only if the codomain
is. -/
theorem firstCountableTopology_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    FirstCountableTopology X' ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ (hf.isInducing_surjInv hs).firstCountableTopology,
    fun _ ↦ hf.firstCountableTopology⟩

/-- Along a surjective inducing map, the domain is second countable if and only if the codomain
is. -/
theorem secondCountableTopology_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    SecondCountableTopology X' ↔ SecondCountableTopology X :=
  ⟨fun _ ↦ (hf.isInducing_surjInv hs).secondCountableTopology,
    fun _ ↦ hf.secondCountableTopology⟩

/-- Along a surjective inducing map, the domain is separable if and only if the codomain is. -/
theorem separableSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    SeparableSpace X' ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ hs.denseRange.separableSpace hf.continuous, fun h ↦ ?_⟩
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  refine ⟨⟨surjInv hs '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x', hx'⟩
  obtain ⟨V, hVo, rfl⟩ := hf.isOpen_iff.1 hUo
  obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty V hVo ⟨f x', hx'⟩
  refine ⟨surjInv hs d, ?_, mem_image_of_mem _ hdD⟩
  simpa only [mem_preimage, surjInv_eq hs d] using hdV

/-- Along a surjective inducing map, the domain is σ-compact if and only if the codomain is. -/
theorem sigmaCompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    SigmaCompactSpace X' ↔ SigmaCompactSpace X := by
  constructor
  · intro _
    refine ⟨⟨fun n ↦ f '' compactCovering X' n,
      fun n ↦ (isCompact_compactCovering X' n).image hf.continuous, ?_⟩⟩
    rw [← image_iUnion, iUnion_compactCovering, image_univ_of_surjective hs]
  · intro _
    refine ⟨⟨fun n ↦ f ⁻¹' compactCovering X n, fun n ↦ ?_, ?_⟩⟩
    · rw [hf.isCompact_iff, image_preimage_eq _ hs]
      exact isCompact_compactCovering X n
    · rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- Along a surjective inducing map, the domain is countably compact if and only if the codomain
is. -/
theorem countablyCompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    CountablyCompactSpace X' ↔ CountablyCompactSpace X := by
  constructor
  · intro h
    rw [← isCountablyCompact_univ_iff, ← image_univ_of_surjective hs]
    exact h.isCountablyCompact_univ.image hf.continuous
  · intro h
    rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
    intro U hUo hUcov
    choose V hVo hVU using fun n ↦ hf.isOpen_iff.1 (hUo n)
    have hVcov : (univ : Set X) ⊆ ⋃ n, V n := fun x _ ↦ by
      obtain ⟨x', rfl⟩ := hs x
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov (mem_univ x'))
      rw [← hVU n] at hn
      exact mem_iUnion.2 ⟨n, hn⟩
    obtain ⟨t, ht⟩ :=
      isCountablyCompact_iff_countable_open_cover.1 h.isCountablyCompact_univ V hVo hVcov
    refine ⟨t, fun x' _ ↦ ?_⟩
    obtain ⟨n, hnt, hn⟩ := mem_iUnion₂.1 (ht (mem_univ (f x')))
    refine mem_iUnion₂.2 ⟨n, hnt, ?_⟩
    rw [← hVU n]
    exact hn

/-- Along a surjective inducing map, the domain is sequentially compact if and only if the codomain
is. -/
theorem seqCompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    SeqCompactSpace X' ↔ SeqCompactSpace X := by
  constructor
  · intro h
    rw [← isSeqCompact_univ_iff, ← image_univ_of_surjective hs]
    exact h.isSeqCompact_univ.image hf.continuous.seqContinuous
  · intro h
    rw [← isSeqCompact_univ_iff]
    intro u _
    obtain ⟨y, -, φ, hφ, hlim⟩ := h.isSeqCompact_univ (x := f ∘ u) (fun _ ↦ mem_univ _)
    refine ⟨surjInv hs y, mem_univ _, φ, hφ, ?_⟩
    rw [hf.tendsto_nhds_iff, surjInv_eq hs y]
    exact hlim

/-- Along a surjective inducing map, the domain is weakly locally compact if and only if the
codomain is. -/
theorem weaklyLocallyCompactSpace_iff_of_surjective (hf : IsInducing f) (hs : Surjective f) :
    WeaklyLocallyCompactSpace X' ↔ WeaklyLocallyCompactSpace X := by
  constructor
  · intro _
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds (surjInv hs x)
    refine ⟨f '' K, hKc.image hf.continuous, ?_⟩
    simpa only [surjInv_eq hs x] using (hf.isOpenMap_of_surjective hs).image_mem_nhds hKn
  · intro _
    refine ⟨fun x' ↦ ?_⟩
    obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds (f x')
    refine ⟨f ⁻¹' K, ?_, hf.continuous.continuousAt.preimage_mem_nhds hKn⟩
    rw [hf.isCompact_iff, image_preimage_eq _ hs]
    exact hKc

end Topology.IsInducing

namespace TopologyByExample

/-! ### Single-point indiscrete blow-up -/

namespace PointBlowUp

variable {X : Type u} [TopologicalSpace X] {p : X}

/-- First countability is preserved and reflected by `PointBlowUp`. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (PointBlowUp X p) ↔ FirstCountableTopology X :=
  isInducing_retract.firstCountableTopology_iff_of_surjective retract_surjective

/-- Second countability is preserved and reflected by `PointBlowUp`. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (PointBlowUp X p) ↔ SecondCountableTopology X :=
  isInducing_retract.secondCountableTopology_iff_of_surjective retract_surjective

/-- Separability is preserved and reflected by `PointBlowUp`. -/
theorem separableSpace_iff :
    SeparableSpace (PointBlowUp X p) ↔ SeparableSpace X :=
  isInducing_retract.separableSpace_iff_of_surjective retract_surjective

/-- The Lindelöf property is preserved and reflected by `PointBlowUp`. -/
theorem lindelofSpace_iff :
    LindelofSpace (PointBlowUp X p) ↔ LindelofSpace X :=
  isInducing_retract.lindelofSpace_iff_of_surjective retract_surjective

/-- σ-compactness is preserved and reflected by `PointBlowUp`. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (PointBlowUp X p) ↔ SigmaCompactSpace X :=
  isInducing_retract.sigmaCompactSpace_iff_of_surjective retract_surjective

/-- Countable compactness is preserved and reflected by `PointBlowUp`. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (PointBlowUp X p) ↔ CountablyCompactSpace X :=
  isInducing_retract.countablyCompactSpace_iff_of_surjective retract_surjective

/-- Sequential compactness is preserved and reflected by `PointBlowUp`. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (PointBlowUp X p) ↔ SeqCompactSpace X :=
  isInducing_retract.seqCompactSpace_iff_of_surjective retract_surjective

/-- Weak local compactness is preserved and reflected by `PointBlowUp`. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (PointBlowUp X p) ↔ WeaklyLocallyCompactSpace X :=
  isInducing_retract.weaklyLocallyCompactSpace_iff_of_surjective retract_surjective

end PointBlowUp

/-! ### Wedge sum at explicit basepoints -/

namespace WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem retractLeft_surjective :
    Surjective (retractLeft (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
  fun x ↦ ⟨inl x, retractLeft_inl x⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem retractRight_surjective :
    Surjective (retractRight (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
  fun y ↦ ⟨inr y, retractRight_inr y⟩

private theorem nhds_glue_eq :
    𝓝 (glue : WedgeAt X Y x₀ y₀) = map inl (𝓝 x₀) ⊔ map inr (𝓝 y₀) := by
  refine le_antisymm ?_ (sup_le ?_ ?_)
  · intro s hs
    obtain ⟨h1, h2⟩ := mem_sup.1 hs
    obtain ⟨U, hUs, hUo, hx₀U⟩ := mem_nhds_iff.1 h1
    obtain ⟨V, hVs, hVo, hy₀V⟩ := mem_nhds_iff.1 h2
    exact mem_of_superset
      ((isOpen_union_image hUo hVo hx₀U hy₀V).mem_nhds (Or.inl ⟨x₀, hx₀U, inl_base⟩))
      (union_subset (image_subset_iff.2 hUs) (image_subset_iff.2 hVs))
  · exact show Tendsto _ _ _ by
      simpa only [inl_base] using
        (continuous_inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)).tendsto x₀
  · exact show Tendsto _ _ _ by
      simpa only [inr_base] using
        (continuous_inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)).tendsto y₀

private theorem nhds_left_eq (hx₀ : IsClosed ({x₀} : Set X)) (x : {x : X // x ≠ x₀}) :
    𝓝 (left x : WedgeAt X Y x₀ y₀) = map inl (𝓝 x.val) := by
  refine le_antisymm ?_ (show Tendsto _ _ _ by
    simpa only [inl_of_ne x.property, Subtype.eta] using
      (continuous_inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)).tendsto x.val)
  intro s hs
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 (mem_map.1 hs)
  have hU'o : IsOpen (U \ {x₀}) := hUo.sdiff hx₀
  exact mem_of_superset
    ((isOpen_image_inl_of_notMem hU'o (by simp)).mem_nhds
      ⟨x.val, ⟨hxU, x.property⟩, inl_of_ne x.property⟩)
    (image_subset_iff.2 (sdiff_subset.trans hUs))

private theorem nhds_right_eq (hy₀ : IsClosed ({y₀} : Set Y)) (y : {y : Y // y ≠ y₀}) :
    𝓝 (right y : WedgeAt X Y x₀ y₀) = map inr (𝓝 y.val) := by
  refine le_antisymm ?_ (show Tendsto _ _ _ by
    simpa only [inr_of_ne y.property, Subtype.eta] using
      (continuous_inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)).tendsto y.val)
  intro s hs
  obtain ⟨V, hVs, hVo, hyV⟩ := mem_nhds_iff.1 (mem_map.1 hs)
  have hV'o : IsOpen (V \ {y₀}) := hVo.sdiff hy₀
  exact mem_of_superset
    ((isOpen_image_inr_of_notMem hV'o (by simp)).mem_nhds
      ⟨y.val, ⟨hyV, y.property⟩, inr_of_ne y.property⟩)
    (image_subset_iff.2 (sdiff_subset.trans hVs))

/-- A wedge sum at closed basepoints is first countable if and only if both summands are first
countable. -/
theorem firstCountableTopology_iff
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    FirstCountableTopology (WedgeAt X Y x₀ y₀) ↔
      FirstCountableTopology X ∧ FirstCountableTopology Y := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_inl (x₀ := x₀) hy₀).isEmbedding.firstCountableTopology,
    (isClosedEmbedding_inr (y₀ := y₀) hx₀).isEmbedding.firstCountableTopology⟩,
    fun ⟨_, _⟩ ↦ ⟨fun z ↦ ?_⟩⟩
  cases z with
  | glue =>
    rw [nhds_glue_eq]
    infer_instance
  | left x =>
    rw [nhds_left_eq hx₀ x]
    infer_instance
  | right y =>
    rw [nhds_right_eq hy₀ y]
    infer_instance

/-- A wedge sum at closed basepoints is second countable if and only if both summands are second
countable. -/
theorem secondCountableTopology_iff
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    SecondCountableTopology (WedgeAt X Y x₀ y₀) ↔
      SecondCountableTopology X ∧ SecondCountableTopology Y := by
  refine ⟨fun _ ↦
      ⟨(isClosedEmbedding_inl (x₀ := x₀) hy₀).isEmbedding.isInducing.secondCountableTopology,
       (isClosedEmbedding_inr (y₀ := y₀) hx₀).isEmbedding.isInducing.secondCountableTopology⟩,
    fun ⟨_, _⟩ ↦ ?_⟩
  let BX : Set (Set X) := countableBasis X
  let BY : Set (Set Y) := countableBasis Y
  let B₁ : Set (Set (WedgeAt X Y x₀ y₀)) := (fun U ↦ inl '' (U \ {x₀})) '' BX
  let B₂ : Set (Set (WedgeAt X Y x₀ y₀)) := (fun V ↦ inr '' (V \ {y₀})) '' BY
  let B₃ : Set (Set (WedgeAt X Y x₀ y₀)) :=
    (fun p : Set X × Set Y ↦ inl '' p.1 ∪ inr '' p.2) ''
      ({U ∈ BX | x₀ ∈ U} ×ˢ {V ∈ BY | y₀ ∈ V})
  have hBcount : ((B₁ ∪ B₂) ∪ B₃).Countable := by
    refine (((countable_countableBasis X).image _).union
      ((countable_countableBasis Y).image _)).union ?_
    exact (((countable_countableBasis X).mono (sep_subset _ _)).prod
      ((countable_countableBasis Y).mono (sep_subset _ _))).image _
  refine IsTopologicalBasis.secondCountableTopology (b := (B₁ ∪ B₂) ∪ B₃) ?_ hBcount
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z W hzW hWo ↦ ?_
  · rintro w ((⟨U, hU, rfl⟩ | ⟨V, hV, rfl⟩) | ⟨⟨U, V⟩, ⟨⟨hU, hx₀U⟩, ⟨hV, hy₀V⟩⟩, rfl⟩)
    · exact isOpen_image_inl_of_notMem
        ((isOpen_of_mem_countableBasis hU).sdiff hx₀) (by simp)
    · exact isOpen_image_inr_of_notMem
        ((isOpen_of_mem_countableBasis hV).sdiff hy₀) (by simp)
    · exact isOpen_union_image (isOpen_of_mem_countableBasis hU)
        (isOpen_of_mem_countableBasis hV) hx₀U hy₀V
  · cases z with
    | glue =>
      obtain ⟨U, hU, hx₀U, hUW⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
        (show x₀ ∈ inl (x₀ := x₀) (y₀ := y₀) ⁻¹' W by simpa using hzW) hWo.1
      obtain ⟨V, hV, hy₀V, hVW⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
        (show y₀ ∈ inr (x₀ := x₀) (y₀ := y₀) ⁻¹' W by simpa using hzW) hWo.2
      exact ⟨inl '' U ∪ inr '' V, Or.inr ⟨(U, V), ⟨⟨hU, hx₀U⟩, ⟨hV, hy₀V⟩⟩, rfl⟩,
        Or.inl ⟨x₀, hx₀U, inl_base⟩,
        union_subset (image_subset_iff.2 hUW) (image_subset_iff.2 hVW)⟩
    | left x =>
      have hxO : x.val ∈ inl (x₀ := x₀) (y₀ := y₀) ⁻¹' W \ {x₀} :=
        ⟨by simpa [inl_of_ne x.property] using hzW, x.property⟩
      obtain ⟨U, hU, hxU, hUW⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
        hxO (hWo.1.sdiff hx₀)
      exact ⟨inl '' (U \ {x₀}), Or.inl (Or.inl ⟨U, hU, rfl⟩),
        ⟨x.val, ⟨hxU, x.property⟩, inl_of_ne x.property⟩,
        image_subset_iff.2 (sdiff_subset.trans (hUW.trans sdiff_subset))⟩
    | right y =>
      have hyO : y.val ∈ inr (x₀ := x₀) (y₀ := y₀) ⁻¹' W \ {y₀} :=
        ⟨by simpa [inr_of_ne y.property] using hzW, y.property⟩
      obtain ⟨V, hV, hyV, hVW⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open
        hyO (hWo.2.sdiff hy₀)
      exact ⟨inr '' (V \ {y₀}), Or.inl (Or.inr ⟨V, hV, rfl⟩),
        ⟨y.val, ⟨hyV, y.property⟩, inr_of_ne y.property⟩,
        image_subset_iff.2 (sdiff_subset.trans (hVW.trans sdiff_subset))⟩

/-- A wedge sum `WedgeAt X Y x₀ y₀` is separable if and only if both summands are separable. -/
theorem separableSpace_iff :
    SeparableSpace (WedgeAt X Y x₀ y₀) ↔ SeparableSpace X ∧ SeparableSpace Y := by
  constructor
  · intro _
    have hL := retractLeft_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    have hR := retractRight_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    exact ⟨hL.denseRange.separableSpace continuous_retractLeft,
      hR.denseRange.separableSpace continuous_retractRight⟩
  · rintro ⟨hX, hY⟩
    obtain ⟨DX, hDXc, hDXd⟩ := hX.exists_countable_dense
    obtain ⟨DY, hDYc, hDYd⟩ := hY.exists_countable_dense
    refine ⟨⟨inl '' DX ∪ inr '' DY, (hDXc.image _).union (hDYc.image _), ?_⟩⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨z, hzW⟩
    cases z with
    | glue =>
      obtain ⟨d, hdW, hdD⟩ := hDXd.inter_open_nonempty (inl ⁻¹' W) hWo.1
        ⟨x₀, by simpa using hzW⟩
      exact ⟨inl d, hdW, Or.inl (mem_image_of_mem _ hdD)⟩
    | left x =>
      obtain ⟨d, hdW, hdD⟩ := hDXd.inter_open_nonempty (inl ⁻¹' W) hWo.1
        ⟨x.val, by simpa [inl_of_ne x.property] using hzW⟩
      exact ⟨inl d, hdW, Or.inl (mem_image_of_mem _ hdD)⟩
    | right y =>
      obtain ⟨d, hdW, hdD⟩ := hDYd.inter_open_nonempty (inr ⁻¹' W) hWo.2
        ⟨y.val, by simpa [inr_of_ne y.property] using hzW⟩
      exact ⟨inr d, hdW, Or.inr (mem_image_of_mem _ hdD)⟩

/-- A wedge sum `WedgeAt X Y x₀ y₀` is Lindelöf if and only if both summands are Lindelöf. -/
theorem lindelofSpace_iff :
    LindelofSpace (WedgeAt X Y x₀ y₀) ↔ LindelofSpace X ∧ LindelofSpace Y := by
  constructor
  · intro h
    have hL := retractLeft_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    have hR := retractRight_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    refine ⟨?_, ?_⟩
    · rw [← isLindelof_univ_iff, ← image_univ_of_surjective hL]
      exact h.isLindelof_univ.image continuous_retractLeft
    · rw [← isLindelof_univ_iff, ← image_univ_of_surjective hR]
      exact h.isLindelof_univ.image continuous_retractRight
  · rintro ⟨_, _⟩
    rw [← isLindelof_univ_iff, ← range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀)]
    exact (isLindelof_range continuous_inl).union (isLindelof_range continuous_inr)

/-- A wedge sum `WedgeAt X Y x₀ y₀` is σ-compact if and only if both summands are σ-compact. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (WedgeAt X Y x₀ y₀) ↔ SigmaCompactSpace X ∧ SigmaCompactSpace Y := by
  constructor
  · intro _
    refine ⟨⟨⟨fun n ↦ retractLeft '' compactCovering (WedgeAt X Y x₀ y₀) n,
      fun n ↦ (isCompact_compactCovering _ n).image continuous_retractLeft, ?_⟩⟩,
      ⟨⟨fun n ↦ retractRight '' compactCovering (WedgeAt X Y x₀ y₀) n,
      fun n ↦ (isCompact_compactCovering _ n).image continuous_retractRight, ?_⟩⟩⟩
    · rw [← image_iUnion, iUnion_compactCovering,
        image_univ_of_surjective retractLeft_surjective]
    · rw [← image_iUnion, iUnion_compactCovering,
        image_univ_of_surjective retractRight_surjective]
  · rintro ⟨_, _⟩
    refine ⟨⟨fun n ↦ inl '' compactCovering X n ∪ inr '' compactCovering Y n,
      fun n ↦ ((isCompact_compactCovering X n).image continuous_inl).union
        ((isCompact_compactCovering Y n).image continuous_inr), ?_⟩⟩
    rw [iUnion_union_distrib, ← image_iUnion, ← image_iUnion, iUnion_compactCovering,
      iUnion_compactCovering, image_univ, image_univ, range_inl_union_range_inr]

/-- A wedge sum `WedgeAt X Y x₀ y₀` is countably compact if and only if both summands are countably
compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (WedgeAt X Y x₀ y₀) ↔
      CountablyCompactSpace X ∧ CountablyCompactSpace Y := by
  constructor
  · intro h
    have hL := retractLeft_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    have hR := retractRight_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    refine ⟨?_, ?_⟩
    · rw [← isCountablyCompact_univ_iff, ← image_univ_of_surjective hL]
      exact h.isCountablyCompact_univ.image continuous_retractLeft
    · rw [← isCountablyCompact_univ_iff, ← image_univ_of_surjective hR]
      exact h.isCountablyCompact_univ.image continuous_retractRight
  · rintro ⟨hX, hY⟩
    rw [← isCountablyCompact_univ_iff, ← range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀),
      ← image_univ, ← image_univ]
    exact (hX.isCountablyCompact_univ.image continuous_inl).union
      (hY.isCountablyCompact_univ.image continuous_inr)

/-- A wedge sum `WedgeAt X Y x₀ y₀` is sequentially compact if and only if both summands are
sequentially compact. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (WedgeAt X Y x₀ y₀) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y := by
  constructor
  · intro h
    have hL := retractLeft_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    have hR := retractRight_surjective (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
    refine ⟨?_, ?_⟩
    · rw [← isSeqCompact_univ_iff, ← image_univ_of_surjective hL]
      exact h.isSeqCompact_univ.image continuous_retractLeft.seqContinuous
    · rw [← isSeqCompact_univ_iff, ← image_univ_of_surjective hR]
      exact h.isSeqCompact_univ.image continuous_retractRight.seqContinuous
  · rintro ⟨hX, hY⟩
    rw [← isSeqCompact_univ_iff, ← range_inl_union_range_inr (x₀ := x₀) (y₀ := y₀),
      ← image_univ, ← image_univ]
    exact (hX.isSeqCompact_univ.image continuous_inl.seqContinuous).union
      (hY.isSeqCompact_univ.image continuous_inr.seqContinuous)

/-- A wedge sum at closed basepoints is weakly locally compact if and only if both summands are
weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff
    (hx₀ : IsClosed ({x₀} : Set X)) (hy₀ : IsClosed ({y₀} : Set Y)) :
    WeaklyLocallyCompactSpace (WedgeAt X Y x₀ y₀) ↔
      WeaklyLocallyCompactSpace X ∧ WeaklyLocallyCompactSpace Y := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_inl (x₀ := x₀) hy₀).weaklyLocallyCompactSpace,
    (isClosedEmbedding_inr (y₀ := y₀) hx₀).weaklyLocallyCompactSpace⟩,
    fun ⟨_, _⟩ ↦ ⟨fun z ↦ ?_⟩⟩
  cases z with
  | glue =>
    obtain ⟨KX, hKXc, hKXn⟩ := exists_compact_mem_nhds x₀
    obtain ⟨KY, hKYc, hKYn⟩ := exists_compact_mem_nhds y₀
    obtain ⟨UX, hUXK, hUXo, hx₀UX⟩ := mem_nhds_iff.1 hKXn
    obtain ⟨UY, hUYK, hUYo, hy₀UY⟩ := mem_nhds_iff.1 hKYn
    exact ⟨inl '' KX ∪ inr '' KY,
      (hKXc.image continuous_inl).union (hKYc.image continuous_inr),
      mem_of_superset ((isOpen_union_image hUXo hUYo hx₀UX hy₀UY).mem_nhds
        (Or.inl ⟨x₀, hx₀UX, inl_base⟩))
        (union_subset_union (image_mono hUXK) (image_mono hUYK))⟩
  | left x =>
    obtain ⟨KX, hKXc, hKXn⟩ := exists_compact_mem_nhds x.val
    obtain ⟨UX, hUXK, hUXo, hxUX⟩ := mem_nhds_iff.1 hKXn
    by_cases hx₀UX : x₀ ∈ UX
    · obtain ⟨KY, hKYc, hKYn⟩ := exists_compact_mem_nhds y₀
      obtain ⟨UY, hUYK, hUYo, hy₀UY⟩ := mem_nhds_iff.1 hKYn
      exact ⟨inl '' KX ∪ inr '' KY,
        (hKXc.image continuous_inl).union (hKYc.image continuous_inr),
        mem_of_superset ((isOpen_union_image hUXo hUYo hx₀UX hy₀UY).mem_nhds
          (Or.inl ⟨x.val, hxUX, inl_of_ne x.property⟩))
          (union_subset_union (image_mono hUXK) (image_mono hUYK))⟩
    · exact ⟨inl '' KX, hKXc.image continuous_inl,
        mem_of_superset ((isOpen_image_inl_of_notMem hUXo hx₀UX).mem_nhds
          ⟨x.val, hxUX, inl_of_ne x.property⟩) (image_mono hUXK)⟩
  | right y =>
    obtain ⟨KY, hKYc, hKYn⟩ := exists_compact_mem_nhds y.val
    obtain ⟨UY, hUYK, hUYo, hyUY⟩ := mem_nhds_iff.1 hKYn
    by_cases hy₀UY : y₀ ∈ UY
    · obtain ⟨KX, hKXc, hKXn⟩ := exists_compact_mem_nhds x₀
      obtain ⟨UX, hUXK, hUXo, hx₀UX⟩ := mem_nhds_iff.1 hKXn
      exact ⟨inl '' KX ∪ inr '' KY,
        (hKXc.image continuous_inl).union (hKYc.image continuous_inr),
        mem_of_superset ((isOpen_union_image hUXo hUYo hx₀UX hy₀UY).mem_nhds
          (Or.inr ⟨y.val, hyUY, inr_of_ne y.property⟩))
          (union_subset_union (image_mono hUXK) (image_mono hUYK))⟩
    · exact ⟨inr '' KY, hKYc.image continuous_inr,
        mem_of_superset ((isOpen_image_inr_of_notMem hUYo hy₀UY).mem_nhds
          ⟨y.val, hyUY, inr_of_ne y.property⟩) (image_mono hUYK)⟩

end WedgeAt

/-! ### Closed-point wedge sum -/

namespace ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge sum is first countable if and only if both summands are first
countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (ClosedPointWedge X Y) ↔
      FirstCountableTopology X ∧ FirstCountableTopology Y :=
  (Homeomorph.firstCountableTopology_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.firstCountableTopology_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge sum is second countable if and only if both summands are second
countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (ClosedPointWedge X Y) ↔
      SecondCountableTopology X ∧ SecondCountableTopology Y :=
  (Homeomorph.secondCountableTopology_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.secondCountableTopology_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge sum is separable if and only if both summands are separable. -/
theorem separableSpace_iff :
    SeparableSpace (ClosedPointWedge X Y) ↔ SeparableSpace X ∧ SeparableSpace Y :=
  (Homeomorph.separableSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.separableSpace_iff

/-- A closed-point wedge sum is Lindelöf if and only if both summands are Lindelöf. -/
theorem lindelofSpace_iff :
    LindelofSpace (ClosedPointWedge X Y) ↔ LindelofSpace X ∧ LindelofSpace Y :=
  (Homeomorph.lindelofSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.lindelofSpace_iff

/-- A closed-point wedge sum is σ-compact if and only if both summands are σ-compact. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (ClosedPointWedge X Y) ↔ SigmaCompactSpace X ∧ SigmaCompactSpace Y :=
  (Homeomorph.sigmaCompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.sigmaCompactSpace_iff

/-- A closed-point wedge sum is countably compact if and only if both summands are countably
compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (ClosedPointWedge X Y) ↔
      CountablyCompactSpace X ∧ CountablyCompactSpace Y :=
  (Homeomorph.countablyCompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.countablyCompactSpace_iff

/-- A closed-point wedge sum is sequentially compact if and only if both summands are sequentially
compact. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (ClosedPointWedge X Y) ↔ SeqCompactSpace X ∧ SeqCompactSpace Y :=
  (Homeomorph.seqCompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    WedgeAt.seqCompactSpace_iff

/-- A closed-point wedge sum is weakly locally compact if and only if both summands are weakly
locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (ClosedPointWedge X Y) ↔
      WeaklyLocallyCompactSpace X ∧ WeaklyLocallyCompactSpace Y :=
  (Homeomorph.weaklyLocallyCompactSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (WedgeAt.weaklyLocallyCompactSpace_iff
      (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

end ClosedPointWedge

/-! ### Indiscrete tail blow-up -/

namespace IndiscreteTailBlowUp

variable {X : Type u} [TopologicalSpace X] [hX : HasClosedPoint X]

/-- First countability is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (IndiscreteTailBlowUp X) ↔ FirstCountableTopology X := by
  rw [Homeomorph.firstCountableTopology_iff (equivBlowUp (X := X)),
    PointBlowUp.firstCountableTopology_iff,
    WedgeAt.firstCountableTopology_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Second countability is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (IndiscreteTailBlowUp X) ↔ SecondCountableTopology X := by
  rw [Homeomorph.secondCountableTopology_iff (equivBlowUp (X := X)),
    PointBlowUp.secondCountableTopology_iff,
    WedgeAt.secondCountableTopology_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Separability is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem separableSpace_iff :
    SeparableSpace (IndiscreteTailBlowUp X) ↔ SeparableSpace X := by
  rw [Homeomorph.separableSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.separableSpace_iff, WedgeAt.separableSpace_iff]
  exact and_iff_left inferInstance

/-- The Lindelöf property is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem lindelofSpace_iff :
    LindelofSpace (IndiscreteTailBlowUp X) ↔ LindelofSpace X := by
  rw [Homeomorph.lindelofSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.lindelofSpace_iff, WedgeAt.lindelofSpace_iff]
  exact and_iff_left inferInstance

/-- σ-compactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (IndiscreteTailBlowUp X) ↔ SigmaCompactSpace X := by
  rw [Homeomorph.sigmaCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.sigmaCompactSpace_iff, WedgeAt.sigmaCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Countable compactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (IndiscreteTailBlowUp X) ↔ CountablyCompactSpace X := by
  rw [Homeomorph.countablyCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.countablyCompactSpace_iff, WedgeAt.countablyCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Sequential compactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (IndiscreteTailBlowUp X) ↔ SeqCompactSpace X := by
  rw [Homeomorph.seqCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.seqCompactSpace_iff, WedgeAt.seqCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Weak local compactness is preserved and reflected by `IndiscreteTailBlowUp`. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (IndiscreteTailBlowUp X) ↔ WeaklyLocallyCompactSpace X := by
  rw [Homeomorph.weaklyLocallyCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.weaklyLocallyCompactSpace_iff,
    WedgeAt.weaklyLocallyCompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end IndiscreteTailBlowUp

/-! ### Indiscrete loop blow-up -/

namespace IndiscreteLoopBlowUp

variable {X : Type u} [TopologicalSpace X] [hX : HasClosedPoint X]

/-- First countability is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (IndiscreteLoopBlowUp X) ↔ FirstCountableTopology X := by
  rw [Homeomorph.firstCountableTopology_iff (equivBlowUp (X := X)),
    PointBlowUp.firstCountableTopology_iff,
    WedgeAt.firstCountableTopology_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Second countability is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (IndiscreteLoopBlowUp X) ↔ SecondCountableTopology X := by
  rw [Homeomorph.secondCountableTopology_iff (equivBlowUp (X := X)),
    PointBlowUp.secondCountableTopology_iff,
    WedgeAt.secondCountableTopology_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

/-- Separability is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem separableSpace_iff :
    SeparableSpace (IndiscreteLoopBlowUp X) ↔ SeparableSpace X := by
  rw [Homeomorph.separableSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.separableSpace_iff, WedgeAt.separableSpace_iff]
  exact and_iff_left inferInstance

/-- The Lindelöf property is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem lindelofSpace_iff :
    LindelofSpace (IndiscreteLoopBlowUp X) ↔ LindelofSpace X := by
  rw [Homeomorph.lindelofSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.lindelofSpace_iff, WedgeAt.lindelofSpace_iff]
  exact and_iff_left inferInstance

/-- σ-compactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (IndiscreteLoopBlowUp X) ↔ SigmaCompactSpace X := by
  rw [Homeomorph.sigmaCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.sigmaCompactSpace_iff, WedgeAt.sigmaCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Countable compactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (IndiscreteLoopBlowUp X) ↔ CountablyCompactSpace X := by
  rw [Homeomorph.countablyCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.countablyCompactSpace_iff, WedgeAt.countablyCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Sequential compactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem seqCompactSpace_iff :
    SeqCompactSpace (IndiscreteLoopBlowUp X) ↔ SeqCompactSpace X := by
  rw [Homeomorph.seqCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.seqCompactSpace_iff, WedgeAt.seqCompactSpace_iff]
  exact and_iff_left inferInstance

/-- Weak local compactness is preserved and reflected by `IndiscreteLoopBlowUp`. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (IndiscreteLoopBlowUp X) ↔ WeaklyLocallyCompactSpace X := by
  rw [Homeomorph.weaklyLocallyCompactSpace_iff (equivBlowUp (X := X)),
    PointBlowUp.weaklyLocallyCompactSpace_iff,
    WedgeAt.weaklyLocallyCompactSpace_iff
      (ClosedPointWedge.isClosed_canonicalBasepoint hX) isClosed_singleton]
  exact and_iff_left inferInstance

end IndiscreteLoopBlowUp

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Operators.WedgeDomain
section _Consolidated_004

/-!
# Domain-theoretic properties of a closed-point wedge

Irreducible and directed sets lie in one closed arm. Compact saturated sets
have compact saturated traces in both arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

namespace WedgeAt

private theorem in_arm {S A B : Set Z} (hi : IsPreirreducible S)
    (ha : IsClosed A) (hb : IsClosed B) (he : A ∪ B = univ) : S ⊆ A ∨ S ⊆ B := by
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨z, _, hz, hz'⟩ :=
    hi Aᶜ Bᶜ ha.isOpen_compl hb.isOpen_compl ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  exact (show z ∈ A ∪ B by rw [he]; trivial).elim hz hz'

private theorem generic [SoberSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) (hinv : Function.LeftInverse r f)
    {S : Set Z} (hi : IsIrreducible S) (hc : IsClosed S) (hs : S ⊆ range f) :
    ∃ z, IsGenericPoint z S := by
  obtain ⟨x, hx⟩ := QuasiSober.sober (hi.image r hr.continuousOn).closure isClosed_closure
  have he : f '' (r '' S) = S := by
    rw [image_image]
    refine (image_congr (g := id) ?_).trans (image_id S)
    intro z hz
    obtain ⟨y, rfl⟩ := hs hz
    exact congrArg f (hinv y)
  exact ⟨f x, by simpa only [closure_image_closure hf, he, hc.closure_eq] using hx.image hf⟩

private theorem lub [DSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) {D : Set Z}
    (hne : D.Nonempty) (hd : DirectedOn SpecLE D) (he : ∀ z ∈ D, f (r z) = z) :
    ∃ s, IsSpecLUB D s ∧ s ∈ closure D := by
  have hd' : DirectedOn SpecLE (r '' D) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hzx, hzy⟩ := hd x hx y hy
    exact ⟨_, mem_image_of_mem _ hz, hzx.map hr, hzy.map hr⟩
  obtain ⟨x, hx, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hne.image r) hd'
  have hm : f x ∈ closure D := by
    apply closure_mono (s := f '' (r '' D)) _ (image_closure_subset_closure_image hf
      (mem_image_of_mem f hc))
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    rwa [he z hz]
  refine ⟨_, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, hm⟩
  · simpa only [he z hz] using (hx.1 (r z) (mem_image_of_mem r hz)).map hf
  · exact closure_minimal (show D ⊆ closure {u} from fun z hz ↦ hu z hz) isClosed_closure hm

private theorem saturated {f : X → Z} (hf : Continuous f) {K : Set Z}
    (hs : IsSaturated K) : IsSaturated (f ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hy ↦
    isSaturated_iff_forall_specLE.mp hs _ hx _ (hy.map hf)

private theorem trace [WellFilteredSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {F : Set (Set Z)} (hn : F.Nonempty) (hd : DirectedOn (· ⊇ ·) F)
    (hk : ∀ K ∈ F, IsCompact K ∧ IsSaturated K) {U : Set Z}
    (ho : IsOpen U) (hu : ⋂₀ F ⊆ U) : ∃ K ∈ F, f ⁻¹' K ⊆ f ⁻¹' U := by
  have hd' : DirectedOn (· ⊇ ·) (preimage f '' F) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
    exact ⟨_, mem_image_of_mem _ hc, preimage_mono hca, preimage_mono hcb⟩
  have hk' : ∀ K ∈ preimage f '' F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨hf.isCompact_preimage (hk K hK).1, saturated hf.continuous (hk K hK).2⟩
  obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
    (hn.image _) hd' hk' _ (ho.preimage hf.continuous)
    (fun _ hx ↦ hu fun _ hK ↦ hx _ (mem_image_of_mem _ hK))
  exact ⟨K, hK, hsub⟩

private theorem compact_trace [CoherentSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {K L : Set Z} (hk : IsCompact K) (hs : IsSaturated K) (hl : IsCompact L)
    (ht : IsSaturated L) : IsCompact ((K ∩ L) ∩ range f) := by
  rw [← image_preimage_eq_inter_range, preimage_inter]
  exact (CoherentSpace.isCompact_inter _ _ (hf.isCompact_preimage hk)
    (saturated hf.continuous hs) (hf.isCompact_preimage hl)
    (saturated hf.continuous ht)).image hf.continuous

variable {x : X} {y : Y} (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))

include hx hy in
/-- Sobriety of a wedge at closed points. -/
theorem soberSpace_iff : SoberSpace (WedgeAt X Y x y) ↔ SoberSpace X ∧ SoberSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨soberSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      soberSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine { toT0Space := (t0Space_iff hx hy).mpr ⟨hX.toT0Space, hY.toT0Space⟩, sober := ?_ }
  intro F hi hc
  rcases in_arm hi.2 hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · exact generic hL.continuous continuous_retractLeft retractLeft_inl hi hc h
  · exact generic hR.continuous continuous_retractRight retractRight_inr hi hc h

include hx hy in
/-- Directed completeness with convergence on a wedge at closed points. -/
theorem dSpace_iff : DSpace (WedgeAt X Y x y) ↔ DSpace X ∧ DSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    obtain ⟨hl, hr⟩ := (t0Space_iff hx hy).mp h.t0
    exact ⟨⟨hl, fun _ hn hd ↦ lub continuous_retractLeft hL.continuous hn hd
      fun _ _ ↦ retractLeft_inl _⟩, ⟨hr, fun _ hn hd ↦
      lub continuous_retractRight hR.continuous hn hd fun _ _ ↦ retractRight_inr _⟩⟩
  rintro ⟨hX, hY⟩
  refine ⟨(t0Space_iff hx hy).mpr ⟨hX.t0, hY.t0⟩, fun D hn hd ↦ ?_⟩
  have hi : IsPreirreducible D := by
    rintro U V hu hv ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    obtain ⟨z, hz, haz, hbz⟩ := hd a ha b hb
    exact ⟨z, hz, specLE_iff_forall_isOpen.mp haz _ hu ha',
      specLE_iff_forall_isOpen.mp hbz _ hv hb'⟩
  rcases in_arm hi hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · refine lub hL.continuous continuous_retractLeft hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractLeft_inl]
  · refine lub hR.continuous continuous_retractRight hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractRight_inr]

include hx hy in
/-- Well-filteredness of a wedge at closed points. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (WedgeAt X Y x y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨wellFilteredSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      wellFilteredSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine ⟨fun F hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨A, ha, ha'⟩ := trace hL hn hd hk ho hu
  obtain ⟨B, hb, hb'⟩ := trace hR hn hd hk ho hu
  obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
  refine ⟨C, hc, fun z hz ↦ ?_⟩
  have h : z ∈ range inl ∪ range inr := by rw [range_inl_union_range_inr]; trivial
  rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact ha' (hca hz)
  · exact hb' (hcb hz)

include hx hy in
/-- The intersection of compact saturated sets is compact on each of the two closed arms. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] : CoherentSpace (WedgeAt X Y x y) where
  isCompact_inter K L hk hs hl ht := by
    have hL := isClosedEmbedding_inl (x₀ := x) hy
    have hR := isClosedEmbedding_inr (y₀ := y) hx
    have h := (compact_trace hL hk hs hl ht).union (compact_trace hR hk hs hl ht)
    rwa [← inter_union_distrib_left, range_inl_union_range_inr, inter_univ] at h

end WedgeAt

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is sober exactly when both summands are. -/
theorem soberSpace_iff : SoberSpace (ClosedPointWedge X Y) ↔ SoberSpace X ∧ SoberSpace Y :=
  (Homeomorph.soberSpace_iff equivWedgeAt).trans
    (WedgeAt.soberSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is a d-space exactly when both summands are. -/
theorem dSpace_iff : DSpace (ClosedPointWedge X Y) ↔ DSpace X ∧ DSpace Y :=
  (Homeomorph.dSpace_iff equivWedgeAt).trans
    (WedgeAt.dSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is well-filtered exactly when both summands are. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (ClosedPointWedge X Y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y :=
  (Homeomorph.wellFilteredSpace_iff equivWedgeAt).trans
    (WedgeAt.wellFilteredSpace_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge of coherent spaces is coherent. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] :
    CoherentSpace (ClosedPointWedge X Y) :=
  (Homeomorph.coherentSpace_iff equivWedgeAt).mpr
    (WedgeAt.coherentSpace (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

end ClosedPointWedge

end TopologyByExample

end

end _Consolidated_004
