/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.UniformCone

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
    #(X ⊕ Y) < (𝔠 : Cardinal.{max u v}) ↔
      #X < (𝔠 : Cardinal.{u}) ∧ #Y < (𝔠 : Cardinal.{v}) := by
  refine ⟨fun h ↦ ?_, fun ⟨hX, hY⟩ ↦ ?_⟩
  · have hX : Cardinal.lift.{v, u} #X < Cardinal.lift.{v, u} (𝔠 : Cardinal.{u}) := by
      have hle : Cardinal.lift.{v, u} #X ≤ #(X ⊕ Y) := by
        rw [mk_sum]
        exact le_self_add
      exact hle.trans_lt (by simpa [lift_continuum] using h)
    have hY : Cardinal.lift.{u, v} #Y < Cardinal.lift.{u, v} (𝔠 : Cardinal.{v}) := by
      have hle : Cardinal.lift.{u, v} #Y ≤ #(X ⊕ Y) := by
        rw [mk_sum]
        exact le_add_self
      exact hle.trans_lt (by simpa [lift_continuum] using h)
    exact ⟨Cardinal.lift_lt.mp hX, Cardinal.lift_lt.mp hY⟩
  · rw [mk_sum]
    have hX' : Cardinal.lift.{v, u} #X < (𝔠 : Cardinal.{max u v}) := by
      simpa [lift_continuum] using Cardinal.lift_lt.{u, v}.mpr hX
    have hY' : Cardinal.lift.{u, v} #Y < (𝔠 : Cardinal.{max u v}) := by
      simpa [lift_continuum] using Cardinal.lift_lt.{v, u}.mpr hY
    exact add_lt_of_lt aleph0_le_continuum hX' hY'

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
