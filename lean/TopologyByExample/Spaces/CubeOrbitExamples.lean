/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeIsolatedPoint
public import TopologyByExample.OpenProblems.Solutions.SolenoidProducts
public import TopologyByExample.OpenProblems.Solutions.TbeOp5105

/-!
# Isolated points, Cantor cubes and solenoids

Two isolated points can be exchanged, whereas one is fixed. Adding the dyadic
solenoid keeps the orbits open but destroys strong local homogeneity. The size of
the cube controls countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace
open TopologyByExample.HomeoGroups TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions
open TopologyByExample.OpenProblems.Solutions.TbeOp5061.UltrafilterCantorCube
open TopologyByExample.OpenProblems.Solutions.SolenoidProducts

namespace TopologyByExample.CubeOrbitExamples

private theorem no_hfpp {X : Type} [TopologicalSpace X] [Nontrivial X]
    (h : AdmitsTopologicalGroupStructure X) : ¬HomeomorphismFixedPointProperty X :=
  fun _ ↦ not_subsingleton X admitsGroup_hfpp_subsingleton

private theorem cube_group {ι : Type} : AdmitsTopologicalGroupStructure (ι → Bool) := by
  obtain ⟨g, hg⟩ := bool_admitsTopologicalGroupStructure.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

private theorem cube_slh {ι : Type} : StronglyLocallyHomogeneousSpace (ι → Bool) := by
  have : AdmitsTopologicalGroupStructure (ι → Bool) := cube_group
  have : BihomogeneousSpace (ι → Bool) := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ι → Bool) := bihomogeneous_homogeneous
  exact ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional
    HomogeneousSpace.out

private theorem pair_not_hfpp {ι : Type} [Infinite ι] :
    ¬HomeomorphismFixedPointProperty ((ι → Bool) ⊕ Bool) :=
  sum_not_hfpp_of_both (no_hfpp cube_group) (no_hfpp bool_admitsTopologicalGroupStructure)

private theorem pair_slh {ι : Type} : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ Bool) :=
  sum_slh_iff.mpr ⟨cube_slh, discrete_slh⟩

private theorem pair_not_torsion {ι : Type} [Infinite ι] :
    ¬TorsionHomeomorphismGroup ((ι → Bool) ⊕ Bool) := by
  obtain ⟨e⟩ := CubeIsolatedPoint.power_equiv (ι := ι)
  exact fun _ ↦ countablePower_not_torsion ((Homeomorph.torsionHomeomorphismGroup_iff e).mp
    (sum_torsion_reflects (Y := Bool)).1)

private theorem pair_not_homogeneous {ι : Type} [Infinite ι] :
    ¬HomogeneousSpace ((ι → Bool) ⊕ Bool) :=
  sum_not_homogeneous_of_inv (sum_preserves_inl_of_noIso_discrete CubeIsolatedPoint.crowded)

private theorem pair_not_metrizable {X : Type} [TopologicalSpace X] (h : ¬MetrizableSpace X) :
    ¬MetrizableSpace (X ⊕ Bool) := fun hm ↦ h (metrizableSpace_sum_iff.mp hm).1

private instance : Infinite Idx := Infinite.of_injective coordSeq (by
  intro m n h
  exact Set.singleton_injective (compl_injective (congrArg Subtype.val h)))

private theorem small_not_metrizable : ¬MetrizableSpace Cube := by
  intro hm
  let := metrizableSpaceMetric Cube
  have : SecondCountableTopology Cube := EMetric.secondCountable_of_sigmaCompact Cube
  exact not_cdh
    (compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
      CubeIsolatedPoint.crowded)

private theorem small_separable : SeparableSpace Cube :=
  by_contra fun h ↦ not_cdh (not_separable_countableDenseHomogeneous h)

private theorem large_not_separable : ¬SeparableSpace CantorCubeTwoToC.Space :=
  fun _ ↦ CantorCubeTwoToC.not_weightAtMostContinuum
    CompactHausdorff.separable_regular_weightAtMostContinuum

private theorem large_not_metrizable : ¬MetrizableSpace CantorCubeTwoToC.Space := by
  intro hm
  let := metrizableSpaceMetric CantorCubeTwoToC.Space
  have : SecondCountableTopology CantorCubeTwoToC.Space :=
    EMetric.secondCountable_of_sigmaCompact _
  exact large_not_separable inferInstance

/-- Two isolated points and a separable Cantor cube give strong local homogeneity
without countable dense homogeneity or the homeomorphism fixed-point property. -/
theorem pair_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      ¬HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have : SeparableSpace Cube := small_separable
  exact ⟨Cube ⊕ Bool, inferInstance, inferInstance, pair_not_torsion, pair_not_homogeneous,
    pair_not_hfpp, pair_slh, fun h ↦ not_cdh
      ((sum_cdh_iff_of_noIsolatedPoint_discrete CubeIsolatedPoint.crowded).mp h).1,
    inferInstance, inferInstance, pair_not_metrizable small_not_metrizable⟩

/-- Two isolated points and a nonseparable Cantor cube give strong local homogeneity
and countable dense homogeneity without the homeomorphism fixed-point property. -/
theorem pair_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      ¬HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨CantorCubeTwoToC.Space ⊕ Bool, inferInstance, inferInstance, pair_not_torsion,
    pair_not_homogeneous, pair_not_hfpp, pair_slh, not_separable_countableDenseHomogeneous
      (fun h ↦ large_not_separable (separableSpace_sum_iff.mp h).1),
    inferInstance, inferInstance, pair_not_metrizable large_not_metrizable⟩


section Solenoid

