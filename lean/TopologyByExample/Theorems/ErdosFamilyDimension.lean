/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ErdosFamily
import all TopologyByExample.Theorems.ErdosFamily
public import TopologyByExample.Theorems.FiniteZeroCover
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Dimension bounds for stars with a Polish space of labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.ErdosFamily

open PolishSpaces ClosedSetMetricCollapse

attribute [local instance high] boolMetric

private theorem branch_cover :
    ∃ A : Bool → Set CompleteErdosInfinity, (⋃ i, A i) = univ ∧
      ∀ i, ZeroDimensionalSpace (A i) := by
  have _ : HasSmallInductiveDimensionLE CompleteErdosSpace 1 :=
    CompleteErdosSpace.isometry_inclusion.isEmbedding.isInducing.hasSmallInductiveDimensionLT
      ErdosSpace.smallInductiveDimensionLE_one
  have e : {z : CompleteErdosInfinity // z ≠ CompleteErdosInfinity.point} ≃ₜ
      CompleteErdosSpace :=
    { toFun := CompleteErdosInfinity.punctureRecover
      invFun := fun x ↦ ⟨CompleteErdosInfinity.ofErdos x, CompleteErdosInfinity.ofErdos_ne_point x⟩
      left_inv := fun z ↦ Subtype.ext (CompleteErdosInfinity.ofErdos_punctureRecover z)
      right_inv := fun x ↦ Subtype.ext (NormInfinity.recover_embed x.val)
      continuous_toFun := CompleteErdosInfinity.continuous_punctureRecover
      continuous_invFun := CompleteErdosInfinity.continuous_ofErdos.subtype_mk _ }
  have _ : HasSmallInductiveDimensionLE
      {z : CompleteErdosInfinity // z ≠ CompleteErdosInfinity.point} 1 :=
    e.isEmbedding.isInducing.hasSmallInductiveDimensionLT inferInstance
  obtain ⟨A', B', hcov, hA', hB'⟩ :=
    exists_two_zeroDimensional_cover_insert_point CompleteErdosInfinity.point
      (exists_two_zeroDimensional_cover_of_ind_le_one (X := {z : CompleteErdosInfinity //
        z ≠ CompleteErdosInfinity.point}))
  refine ⟨fun i ↦ if i then A' else B', ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases (show x ∈ A' ∪ B' by rw [hcov]; trivial) with ha | hb
    · exact mem_iUnion.mpr ⟨true, ha⟩
    · exact mem_iUnion.mpr ⟨false, hb⟩
  · rintro (_ | _)
    · exact hB'
    · exact hA'

variable {X : Type} [MetricSpace X] [Nonempty X]

omit [Nonempty X] in
private theorem pull_cover {Y : Type} [TopologicalSpace Y] {p : X}
    {f : ({p}ᶜ : Set X) → Y} (hf : IsEmbedding f)
    {ι : Type} (U : ι → Set Y) (hc : (⋃ i, U i) = univ)
    (hz : ∀ i, ZeroDimensionalSpace (U i)) :
    ∃ A : Option ι → Set X, (⋃ i, A i) = univ ∧ ∀ i, ZeroDimensionalSpace (A i) := by
  let A : Option ι → Set X
    | none => {p}
    | some i => {x | ∃ h : x ≠ p, f ⟨x, h⟩ ∈ U i}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · by_cases hx : x = p
    · exact mem_iUnion.mpr ⟨none, hx⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show f ⟨x, hx⟩ ∈ ⋃ i, U i by rw [hc]; trivial)
    exact mem_iUnion.mpr ⟨some i, hx, hi⟩
  · rintro (_ | i)
    · change ZeroDimensionalSpace ({p} : Set X)
      infer_instance
    have _ := hz i
    let g : A (some i) → ({p}ᶜ : Set X) := fun x ↦ ⟨x.val, x.property.choose⟩
    let h : A (some i) → U i := fun x ↦ ⟨f (g x), x.property.choose_spec⟩
    have hg : IsInducing g := by
      exact (IsInducing.subtypeVal.of_comp_iff (f := g)).mp (show IsInducing (Subtype.val ∘ g) from
        IsInducing.subtypeVal)
    have hh : IsInducing h := by
      rw [← IsInducing.subtypeVal.of_comp_iff]
      exact hf.isInducing.comp hg
    exact zeroDimensionalSpace_of_isInducing hh

/-- Cross each zero-dimensional piece with the two branch pieces, then add the tip. -/
public theorem star_cover {ι : Type} (U : ι → Set X) (hc : (⋃ i, U i) = univ)
    (hz : ∀ i, ZeroDimensionalSpace (U i)) :
    ∃ A : Option (Bool × ι) → Set (Space X), (⋃ i, A i) = univ ∧
      ∀ i, ZeroDimensionalSpace (A i) := by
  obtain ⟨B, hb, hzb⟩ := branch_cover
  let e := punctureHomeomorph (locus X) (locus_closed X) (locus_nonempty X)
  let V : Bool × ι → Set (CompleteErdosInfinity × Z X) :=
    fun i ↦ B i.1 ×ˢ (U i.2 ×ˢ univ)
  have : Nonempty (Space X) := ⟨tip X⟩
  apply pull_cover (p := tip X) (IsEmbedding.subtypeVal.comp e.symm.isEmbedding) V
  · refine eq_univ_of_forall ?_
    rintro ⟨x, y, z⟩
    obtain ⟨b, hx⟩ := mem_iUnion.mp (show x ∈ ⋃ i, B i by rw [hb]; trivial)
    obtain ⟨i, hy⟩ := mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hc]; trivial)
    exact mem_iUnion.mpr ⟨(b, i), hx, hy, trivial⟩
  · rintro ⟨b, i⟩
    have _ := hz i
    have _ := hzb b
    have : ZeroDimensionalSpace (U i ×ˢ (univ : Set Bool)) :=
      (Homeomorph.zeroDimensionalSpace_iff (Homeomorph.Set.prod _ _)).2 inferInstance
    exact (Homeomorph.zeroDimensionalSpace_iff
      (Homeomorph.Set.prod (B b) (U i ×ˢ (univ : Set Bool)))).2 inferInstance

/-- A countable cover of the labels suffices for countable dimension of the star. -/
public theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (Space X) := by
  obtain ⟨U, hc, hz⟩ := CountableDimensionalSpace.out (X := X)
  obtain ⟨V, hv, h⟩ := star_cover U hc hz
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option (Bool × ℕ))
  exact ⟨V ∘ f, (hf.iUnion_comp V).trans hv, fun i ↦ h (f i)⟩

/-- A closed slice carries all lower bounds on covering dimension. -/
public theorem dimension_lower [CompleteSpace X] {n : ℕ} (h : CoveringDimLe (Space X) n) :
    CoveringDimLe X n :=
  coveringDimLe_of_isClosedEmbedding closed_label h

/-- A finite zero-dimensional cover of the labels yields a finite-dimensional star. -/
public theorem finiteDimensional [SecondCountableTopology X] [CompleteSpace X]
    {ι : Type} [Finite ι] (U : ι → Set X) (hc : (⋃ i, U i) = univ)
    (hz : ∀ i, ZeroDimensionalSpace (U i)) : FiniteDimensionalSpace (Space X) := by
  have := polishSpace_space (X := X)
  obtain ⟨A, h, ha⟩ := star_cover U hc hz
  exact finiteDimensional_of_finite_zero_cover A h ha

end TopologyByExample.ErdosFamily
