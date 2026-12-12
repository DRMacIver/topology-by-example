/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AdjoinIsolatedPoint
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import TopologyByExample.OpenProblems.Solutions.TbeOp5061

/-!
# Two compact nonmetrizable Cantor cubes with an isolated point

Adjoin a point to the cube indexed by a free ultrafilter and to the cube indexed by
the subsets of the real line. The former fails countable dense homogeneity, while
the latter has no countable dense set. Each new point is fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.CubeIsolatedPoint

variable {ι : Type} [Infinite ι]

/-- An infinite Boolean cube is homeomorphic to its countable power. -/
theorem power_equiv : Nonempty ((ι → Bool) ≃ₜ (ℕ → ι → Bool)) := by
  obtain ⟨e⟩ : Nonempty (ι ≃ ℕ × ι) := by
    rw [← Cardinal.eq, mk_prod, mk_nat, lift_id, lift_id, aleph0_mul_mk_eq]
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e).trans Homeomorph.piCurry⟩

/-- An infinite Boolean cube has no isolated points. -/
theorem crowded : ¬HasIsolatedPoint (ι → Bool) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact fun h ↦ PolishSpaces.piNat_not_hasIsolatedPoint
    ((Homeomorph.hasIsolatedPoint_iff e).mp h)

private theorem not_torsion : ¬TorsionHomeomorphismGroup ((ι → Bool) ⊕ Unit) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact sum_unit_not_torsion fun h ↦ countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff e).mp h)

omit [Infinite ι] in
private theorem slh : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ Unit) := by
  obtain ⟨g, hg⟩ := PolishSpaces.bool_admitsTopologicalGroupStructure.out
  have : AdmitsTopologicalGroupStructure (ι → Bool) := ⟨⟨inferInstance, inferInstance⟩⟩
  have : BihomogeneousSpace (ι → Bool) := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ι → Bool) := PolishSpaces.bihomogeneous_homogeneous
  exact sum_unit_slh_iff.mpr
    (ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional HomogeneousSpace.out)

open PolishSpaces TbeOp5061.UltrafilterCantorCube in
/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that fails countable dense homogeneity. -/
theorem exists_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have : Infinite Idx := Infinite.of_injective coordSeq (by
    intro m n h
    exact Set.singleton_injective (compl_injective (congrArg Subtype.val h)))
  have hno : ¬HasIsolatedPoint Cube := crowded
  refine ⟨Cube ⊕ Unit, inferInstance, inferInstance, not_torsion, sum_unit_not_homogeneous hno,
    sum_unit_hfpp hno, CubeIsolatedPoint.slh, fun h ↦ not_cdh ((sum_unit_cdh_iff hno).mp h),
    inferInstance, inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric Cube
  have : SecondCountableTopology Cube := EMetric.secondCountable_of_sigmaCompact Cube
  exact not_cdh
    (compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
      hno)

/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that is countable dense homogeneous. -/
theorem exists_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have hno : ¬HasIsolatedPoint CantorCubeTwoToC.Space := crowded
  have hns : ¬SeparableSpace CantorCubeTwoToC.Space :=
    fun _ ↦ CantorCubeTwoToC.not_weightAtMostContinuum
      CompactHausdorff.separable_regular_weightAtMostContinuum
  have : CountableDenseHomogeneousSpace CantorCubeTwoToC.Space :=
    not_separable_countableDenseHomogeneous hns
  refine ⟨CantorCubeTwoToC.Space ⊕ Unit, inferInstance, inferInstance, not_torsion,
    sum_unit_not_homogeneous hno, sum_unit_hfpp hno, slh, sum_unit_cdh, inferInstance,
    inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric CantorCubeTwoToC.Space
  have : SecondCountableTopology CantorCubeTwoToC.Space :=
    EMetric.secondCountable_of_sigmaCompact _
  exact hns inferInstance

end TopologyByExample.CubeIsolatedPoint