variable {ι A : Type} [TopologicalSpace A]

private abbrev WithSolenoid (ι A : Type) := S ⊕ ((ι → Bool) ⊕ A)

private theorem withSolenoid_not_abelian [Infinite ι] :
    ¬AbelianHomeomorphismGroup (WithSolenoid ι A) := by
  intro _
  have : AbelianHomeomorphismGroup ((ι → Bool) ⊕ A) := (sum_abelian_reflects (X := S)).2
  obtain ⟨e⟩ := CubeIsolatedPoint.power_equiv (ι := ι)
  exact countablePower_not_abelian
    ((Homeomorph.abelianHomeomorphismGroup_iff e).mp (sum_abelian_reflects (Y := A)).1)

private theorem withSolenoid_not_torsion :
    ¬TorsionHomeomorphismGroup (WithSolenoid ι A) :=
  fun _ ↦ dyadicSolenoid_not_torsion (sum_torsion_reflects (Y := (ι → Bool) ⊕ A)).1

private theorem withSolenoid_not_slh : ¬StronglyLocallyHomogeneousSpace (WithSolenoid ι A) :=
  fun h ↦ TbeOp5105.not_slh_of_indecomposable DyadicSolenoid.indecomposable (sum_slh_iff.mp h).1

private theorem withSolenoid_not_metrizable (h : ¬MetrizableSpace (ι → Bool)) :
    ¬MetrizableSpace (WithSolenoid ι A) :=
  fun hm ↦ h (metrizableSpace_sum_iff.mp (metrizableSpace_sum_iff.mp hm).2).1

private theorem withSolenoid_cdh :
    CountableDenseHomogeneousSpace (WithSolenoid (Set ℝ) A) :=
  not_separable_countableDenseHomogeneous fun h ↦
    large_not_separable (separableSpace_sum_iff.mp (separableSpace_sum_iff.mp h).2).1

private theorem withSolenoid_not_hfpp [Infinite ι] :
    ¬HomeomorphismFixedPointProperty (WithSolenoid ι Bool) :=
  sum_not_hfpp_of_both (no_hfpp dyadicSolenoid_admitsTopologicalGroupStructure) pair_not_hfpp

private theorem withSolenoid_hfpp [Infinite ι] :
    HomeomorphismFixedPointProperty (WithSolenoid ι Unit) := by
  have : HomeomorphismFixedPointProperty ((ι → Bool) ⊕ Unit) :=
    sum_unit_hfpp CubeIsolatedPoint.crowded
  exact sum_hfpp_of_right_of_inv sum_preserves_inl_of_connected_nontrivial_totallyDisconnected

variable [DiscreteTopology A]

private theorem withSolenoid_openOrbits : OpenOrbitsSpace (WithSolenoid ι A) := by
  have : BihomogeneousSpace S := solenoid_bihomogeneous
  have : HomogeneousSpace S := bihomogeneous_homogeneous
  have : OpenOrbitsSpace S := homogeneous_openOrbits
  have : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ A) :=
    sum_slh_iff.mpr ⟨cube_slh, discrete_slh⟩
  have : OpenOrbitsSpace ((ι → Bool) ⊕ A) := slh_openOrbits
  exact sum_openOrbits

private theorem withSolenoid_not_homogeneous : ¬HomogeneousSpace (WithSolenoid ι A) :=
  sum_not_homogeneous_of_connected_nontrivial_totallyDisconnected

private theorem withSolenoid_not_cdh [Finite A] :
    ¬CountableDenseHomogeneousSpace (WithSolenoid Idx A) := by
  have : SeparableSpace Cube := small_separable
  exact fun h ↦ solenoid_not_cdh
    (sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.mp h).1

end Solenoid

/-- The solenoid, a separable Cantor cube and two isolated points give open
orbits without the homeomorphism fixed-point property. -/
theorem solenoid_not_hfpp_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ ¬HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid Idx Bool, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_not_hfpp, withSolenoid_not_slh, withSolenoid_not_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable small_not_metrizable⟩

/-- The solenoid, a nonseparable Cantor cube and two isolated points give open
orbits without the homeomorphism fixed-point property. -/
theorem solenoid_not_hfpp_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ ¬HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid (Set ℝ) Bool, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_not_hfpp, withSolenoid_not_slh, withSolenoid_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable large_not_metrizable⟩

/-- The solenoid, a separable Cantor cube and one isolated point give open
orbits with the homeomorphism fixed-point property. -/
theorem solenoid_hfpp_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ ¬CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid Idx Unit, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_hfpp, withSolenoid_not_slh, withSolenoid_not_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable small_not_metrizable⟩

/-- The solenoid, a nonseparable Cantor cube and one isolated point give open
orbits with the homeomorphism fixed-point property. -/
theorem solenoid_hfpp_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬AbelianHomeomorphismGroup X ∧ ¬TorsionHomeomorphismGroup X ∧
      ¬HomogeneousSpace X ∧ OpenOrbitsSpace X ∧ HomeomorphismFixedPointProperty X ∧
      ¬StronglyLocallyHomogeneousSpace X ∧ CountableDenseHomogeneousSpace X ∧
      T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X :=
  ⟨WithSolenoid (Set ℝ) Unit, inferInstance, inferInstance, withSolenoid_not_abelian,
    withSolenoid_not_torsion, withSolenoid_not_homogeneous, withSolenoid_openOrbits,
    withSolenoid_hfpp, withSolenoid_not_slh, withSolenoid_cdh,
    inferInstance, inferInstance, withSolenoid_not_metrizable large_not_metrizable⟩

end TopologyByExample.CubeOrbitExamples
