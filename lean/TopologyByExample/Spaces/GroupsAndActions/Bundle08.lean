/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Spaces.General.Bundle26
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.GroupsAndActions.Bundle05
public import TopologyByExample.Spaces.GroupsAndActions.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle02
import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.General.Bundle25
public import TopologyByExample.Theorems.General.Bundle26
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle07
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle08`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CubeOrbitExamples
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PuncturedRigidSquareSum
section _Consolidated_002

/-!
# A nonseparable completely metrizable rigid space

Remove a single point on the left edge of the rigid square, and take the topological
sum of the resulting spaces as the point ranges over that edge. Every summand is
connected. Any homeomorphism between two summands extends across the missing points
by one-point compactification. Rigidity of the square now fixes both the index and
every point of each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Function Set Topology TopologicalSpace unitInterval
open scoped OnePoint

namespace TopologyByExample

/-- In a compact Hausdorff rigid space, a homeomorphism between two point complements
fixes both the deleted point and all remaining points. -/
theorem RigidSpace.puncture_homeomorph {K : Type*} [TopologicalSpace K] [T2Space K]
    [CompactSpace K] [RigidSpace K] {p q : K}
    (f : ({p}ᶜ : Set K) ≃ₜ ({q}ᶜ : Set K)) :
    p = q ∧ ∀ x, (f x).val = x.val := by
  let c (r : K) : OnePoint (↥({r}ᶜ : Set K)) ≃ₜ K :=
    OnePoint.equivOfIsEmbeddingOfRangeEq r Subtype.val IsEmbedding.subtypeVal
      Subtype.range_val
  let e := (c p).symm.trans (f.onePointCongr.trans (c q))
  have fixed (x : OnePoint (↥({p}ᶜ : Set K))) :
      c q (f.onePointCongr x) = c p x := by
    calc
      _ = e (c p x) := by simp only [e, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
      _ = _ := by rw [RigidSpace.out e]; rfl
  exact ⟨(fixed ∞).symm, fun x ↦ fixed x⟩

/-- A sum of connected punctures at distinct points of a rigid compact Hausdorff
space is rigid. -/
theorem RigidSpace.sigma_punctures {K ι : Type*} [TopologicalSpace K] [T2Space K]
    [CompactSpace K] [RigidSpace K] {p : ι → K} (hp : Injective p)
    [∀ i, ConnectedSpace (↥({p i}ᶜ : Set K))] :
    RigidSpace (Σ i, ↥({p i}ᶜ : Set K)) := by
  constructor
  intro h
  apply Homeomorph.ext
  rintro ⟨i, x⟩
  obtain ⟨j, f, hf, ef⟩ := (h.continuous.comp (continuous_sigmaMk (i := i))).exists_lift_sigma
  obtain ⟨k, g, hg, eg⟩ :=
    (h.symm.continuous.comp (continuous_sigmaMk (i := j))).exists_lift_sigma
  have ef' (a) : h ⟨i, a⟩ = ⟨j, f a⟩ := congrFun ef a
  have eg' (b) : h.symm ⟨j, b⟩ = ⟨k, g b⟩ := congrFun eg b
  have ret (a) : (⟨k, g (f a)⟩ : Σ i, ↥({p i}ᶜ : Set K)) = ⟨i, a⟩ := by
    rw [← eg', ← ef', h.symm_apply_apply]
  have : k = i := congrArg Sigma.fst (ret x)
  subst k
  have inj (t : ι) : Injective (Sigma.mk (β := fun s ↦ ↥({p s}ᶜ : Set K)) t) :=
    sigma_mk_injective
  let e : (↥({p i}ᶜ : Set K)) ≃ₜ (↥({p j}ᶜ : Set K)) :=
    { toFun := f
      invFun := g
      left_inv := fun a ↦ inj i (ret a)
      right_inv := fun b ↦ inj j (by rw [← ef', ← eg', h.apply_symm_apply])
      continuous_toFun := hf
      continuous_invFun := hg }
  obtain ⟨he, hfix⟩ := RigidSpace.puncture_homeomorph e
  have : i = j := hp he
  subst j
  exact (ef' x).trans (congrArg (Sigma.mk i) (Subtype.ext (hfix x)))

namespace PuncturedRigidSquareSum

open RigidAttachmentsConstruction

/-- The point at height `t` on the left edge of the base square. -/
def puncture (t : I) : RigidSquare := RigidAttachment.baseIncl (0, t)

/-- The rigid square with one point removed. -/
abbrev Fiber (t : I) := ↥({puncture t}ᶜ : Set RigidSquare)

/-- The disjoint sum of all punctures along the left edge. -/
abbrev Space := Σ t, Fiber t

private theorem puncture_injective : Injective puncture :=
  fun _ _ he ↦ congrArg (fun x : RigidSquare ↦ x.val.1.2) he

private theorem connected_fiber (t : I) : ConnectedSpace (Fiber t) := by
  let b : I × I → RigidSquare := RigidAttachment.baseIncl
  let B := b '' ({((0 : I), t)}ᶜ : Set (I × I))
  have hB : IsPreconnected B :=
    (Spaces.RigidCompactCombAttachment.preconnected_punctured_product (0, t)).image b
      RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn
  have hsub : B ⊆ {puncture t}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ he
    exact hz (congrArg RigidAttachment.baseRetract he)
  have ha : b (1, 0) ∈ B :=
    ⟨_, fun he ↦ one_ne_zero (congrArg Prod.fst he), rfl⟩
  apply isConnected_iff_connectedSpace.mp
  refine ⟨⟨_, hsub ha⟩, isPreconnected_of_forall (b (1, 0)) ?_⟩
  intro x hx
  rcases x.property with h | ⟨n, he, hz⟩
  · refine ⟨B, hsub, ha, ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h.symm)⟩, hB⟩
    exact fun he ↦ hx (Subtype.ext (Prod.ext he h))
  · let a (z : RigidSubtree n) : RigidSquare :=
      ⟨(squareDenseSeq n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩
    have hne : squareDenseSeq n ≠ (0, t) := fun h ↦
      (dyadic_pos (Nat.unpair n).1).ne' (congrArg (fun u : I × I ↦ (u.1 : ℝ)) h)
    have htree : range a ⊆ {puncture t}ᶜ := by
      rintro _ ⟨z, rfl⟩ h
      exact hne (congrArg RigidAttachment.baseRetract h)
    have hc : Continuous a := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    exact ⟨B ∪ range a, union_subset hsub htree, Or.inl ha,
      Or.inr ⟨⟨x.val.2, hz⟩, Subtype.ext (Prod.ext he.symm rfl)⟩,
      hB.union (b (squareDenseSeq n)) ⟨_, hne, rfl⟩ ⟨RigidSubtree.root n, rfl⟩
        (isPreconnected_range hc)⟩

/-- The connected components are rigid and pairwise nonhomeomorphic. -/
theorem rigidSpace : RigidSpace Space := by
  let := RigidSquare.t2Space
  let := RigidSquare.compactSpace
  let := RigidSquare.rigidSpace
  let := connected_fiber
  exact RigidSpace.sigma_punctures puncture_injective

/-- An arbitrary sum of open subspaces of a completely metrizable space
is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space := by
  let := RigidSquare.isCompletelyMetrizableSpace
  let : ∀ t, IsCompletelyMetrizableSpace (Fiber t) :=
    fun _ ↦ isOpen_compl_singleton.isCompletelyMetrizableSpace
  infer_instance

/-- The disjoint sum carries a compatible metric. -/
theorem metrizableSpace : MetrizableSpace Space := by
  let := isCompletelyMetrizableSpace
  infer_instance

/-- Metrizability gives a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase Space :=
  let := metrizableSpace
  sigmaLocallyFiniteBase_of_metrizableSpace

/-- Complete metrizability implies the Baire property. -/
theorem baireSpace : BaireSpace Space :=
  let := isCompletelyMetrizableSpace
  inferInstance

/-- Each compact neighbourhood in a summand remains a compact neighbourhood in the sum. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := by
  let := metrizableSpace
  have : WeaklyLocallyCompactSpace Space := by
    constructor
    rintro ⟨t, x⟩
    let := RigidSquare.locallyCompactSpace
    let : LocallyCompactSpace (Fiber t) := isOpen_compl_singleton.locallyCompactSpace
    obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
    exact ⟨Sigma.mk t '' K, hK.image continuous_sigmaMk, isOpenMap_sigmaMk.image_mem_nhds hx⟩
  infer_instance

/-- Every point has an open neighbourhood with compact closure. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace Space :=
  let := metrizableSpace
  let := locallyCompactSpace
  inferInstance

/-- The summands are open in a locally connected compact metric space. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  let := RigidSquare.compactSpace
  let := RigidSquare.metrizableSpace
  let := RigidSquare.locallyConnectedSpace
  let : ∀ t, LocallyInjectivelyPathConnectedSpace (Fiber t) :=
    fun _ ↦ Peano.locallyInjectivelyPathConnectedSpace_open isOpen_compl_singleton
  let := metrizableSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The sum is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space :=
  let := locallyInjectivelyPathConnectedSpace
  inferInstance

private theorem uncountable_interval : Uncountable I := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

/-- The summands form an uncountable, pairwise disjoint family of nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let U (t : I) : Set Space := range (Sigma.mk t)
  have hne (t : I) : (U t).Nonempty :=
    ⟨_, (connected_fiber t).toNonempty.some, rfl⟩
  have heq {s t : I} {x : Space} (hs : x ∈ U s) (ht : x ∈ U t) : s = t := by
    obtain ⟨a, rfl⟩ := hs
    obtain ⟨b, he⟩ := ht
    exact (congrArg Sigma.fst he).symm
  have hinj : Injective U := by
    intro s t h
    obtain ⟨x, hx⟩ := hne s
    exact heq hx (h ▸ hx)
  intro h
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨t, rfl⟩
      exact ⟨isOpen_range_sigmaMk, hne t⟩
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne'
      exact disjoint_left.mpr fun _ hs ht ↦ hne' (congrArg U (heq hs ht))
  let := uncountable_interval
  let := hc.to_subtype
  exact not_countable (α := I) (hinj.codRestrict (mem_range_self (f := U))).countable

/-- Every dense subset must meet uncountably many open summands. -/
theorem not_separableSpace : ¬SeparableSpace Space :=
  fun _ ↦ not_countableChainCondition countableChainCondition_of_separableSpace

/-- There is no countable base for the sum. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Space :=
  fun _ ↦ not_separableSpace inferInstance

/-- The cover by summands has no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let U (t : I) : Set Space := Sigma.fst ⁻¹' {t}
  have hc : (univ : Set Space) ⊆ ⋃ t, U t :=
    fun x _ ↦ mem_iUnion.mpr ⟨x.1, rfl⟩
  obtain ⟨T, hT, hcover⟩ :=
    isLindelof_univ.elim_countable_subcover U (fun _ ↦ isOpen_sigma_fst_preimage _) hc
  let := uncountable_interval
  apply not_countable (α := I)
  apply countable_univ_iff.mp
  apply hT.mono
  intro t _
  obtain ⟨x⟩ := (connected_fiber t).toNonempty
  obtain ⟨u, hu⟩ := mem_iUnion.mp (hcover (mem_univ ⟨t, x⟩))
  obtain ⟨hut, he⟩ := mem_iUnion.mp hu
  exact (show t = u from he) ▸ hut

/-- A σ-compact space would be Lindelöf. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- There are continuum many nonempty summands, each of cardinality at most continuum. -/
theorem mk_space : #Space = 𝔠 := by
  have hI : #(↥I) = 𝔠 := mk_Icc_real zero_lt_one
  apply le_antisymm
  · let := RigidSquare.t2Space
    let := RigidSquare.secondCountableTopology
    let f (x : Space) : I × RigidSquare := (x.1, x.2.val)
    have hf : Injective f := by
      rintro ⟨s, a⟩ ⟨t, b⟩ he
      obtain rfl : s = t := congrArg Prod.fst he
      exact congrArg (Sigma.mk s) (Subtype.ext (congrArg Prod.snd he))
    calc
      #Space ≤ #(I × RigidSquare) := mk_le_of_injective hf
      _ = #(↥I) * #RigidSquare := by simp [mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hI.le cardinal_mk_le_continuum_of_secondCountable_t0
      _ = 𝔠 := mul_eq_self aleph0_lt_continuum.le
  · refine hI.ge.trans (mk_le_of_surjective (f := Sigma.fst) ?_)
    intro t
    exact ⟨⟨t, (connected_fiber t).toNonempty.some⟩, rfl⟩

/-- Countable local bases and the cardinality bound give weight at most continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  let := metrizableSpace
  firstCountable_cardAtMostContinuum_weightAtMostContinuum mk_space.le

end PuncturedRigidSquareSum

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RigidBouquetPlane
section _Consolidated_003

/-!
# Fundamental groups of retracts and a rigid example

A rigid extension of the sum of a figure-eight and a real projective plane
retains the homotopy obstructions of both summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace Function

namespace TopologyByExample

/-- A left inverse on spaces induces one on fundamental groups. -/
private theorem fundamental_leftInverse {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : LeftInverse r i) (x : X) :
    LeftInverse (FundamentalGroup.mapOfEq r (hri x))
      (FundamentalGroup.mapOfEq i (rfl : i x = i x)) := by
  intro a
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases a with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hri (γ t)).symm) rfl⟩

/-- A retract of a space with abelian fundamental groups has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace_of_retract {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (i : C(X, Y)) (r : C(Y, X))
    (hri : LeftInverse r i) [h : AbelianFundamentalGroupSpace Y] :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ (fundamental_leftInverse i r hri x).injective ?_⟩
  rw [map_mul, map_mul, h.out]

namespace RigidBouquetPlane

/-- Start with two components with different homotopy obstructions. -/
abbrev Base := FigureEight ⊕ RealProjectivePlane

private theorem separable : SeparableSpace Base := by
  have : SeparableSpace FigureEight := FigureEight.separableSpace
  have : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  infer_instance

private theorem hausdorff : T2Space Base := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  infer_instance

private theorem nonabelian : ¬AbelianFundamentalGroupSpace Base :=
  fun h ↦ FigureEight.not_abelianFundamentalGroupSpace
    (CWComplexes.sum_abelianFundamentalGroup_iff.mp h).1

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace Base :=
  fun h ↦ CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup
    (CWComplexes.sum_torsionFreeFundamentalGroup_iff.mp h).2

private theorem higher : ¬AsphericalSpace Base :=
  fun h ↦ CWManifolds.realProjectivePlane_not_aspherical
    (CWComplexes.sum_aspherical_iff.mp h).2

attribute [local instance] separable hausdorff

/-- Attach a chain of each positive finite length along a dense sequence in the sum. -/
def Space := RigidRetraction.Space Base

instance : TopologicalSpace Space := by
  letI : SeparableSpace FigureEight := FigureEight.separableSpace
  letI : SecondCountableTopology RealProjectivePlane :=
    RealProjectivePlane.isClosedEmbedding_proj.isEmbedding.secondCountableTopology
  exact RigidRetraction.instTopologicalSpaceSpace (X := Base)

instance : Nonempty Space := inferInstanceAs (Nonempty (RigidRetraction.Space Base))

private def sectionMap : C(Base, Space) :=
  ⟨RigidRetraction.includeBase, RigidRetraction.continuous_includeBase⟩

private def collapse : C(Space, Base) :=
  ⟨RigidRetraction.retract, RigidRetraction.continuous_retract⟩

private theorem left_inverse : LeftInverse collapse sectionMap := RigidRetraction.leftInverse

/-- The distinct chains determine the original points by density. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid (X := Base)

/-- The maxima of the chains form a countable dense set of isolated points. -/
theorem countablePiWeight : CountablePiWeight Space :=
  RigidRetraction.countablePiWeight (X := Base)

/-- Each chain point specializes to its attachment point. -/
theorem not_t1Space : ¬T1Space Space := RigidRetraction.not_t1Space (X := Base)

/-- Retraction to the sum preserves the obstruction from the bouquet. -/
theorem not_abelian : ¬AbelianFundamentalGroupSpace Space :=
  fun _ ↦ nonabelian (abelianFundamentalGroupSpace_of_retract sectionMap collapse left_inverse)

/-- The projective plane supplies torsion. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ torsion (torsionFreeFundamentalGroupSpace_of_retract sectionMap collapse left_inverse)

/-- The second summand also obstructs asphericity. -/
theorem not_aspherical : ¬AsphericalSpace Space :=
  fun _ ↦ higher (asphericalSpace_of_retract sectionMap collapse left_inverse)

end RigidBouquetPlane

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.RigidCozero
section _Consolidated_004

/-!
# A rigid space without cozero complements

In the rigid extension each isolated chain top agrees with its attachment
point under continuous real maps. This obstructs cozero complementation
when the attachment point is a non-isolated zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

/-- Any cozero complement over a single attachment point must contain that point. -/
theorem isolated_of_cozero {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]
    [PerfectlyNormalSpace X] [T1Space X] (h : CozeroComplementedSpace (Space X)) :
    HasIsolatedPoint X := by
  let p := denseSeq X 0
  have hu : IsCozero ({p}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_singleton
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retract)
  have ho : IsOpen ({node 0 0} : Set (Space X)) := by
    convert open_tail (X := X) 0 0 using 1
    ext z
    simp [Fin.eq_zero]
  obtain ⟨_, rfl, hmem⟩ := hc.inter_open_nonempty _ ho (singleton_nonempty _)
  have hn : node 0 0 ∈ V := hmem.resolve_left fun hn ↦ hn (show retract (node 0 0) = p from rfl)
  have hp : includeBase p ∈ V := by
    obtain ⟨f, hf, he⟩ := hv
    have eq : f (node 0 0) = f (includeBase p) :=
      ((node_specializes_base _ _).map hf).eq
    by_contra h
    apply (Set.ext_iff.mp he _).mp _ hn
    exact eq.trans ((Set.ext_iff.mp he _).mpr h)
  refine ⟨p, ?_⟩
  have he : includeBase ⁻¹' V = {p} := by
    ext x
    exact ⟨fun hx ↦ Classical.byContradiction fun hn ↦ disjoint_left.mp hd
      (show retract (includeBase x) ∈ ({p}ᶜ : Set X) from hn) hx, fun h ↦
        (show x = p from h).symm ▸ hp⟩
  rw [← he]
  exact hv.isOpen.preimage continuous_includeBase

end RigidRetraction

namespace RigidRationals

/-- The rational line with a finite chain at each term of a dense sequence. -/
abbrev Space := RigidRetraction.Space ℚ

/-- Attaching distinct finite chains forces rigidity. -/
theorem rigid : RigidSpace Space := RigidRetraction.rigid

/-- No point of the rational line is isolated. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space :=
  fun h ↦ Rationals.not_hasIsolatedPoint (RigidRetraction.isolated_of_cozero h)

end RigidRationals

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.RigidTreeExtensions
section _Consolidated_005

/-!
# Two rigid spaces with a dispersion point

Adjoining a point to the rigid tree layer preserves rigidity in both the open and
closed extensions. In the former, every sequence converges to the new point.
In the latter, every nonempty open set contains the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RigidTreeExtensions

open RigidTreeLayer

/-- The rigid tree layer with a point whose sole neighborhood is the whole space. -/
abbrev OpenTree := OpenExtension X

/-- The rigid tree layer with a point in every nonempty open set. -/
abbrev ClosedTree := ClosedExtension X

private theorem layer_not_baire : ¬BaireSpace X :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre

private theorem layer_not_countablyCompact : ¬CountablyCompactSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_countablyCompactSpace_of_regularSpace

private theorem layer_not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

private theorem layer_not_hyperconnected : ¬PreirreducibleSpace X :=
  fun _ ↦ not_subsingleton X subsingleton_of_preirreducibleSpace_of_t2Space

private theorem layer_not_sequential : ¬SequentialSpace X :=
  fun _ ↦ not_discrete discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

private theorem layer_not_scattered : ¬ScatteredSpace X :=
  fun _ ↦ layer_not_baire baireSpace_of_scatteredSpace

private theorem layer_not_pSpace : ¬PSpace X :=
  fun _ ↦ not_discrete PSpace.discreteTopology_of_countable

namespace OpenTree

/-- The open extension contains an infinite copy of the layer. -/
theorem infinite : Infinite OpenTree :=
  Infinite.of_injective OpenExtension.some OpenExtension.some_injective

attribute [local instance] infinite

/-- Deleting the new point leaves the totally separated layer. -/
theorem dispersion : HasDispersionPoint OpenTree :=
  OpenExtension.hasDispersionPoint_iff.mpr inferInstance

/-- Every homeomorphism fixes the new point and restricts to the rigid layer. -/
theorem rigid : RigidSpace OpenTree := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

/-- Every injective sequence converges to the new point. -/
theorem convergentSequence : HasNontrivialConvergentSequence OpenTree :=
  ⟨Infinite.natEmbedding OpenTree, OpenExtension.point, (Infinite.natEmbedding OpenTree).injective,
    OpenExtension.tendsto_nhds_point atTop _⟩

/-- The whole extension is an infinite compact subset. -/
theorem not_anticompact : ¬AnticompactSpace OpenTree :=
  fun h ↦ infinite_univ (h.finite_of_isCompact _ isCompact_univ)

/-- The new point belongs to the closure of each ordinary singleton. -/
theorem not_t1 : ¬T1Space OpenTree := OpenExtension.not_t1Space

/-- Disjoint nonempty open subsets of the layer remain open in the extension. -/
theorem not_hyperconnected : ¬PreirreducibleSpace OpenTree :=
  fun h ↦ layer_not_hyperconnected (OpenExtension.preirreducibleSpace_iff.mp h)

/-- The new point belongs to the closures of disjoint nonempty open sets. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected OpenTree :=
  fun h ↦ layer_not_hyperconnected (OpenExtension.extremallyDisconnected_iff.mp h)

/-- Local connectedness would make the open totally disconnected layer discrete. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace OpenTree :=
  fun h ↦ not_locallyConnectedSpace_of_not_discreteTopology not_discrete
    (OpenExtension.locallyConnectedSpace_iff.mp h)

/-- The open extension fails local path connectedness. -/
theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace OpenTree :=
  fun _ ↦ not_locallyConnected inferInstance

/-- The open layer has no isolated point. -/
theorem not_scattered : ¬ScatteredSpace OpenTree :=
  fun h ↦ layer_not_scattered (OpenExtension.scatteredSpace_iff.mp h)

/-- The layer and its one-point remainder are both meagre. -/
theorem meagre_univ : IsMeagre (univ : Set OpenTree) :=
  not_not.mp fun h ↦ OpenExtension.not_isMeagre_univ_iff.mp h meagre

/-- The nonempty open extension is meagre in itself. -/
theorem not_baire : ¬BaireSpace OpenTree :=
  fun _ ↦ not_isMeagre_univ_of_baireSpace meagre_univ

/-- The ordinary layer is a noncompact open subspace. -/
theorem not_noetherian : ¬NoetherianSpace OpenTree := by
  intro h
  have := OpenExtension.noetherianSpace_iff.mp h
  exact layer_not_countablyCompact inferInstance

/-- Sequentiality would make the sequentially discrete open layer discrete. -/
theorem not_sequential : ¬SequentialSpace OpenTree :=
  fun h ↦ layer_not_sequential (OpenExtension.sequential_iff.mp h)

/-- A Fréchet–Urysohn space would be sequential. -/
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace OpenTree :=
  fun _ ↦ not_sequential inferInstance

/-- Radiality and countable tightness would imply the Fréchet–Urysohn property. -/
theorem not_radial : ¬RadialSpace OpenTree := by
  intro h
  have : CountablyTightSpace OpenTree :=
    ⟨fun s _ hx ↦ ⟨s, Subset.rfl, Set.to_countable s, hx⟩⟩
  exact not_frechetUrysohn CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- First countability would imply sequentiality. -/
theorem not_firstCountable : ¬FirstCountableTopology OpenTree :=
  fun _ ↦ not_sequential inferInstance

/-- The extension admits no countable base. -/
theorem not_secondCountable : ¬SecondCountableTopology OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- A σ-locally finite base would imply first countability. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- An Alexandrov space is first countable. -/
theorem not_alexandrov : ¬AlexandrovDiscrete OpenTree :=
  fun _ ↦ not_firstCountable inferInstance

/-- The ordinary layer is a nondiscrete countable T₁ space. -/
theorem not_pSpace : ¬PSpace OpenTree :=
  fun h ↦ layer_not_pSpace (OpenExtension.pSpace_iff.mp h)

/-- The layer has no compact neighborhood at any node. -/
theorem not_locallyCompact : ¬LocallyCompactSpace OpenTree := by
  intro h
  have := OpenExtension.locallyCompactSpace_iff.mp h
  exact layer_not_weaklyLocallyCompact inferInstance

/-- Core compactness would imply local compactness on the Hausdorff layer. -/
theorem not_coreCompact : ¬CoreCompactSpace OpenTree := by
  intro h
  have := OpenExtension.coreCompactSpace_iff.mp h
  have : SoberSpace X := soberSpace_of_t2Space
  have : LocallyCompactSpace X := locallyCompactSpace_of_sober_of_coreCompact
  exact layer_not_weaklyLocallyCompact inferInstance

end OpenTree

namespace ClosedTree

/-- Deleting the new point leaves the totally separated layer. -/
theorem dispersion : HasDispersionPoint ClosedTree :=
  ClosedExtension.hasDispersionPoint_iff.mpr inferInstance

/-- Homeomorphisms of the closed extension also fix every point. -/
theorem rigid : RigidSpace ClosedTree := HomeoGroups.closedExtension_rigid_iff.mpr inferInstance

/-- Two distinct ordinary singletons are closed and have no disjoint neighborhoods. -/
theorem not_normal : ¬NormalSpace ClosedTree := ClosedExtension.not_normalSpace

/-- The new point is dense, so its singleton cannot be closed. -/
theorem not_t1 : ¬T1Space ClosedTree := ClosedExtension.not_t1Space

/-- Point-star refinements would imply normality. -/
theorem not_fullyT4 : ¬FullyT4Space ClosedTree := fun _ ↦ not_normal inferInstance

/-- Complete normality would imply normality. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace ClosedTree :=
  fun _ ↦ not_normal inferInstance

/-- Disjoint closed singletons prevent ultraconnectedness. -/
theorem not_ultraconnected : ¬UltraconnectedSpace ClosedTree :=
  fun _ ↦ not_normal inferInstance

/-- The closed subspace of ordinary points has no isolated point. -/
theorem not_scattered : ¬ScatteredSpace ClosedTree :=
  fun h ↦ layer_not_scattered (ClosedExtension.scatteredSpace_iff.mp h)

/-- Sequentiality passes to the closed ordinary layer. -/
theorem not_sequential : ¬SequentialSpace ClosedTree :=
  fun _ ↦ layer_not_sequential ClosedExtension.sequential_reflect

/-- The closed ordinary layer is a nondiscrete countable T₁ space. -/
theorem not_pSpace : ¬PSpace ClosedTree :=
  fun h ↦ layer_not_pSpace (ClosedExtension.pSpace_iff.mp h)

/-- A compact subset intersects the closed layer in a finite set. -/
theorem anticompact : AnticompactSpace ClosedTree :=
  ClosedExtension.anticompact_iff.mpr inferInstance

/-- Countable compactness fails on the closed layer. -/
theorem not_countablyCompact : ¬CountablyCompactSpace ClosedTree :=
  fun h ↦ layer_not_countablyCompact (ClosedExtension.countablyCompactSpace_iff.mp h)

/-- The closed extension is noncompact. -/
theorem not_compact : ¬CompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact inferInstance

/-- Sequential compactness would imply countable compactness. -/
theorem not_seqCompact : ¬SeqCompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact inferInstance

/-- The T₁ layer fails limit point compactness. -/
theorem not_limitPointCompact :
    ¬(∀ s : Set ClosedTree, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  fun h ↦ layer_not_countablyCompact
    (countablyCompactSpace_of_limitPointCompact (ClosedExtension.limitPoint_reflect h))

/-- All nonempty opens contain the new point, so a point-finite open refinement
would reduce any countable open cover to a finite subcover. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace ClosedTree :=
  fun _ ↦ not_countablyCompact
    (countablyCompactSpace_of_countablyMetacompact_of_dense_point ClosedExtension.point
      fun _ ho hn ↦ ClosedExtension.point_mem_of_isOpen ho hn)

/-- The closed extension fails metacompactness. -/
theorem not_metacompact : ¬MetacompactSpace ClosedTree :=
  fun _ ↦ not_countablyMetacompact inferInstance

/-- The closed extension fails countable paracompactness. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace ClosedTree :=
  fun _ ↦ not_countablyMetacompact inferInstance

/-- The closed extension fails paracompactness. -/
theorem not_paracompact : ¬ParacompactSpace ClosedTree :=
  fun _ ↦ not_metacompact inferInstance

/-- The closed extension fails hereditary paracompactness. -/
theorem not_hereditarilyParacompact : ¬HereditarilyParacompactSpace ClosedTree :=
  fun _ ↦ not_paracompact CompactHausdorff.hereditarilyParacompact_paracompact

/-- Compact neighborhoods would restrict to compact neighborhoods on the layer. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace ClosedTree :=
  fun h ↦ layer_not_weaklyLocallyCompact (ClosedExtension.weaklyLocallyCompactSpace_iff.mp h)

/-- Local relative compactness would imply weak local compactness. -/
theorem not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace ClosedTree :=
  fun _ ↦ not_weaklyLocallyCompact inferInstance

end ClosedTree

end TopologyByExample.RigidTreeExtensions

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RigidTreeProperties
section _Consolidated_006

/-!
# The rigid labelled tree and its variants

The labelled tree `RigidTree.Tree` is the tree of finite words over a large
alphabet, with the vertices labelled by distinct uncountable cardinals. It is
rigid, every countable set in it is closed, and it has no isolated points.

Adjoining one point whose neighbourhoods are the sets with nowhere dense
complement gives `RigidTree.DenseExtension`; adjoining one point whose
neighbourhoods are the cofinite sets gives `RigidTree.CofiniteExtension`. In
both the new point is a dispersion point and every homeomorphism is the
identity.

This file records the properties of these spaces, of the tree with only its
dense open sets (`DenseTree.Y`), and of the tree with two or three roots
(`SecondRoot.X`, `ThirdRoot.X`), and of the rigid ordered tree `OrderedTree.X`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
Claude (Anthropic's AI model) moved it out of a solution file into the library, under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces

namespace RigidTree

/-- Every vertex label of the tree is uncountable. -/
instance fact_large : Fact (∀ x, ℵ₀ < BranchCard.k x) := ⟨BranchCard.large⟩

/-- The rigid labelled tree. -/
abbrev Tree := Branch.X BranchCard.k

/-- The rigid tree with a point whose neighbourhoods have nowhere dense complement. -/
abbrev DenseExtension := Dispersion.Y Tree true

/-- The rigid tree with a point whose neighbourhoods are cofinite. -/
abbrev CofiniteExtension := Dispersion.Y Tree false

instance rigidSpace : RigidSpace Tree := Branch.rigid _ BranchCard.bound BranchCard.inj

/-- The tree has no isolated points. -/
theorem crowded : ∀ x : Tree, ¬IsOpen ({x} : Set Tree) :=
  Branch.crowded _ BranchCard.bound

/-- The tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Tree := fun ⟨x, h⟩ ↦ crowded x h

instance base : Dispersion.Base Tree :=
  ⟨Branch.closed_countable _, not_hasIsolatedPoint⟩

/-- The tree is a P-space. -/
theorem pSpace : PSpace Tree := BranchCard.pSpace

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk : 2 ^ 𝔠 < #Tree :=
  BranchCard.huge.trans_le (mk_le_of_injective (f := fun i ↦ Branch.pt BranchCard.k [i])
    (fun _ _ he ↦ (List.cons.inj he).1))

/-- The alphabet of the tree has more than `𝔠` letters. -/
theorem continuum_lt_mk_alphabet : 𝔠 < #BranchCard.I := (Cardinal.cantor _).trans BranchCard.huge

instance uncountable : Uncountable Tree :=
  Cardinal.aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((Cardinal.cantor _).trans
    two_pow_continuum_lt_mk))

/-- Every countable subset of the tree is closed. -/
theorem closed_countable (A : Set Tree) (ha : A.Countable) : IsClosed A :=
  Branch.closed_countable _ A ha

instance anticompactSpace : AnticompactSpace Tree := CountableClosed.anticompact closed_countable

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Tree :=
  CountableClosed.sequentiallyDiscrete closed_countable

/-- The tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#Tree ≤ 2 ^ 𝔠 := two_pow_continuum_lt_mk.not_ge

/-- The tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Tree := by
  obtain ⟨D, hD, _, _⟩ := Branch.closed_discrete
  exact CountableClosed.notLindelof D hD

/-- The tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :=
  Apex.notCCC id IsOpenEmbedding.id

/-- The tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Tree :=
  CountableClosed.notCountablyTight closed_countable crowded

/-- The tree is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Tree := BranchCard.not_pseudocompact

/-- The tree is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Tree :=
  CountableClosed.notWeaklyLocallyCompact closed_countable crowded

/-- The tree is not core-compact. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace Tree :=
  CountableClosed.notCoreCompact closed_countable crowded

/-- The tree is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Tree :=
  Apex.notLocallyConnected id IsOpenEmbedding.id crowded

/-- Both one-point extensions of the tree have more than `2 ^ 𝔠` points. -/
theorem two_pow_continuum_lt_mk_extension (b : Bool) : 2 ^ 𝔠 < #(Dispersion.Y Tree b) :=
  two_pow_continuum_lt_mk.trans_le (mk_le_of_injective (Dispersion.incl_injective b))

instance uncountable_extension (b : Bool) : Uncountable (Dispersion.Y Tree b) :=
  (Dispersion.incl_injective b (X := Tree)).uncountable

instance : AnticompactSpace DenseExtension :=
  CountableClosed.anticompact Dispersion.closed_countable
instance : KCSquare DenseExtension := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace DenseExtension := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace DenseExtension := uniqueSequentialLimitsSpace_of_kcSpace
instance : UniqueSequentialLimitsSpace CofiniteExtension := Dispersion.unique_false
instance : TotallyPathDisconnectedSpace DenseExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace
instance : TotallyPathDisconnectedSpace CofiniteExtension :=
  totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace

/-- Neither one-point extension of the tree is Hausdorff. -/
theorem not_t2Space_extension (b : Bool) : ¬T2Space (Dispersion.Y Tree b) :=
  fun _ ↦ Dispersion.meet b (Branch.pt BranchCard.k [])
    (disjoint_nhds_nhds.mpr (by
      intro he
      have hr : Dispersion.apex Tree b ∈ range (Dispersion.incl b) := ⟨_, he.symm⟩
      simp [Dispersion.range_incl] at hr))

/-- Neither one-point extension of the tree has an isolated point. -/
theorem crowded_extension (b : Bool) : ∀ x : Dispersion.Y Tree b, ¬IsOpen ({x} : Set _) := by
  intro x hx
  have h := (isClopen_iff.mp (show IsClopen ({x} : Set (Dispersion.Y Tree b)) from
    ⟨isClosed_singleton, hx⟩))
  simp at h

/-- Neither one-point extension of the tree is totally disconnected. -/
theorem not_totallyDisconnectedSpace_extension (b : Bool) :
    ¬TotallyDisconnectedSpace (Dispersion.Y Tree b) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Dispersion.Y Tree b)
  exact hxy (isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y))

/-- Neither one-point extension of the tree is normal. -/
theorem not_normalSpace_extension (b : Bool) : ¬NormalSpace (Dispersion.Y Tree b) :=
  Apex.notNormal _ _ (Dispersion.range_incl b) (Dispersion.meet b)

/-- Both one-point extensions of the tree are meagre in themselves. -/
theorem isMeagre_univ_extension (b : Bool) : IsMeagre (Set.univ : Set (Dispersion.Y Tree b)) := by
  apply Apex.meagre _ (Dispersion.embedding Tree b)
  rw [DenseRange, Dispersion.range_incl, ← interior_eq_empty_iff_dense_compl]
  by_contra he
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  have eq : x = Dispersion.apex Tree b := interior_subset hx
  exact crowded_extension b (Dispersion.apex Tree b) (isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    rw [show y = x from (mem_singleton_iff.mp hy).trans eq.symm]
    exact mem_interior_iff_mem_nhds.mp hx)

namespace DenseExtension

/-- The dense-point extension of the tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space DenseExtension := not_t2Space_extension true

/-- The dense-point extension of the tree is not normal. -/
theorem not_normalSpace : ¬NormalSpace DenseExtension := not_normalSpace_extension true

/-- The dense-point extension of the tree is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DenseExtension :=
  Apex.notLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace DenseExtension :=
  Apex.notHereditarilyLindelof _ (Dispersion.incl_injective true) crowded
    Dispersion.closed_image Branch.closed_discrete

/-- The dense-point extension of the tree is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace DenseExtension :=
  Apex.notParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace DenseExtension :=
  Apex.notHereditarilyParacompact _ _ (Dispersion.range_incl true) (Dispersion.meet true)
    (CountableClosed.notCompact Dispersion.closed_countable)

/-- The dense-point extension of the tree is not Baire. -/
theorem not_baireSpace : ¬BaireSpace DenseExtension :=
  Apex.notBaire (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬HasNontrivialConvergentSequence DenseExtension :=
  CountableClosed.noSequence Dispersion.closed_countable

/-- The dense-point extension of the tree has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum DenseExtension :=
  Apex.notWeight (Dispersion.incl true) (Dispersion.embedding Tree true) continuum_lt_mk_alphabet

/-- The dense-point extension of the tree does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set DenseExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  Apex.notCCC (Dispersion.incl true) (Dispersion.embedding Tree true)

/-- The dense-point extension of the tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace DenseExtension :=
  CountableClosed.notCountablyTight Dispersion.closed_countable (crowded_extension true)

/-- The dense-point extension of the tree is of the first category in itself. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (Set.univ : Set DenseExtension) :=
  not_not_intro (isMeagre_univ_extension true)

/-- The dense-point extension of the tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#DenseExtension ≤ 2 ^ 𝔠 :=
  (two_pow_continuum_lt_mk_extension true).not_ge

end DenseExtension

end RigidTree

namespace SecondRoot

/-- The two-root tree is not Hausdorff. -/
theorem not_t2Space : ¬T2Space X :=
  fun _ ↦ notKC kcSpace_of_t2Space

end SecondRoot

namespace ThirdRoot

/-- The three-root tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X :=
  fun _ ↦ CountableClosed.notSeparable (Branch.closed_countable BranchCard.k)
    emb.separableSpace

/-- The three-root tree is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology X :=
  fun _ ↦ CountableClosed.notFirstCountable (Branch.closed_countable _) RigidTree.crowded
    emb.toIsEmbedding.firstCountableTopology

end ThirdRoot

namespace DenseTree

instance : AnticompactSpace Y := CountableClosed.anticompact closed
instance : SequentiallyDiscreteSpace Y := CountableClosed.sequentiallyDiscrete closed
instance : KCSquare Y := kcSquare_of_t1Space_of_anticompactSpace
instance : KCSpace Y := kcSpace_of_kcSquare
instance : UniqueSequentialLimitsSpace Y := uniqueSequentialLimitsSpace_of_kcSpace

/-- The tree with only its dense open sets is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace Y :=
  Apex.notLindelof _ OpenDense.bijective.1 RigidTree.crowded OpenDense.closed_image
    Branch.closed_discrete

/-- The tree with only its dense open sets has weight greater than `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Y := by
  rintro ⟨C, hb, hC⟩
  let g (x : Y) : Set C := {U | x ∈ U.val}
  have hi : Function.Injective g := by
    intro x y he
    by_contra hxy
    obtain ⟨U, hU, hx, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set Y) from hxy) isClosed_singleton.isOpen_compl
    have hy : (⟨U, hU⟩ : C) ∈ g y := he ▸ (show (⟨U, hU⟩ : C) ∈ g x from hx)
    exact hs hy rfl
  have hle := (mk_le_of_injective (OpenDense.bijective (A := RigidTree.Tree)).1).trans
    (mk_le_of_injective hi)
  rw [mk_set] at hle
  exact RigidTree.two_pow_continuum_lt_mk.not_ge (hle.trans (power_le_power_left two_ne_zero hC))

/-- The tree with only its dense open sets is not sober. -/
theorem not_soberSpace : ¬SoberSpace Y := OpenDense.notSober

/-- The tree with only its dense open sets has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Y := fun ⟨x, h⟩ ↦ crowded x h

/-- The tree with only its dense open sets is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Y :=
  CountableClosed.notCountablyTight closed crowded

end DenseTree

namespace OrderedTree

/-- The rigid ordered tree carries the order topology of a linear order. -/
theorem linearlyOrderable : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The rigid ordered tree is a P-space. -/
theorem pSpace : PSpace X := CountableClosed.pSpace closed

/-- The rigid ordered tree has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint X := fun ⟨x, h⟩ ↦ crowded x h

/-- The rigid ordered tree is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace X :=
  CountableClosed.notCountablyTight closed crowded

/-- The rigid ordered tree is not separable. -/
theorem not_separableSpace : ¬SeparableSpace X := CountableClosed.notSeparable closed

/-- The rigid ordered tree has more than `2 ^ 𝔠` points. -/
theorem not_mk_le_two_pow_continuum : ¬#X ≤ 2 ^ 𝔠 := huge.not_ge

end OrderedTree

end TopologyByExample.Spaces

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RigidDowker
section _Consolidated_007

/-!
# A rigid Dowker space

Make the points of Balogh's space roots of trees. Use the distinct cardinal
labels of the rigid cardinal tree, requiring only that an open set containing a
node contain all but a small set of its immediate children. This lets a separator
propagate down the tree until meeting one of the prescribed closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RigidDowker

open Cardinal Topology TopologicalSpace Set Spaces.BranchCard

/-- A point of Balogh's space and a finite word in the large alphabet. -/
structure Space where
  /-- The foot of the tree. -/
  foot : Balogh.Space
  /-- The path, starting at the most recent step. -/
  word : List I

/-- The alphabet is large enough to distinguish the roots. -/
theorem size : #Balogh.Space ≤ #I := by
  have h : Function.Injective (fun x : Balogh.Space ↦ (x.index, x.height)) := by
    rintro ⟨a, n⟩ ⟨b, m⟩ he
    simpa using he
  refine (mk_le_of_injective h).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_nat, show #Balogh.Index = 𝔠 from mk_set_nat]
  exact (mul_lt_of_lt ((aleph0_le_continuum.trans (cantor _).le).trans huge.le)
    ((cantor _).trans huge) (aleph0_le_continuum.trans_lt ((cantor _).trans huge))).le

/-- An injection of the base into the alphabet. -/
def code : Balogh.Space ↪ I := Classical.choice size

/-- The bound on omissions at a vertex. -/
def label (x : Space) : Cardinal := k (code x.foot :: x.word)

private theorem large' (x : Space) : ℵ₀ < label x := large _

private theorem unique : Function.Injective label := by
  rintro ⟨a, v⟩ ⟨b, w⟩ h
  simpa using inj h

/-- Include a point as a root. -/
def root (d : Balogh.Space) : Space := ⟨d, []⟩

/-- Prepend one letter to the path. -/
def child (x : Space) (i : I) : Space := ⟨x.foot, i :: x.word⟩

/-- The letters of the missing children. -/
def omitted (x : Space) (U : Set Space) := {i | child x i ∉ U}

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (root ⁻¹' U) ∧ ∀ x ∈ U, #(omitted x U) < label x
  isOpen_univ := by
    refine ⟨by simp, fun x _ ↦ ?_⟩
    simpa [omitted] using (aleph0_pos.trans (large' x))
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x hx ↦ ?_⟩
    have he : omitted x (U ∩ V) ⊆ omitted x U ∪ omitted x V := by
      intro i hi
      exact or_iff_not_imp_left.mpr fun h hv ↦ hi ⟨not_not.mp h, hv⟩
    exact (mk_le_mk_of_subset he).trans_lt ((mk_union_le _ _).trans_lt
      (add_lt_of_lt (large' x).le (hu.2 x hx.1) (hv.2 x hx.2)))
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩
      exact (mk_le_mk_of_subset (show omitted x (⋃₀ S) ⊆ omitted x U from
        fun _ hi hm ↦ hi (subset_sUnion_of_mem hu hm))).trans_lt ((hs U hu).2 x hx)

private theorem no_omissions (x : Space) {U : Set Space} (h : ∀ i, child x i ∈ U) :
    #(omitted x U) < label x := by
  have he : omitted x U = ∅ := eq_empty_of_forall_notMem fun i hi ↦ hi (h i)
  simpa [he] using (aleph0_pos.trans (large' x))

private theorem closed_root : IsClosedEmbedding root := by
  have hr : Continuous root := continuous_def.mpr fun _ h ↦ h.1
  have hf : Continuous Space.foot := by
    apply continuous_def.mpr
    intro U hu
    exact ⟨hu, fun x hx ↦ no_omissions x fun _ ↦ hx⟩
  refine ⟨IsEmbedding.of_leftInverse (f := Space.foot) (fun _ ↦ rfl) hf hr, ?_⟩
  apply isOpen_compl_iff.mp
  exact ⟨by simp, fun x _ ↦ no_omissions x fun _ ↦ by simp [child, root]⟩

/-- The closed copy of Balogh's space obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  fun _ ↦ Balogh.not_countablyMetacompactSpace closed_root.countablyMetacompactSpace

instance : T1Space Space where
  t1 y := by
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl]
      have hs : (root ⁻¹' {y}).Subsingleton :=
        subsingleton_singleton.preimage closed_root.injective
      exact hs.isClosed.isOpen_compl
    · intro x _
      refine (mk_le_one_iff_set_subsingleton.mpr ?_).trans_lt
        (one_lt_aleph0.trans (large' x))
      intro i hi j hj
      have hei : child x i = y := not_not.mp hi
      have hej : child x j = y := not_not.mp hj
      simpa [child] using hei.trans hej.symm

private def extend (A B : Set Space) (U : Set Balogh.Space) (d : Balogh.Space) : List I → Prop
  | [] => d ∈ U
  | i :: l => (⟨d, i :: l⟩ ∈ A ∨ extend A B U d l) ∧ ⟨d, i :: l⟩ ∉ B

private def side (A B : Set Space) (U : Set Balogh.Space) : Set Space :=
  {x | extend A B U x.foot x.word}

private theorem contains {A B : Set Space} {U : Set Balogh.Space} (hd : Disjoint A B)
    (ha : root ⁻¹' A ⊆ U) : A ⊆ side A B U := by
  rintro ⟨d, _ | ⟨i, l⟩⟩ h
  · exact ha (a := d) h
  · exact ⟨Or.inl h, disjoint_left.mp hd h⟩

private theorem open_side {A B : Set Space} {U : Set Balogh.Space}
    (hb : IsClosed B) (hu : IsOpen U) (hd : Disjoint U (root ⁻¹' B)) :
    IsOpen (side A B U) := by
  refine ⟨hu, fun x hx ↦ ?_⟩
  have hxb : x ∈ Bᶜ := by
    rcases x with ⟨d, _ | ⟨i, l⟩⟩
    · exact disjoint_left.mp hd (show d ∈ U from hx)
    · exact (show (_ ∨ _) ∧ _ from hx).2
  refine (mk_le_mk_of_subset ?_).trans_lt (hb.isOpen_compl.2 x hxb)
  exact fun i hi h ↦ hi ⟨Or.inr hx, h⟩

instance : NormalSpace Space where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation
      (ha.preimage closed_root.continuous) (hb.preimage closed_root.continuous) (hd.preimage root)
    refine ⟨side A B U, side B A V, open_side hb hu (h.mono_right hV),
      open_side ha hv (h.symm.mono_right hU), contains hd hU, contains hd.symm hV, ?_⟩
    apply disjoint_left.mpr
    rintro ⟨d, l⟩
    change extend A B U d l → extend B A V d l → False
    induction l with
    | nil => exact fun hx hy ↦ disjoint_left.mp h (show d ∈ U from hx) hy
    | cons i l ih =>
      rw [extend, extend]
      exact fun hx hy ↦ ih (hx.1.resolve_left hy.2) (hy.1.resolve_left hx.2)

private theorem accumulate (x : Space) :
    ∃ S : Set Space, #S ≤ label x ∧ x ∉ S ∧ x ∈ closure S := by
  obtain ⟨T, ht⟩ := le_mk_iff_exists_set.mp (show label x ≤ #I from bound _)
  refine ⟨child x '' T, mk_image_le.trans ht.le, ?_, ?_⟩
  · rintro ⟨i, _, he⟩
    have h := congrArg (fun z ↦ z.word.length) he
    simp [child] at h
  · rw [mem_closure_iff]
    intro U hu hx
    by_contra h
    have hs : T ⊆ omitted x U := fun i hi hc ↦ h ⟨_, hc, mem_image_of_mem _ hi⟩
    exact (hu.2 x hx).not_ge (ht.symm.le.trans (mk_le_mk_of_subset hs))

private def crown := (range root)ᶜ

private theorem lower {x : Space} (hx : x ∈ crown) {S : Set Space}
    (hs : x ∉ S) (hc : x ∈ closure S) : label x ≤ #S := by
  classical
  by_contra! h
  let f : S × ℕ → I := fun p ↦ p.1.val.word[p.2]?.getD (Classical.arbitrary I)
  let B := range f
  have hb : #B < label x := by
    apply mk_range_le.trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt (large' x).le h (large' x)
  let U := {z : Space | z = x ∨ ∃ i ∈ z.word, i ∉ B}
  have hu : IsOpen U := by
    constructor
    · have he : root ⁻¹' U = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro d (he | ⟨i, hi, _⟩)
        · exact hx ⟨d, he⟩
        · exact List.not_mem_nil hi
      rw [he]
      exact isOpen_empty
    · rintro y (rfl | ⟨i, hi, hn⟩)
      · refine (mk_le_mk_of_subset ?_).trans_lt hb
        exact fun i he ↦ Classical.byContradiction fun hn ↦ he (Or.inr ⟨i, List.mem_cons_self, hn⟩)
      · exact no_omissions y fun j ↦ Or.inr ⟨i, List.mem_cons_of_mem j hi, hn⟩
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hc U hu (Or.inl rfl)
  obtain rfl | ⟨i, hi, hn⟩ := hy
  · exact hs hys
  obtain ⟨n, he⟩ := List.mem_iff_getElem?.mp hi
  exact hn ⟨(⟨y, hys⟩, n), by simp [f, he]⟩

private theorem label_le (e : Space ≃ₜ Space) (x : Space) (h : e x ∈ crown) :
    label (e x) ≤ label x := by
  obtain ⟨S, hs, hn, hc⟩ := accumulate x
  refine (lower (S := e '' S) h ?_ ?_).trans (mk_image_le.trans hs)
  · simpa using hn
  · rw [← e.image_closure]
    exact mem_image_of_mem e hc

private theorem dense_crown : Dense crown := by
  intro x
  rw [mem_closure_iff]
  intro U hu hx
  by_contra h
  have he : omitted x U = Set.univ := eq_univ_of_forall fun i hi ↦
    h ⟨child x i, hi, by simp [crown, child, root]⟩
  have ha := hu.2 x hx
  rw [he, mk_univ] at ha
  exact ha.not_ge (bound _)

instance : RigidSpace Space where
  out e := by
    have ho : IsOpen crown := closed_root.isClosed_range.isOpen_compl
    suffices he : (e : Space → Space) = id from Homeomorph.ext fun x ↦ congrFun he x
    apply Continuous.ext_on
      (dense_crown.inter_of_isOpen_left (dense_crown.preimage e.isOpenMap) ho)
      e.continuous continuous_id
    intro x hx
    apply unique
    exact le_antisymm (label_le e x hx.2) (by
      simpa using label_le e.symm (e x) (by simpa using hx.1))

end RigidDowker
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RigidWellOrderForest
section _Consolidated_008

/-!
# Rigid Alexandrov spaces assembled from initial segments

Use the disjoint family of reversed initial segments of a well-order.
Each block is rigid and determines its index. An optional four-point fork
below all blocks gives two compact saturated sets with noncompact intersection.
An optional separate copy of the natural numbers in increasing order gives
a directed set without upper bound. These three parts are recognized by the
order on principal neighborhoods.

The space `RigidWellOrderForest I f c` is the upper-set (Alexandrov) topology on this
poset, for a well-order `I` and Boolean flags `f` (the fork is present) and `c` (the chain
is present). It is rigid, locally compact and a P-space; without the chain it is scattered
and a `d`-space, and with the fork but no chain it has the fixed-point property; with the
fork over an infinite index set it is not coherent; with the chain it is not a `d`-space,
not well-filtered and not sober. Over a countable index set it is countable and second
countable; over an uncountable one the blocks give failures of the countable chain
condition, of Lindelöf-ness, and of separability, and over a large index set a large weight
and cardinality.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample

open Topology.IsUpperSet

/-- The rigid Alexandrov space on the following poset, for a well-order `I`: the disjoint union
of the blocks `Set.Iic i` (`i : I`) with the reversed order; if `f = true`, a four-point fork
below every block; if `c = true`, a separate copy of `ℕ` in increasing order. -/
inductive RigidWellOrderForest (I : Type) [LinearOrder I] (f c : Bool)
  /-- One of the four points of the fork (present only when `f = true`). -/
  | fork (hf : f = true) (a : Fin 4)
  /-- One of the points of the increasing chain of natural numbers (present only when
  `c = true`). -/
  | chain (hc : c = true) (n : ℕ)
  /-- A point of the block `Set.Iic i` of the well-order `I`, for some index `i`. -/
  | node (x : UpperSetSigma I)

namespace RigidWellOrderForest

variable {I : Type} [LinearOrder I] {f c : Bool}

/-- The order of the four-point fork: `0` lies below everything, `1` below `2`. -/
def arm (a b : Fin 4) : Prop :=
  a = 0 ∨ a = b ∨ (a = 1 ∧ b = 2)

instance (a b : Fin 4) : Decidable (arm a b) := by unfold arm; infer_instance

/-- The order relation on the forest: the three parts are ordered separately, with the fork
below all blocks. -/
def below : RigidWellOrderForest I f c → RigidWellOrderForest I f c → Prop
  | fork _ a, fork _ b => arm a b
  | fork .., node _ => True
  | chain _ m, chain _ n => m ≤ n
  | node x, node y => x.idx = y.idx ∧ y.el.val ≤ x.el.val
  | _, _ => False

instance : PartialOrder (RigidWellOrderForest I f c) where
  le := below
  le_refl x := by cases x <;> simp [below, arm]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢
    · unfold arm at *
      omega
    · exact h.trans k
    · exact ⟨h.1.trans k.1, k.2.trans h.2⟩
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k
    · congr 1
      unfold arm at *
      omega
    · exact congrArg _ (le_antisymm h k)
    · exact congrArg _ (UpperSetSigma.ext h.1 (le_antisymm k.2 h.2))

instance : TopologicalSpace (RigidWellOrderForest I f c) := Topology.upperSet _
instance : Topology.IsUpperSet (RigidWellOrderForest I f c) := ⟨rfl⟩

private theorem order (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c) {x y} :
    e x ≤ e y ↔ x ≤ y := by
  rw [← specializes_iff_le, ← specializes_iff_le]
  exact e.isInducing.specializes_iff

private def oneChain (x : RigidWellOrderForest I f c) : Prop :=
  ∀ y z, x ≤ y → x ≤ z → y ≤ z ∨ z ≤ y

private def above (x : RigidWellOrderForest I f c) : Prop := ∃ y, ∀ z, x ≤ z → z ≤ y

private theorem chain_map (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    {x} (h : oneChain x) :
    oneChain (e x) := by
  intro y z
  obtain ⟨a, rfl⟩ := e.surjective y
  obtain ⟨b, rfl⟩ := e.surjective z
  simp only [order]
  exact h a b

private theorem above_map (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    {x} (h : above x) :
    above (e x) := by
  obtain ⟨y, hy⟩ := h
  refine ⟨e y, fun z ↦ ?_⟩
  obtain ⟨a, rfl⟩ := e.surjective z
  simpa only [order] using (show e x ≤ e a → e a ≤ e y by
    simp only [order]
    exact hy a)

private theorem node_chain (x : UpperSetSigma I) :
    oneChain (node x : RigidWellOrderForest I f c) := by
  rintro (a | b | y) (d | g | z) h k <;> try exact False.elim h
  all_goals try exact False.elim k
  change x.idx = y.idx ∧ y.el.val ≤ x.el.val at h
  change x.idx = z.idx ∧ z.el.val ≤ x.el.val at k
  have he := h.1.symm.trans k.1
  exact (le_total z.el.val y.el.val).imp (fun l ↦ ⟨he, l⟩) (fun l ↦ ⟨he.symm, l⟩)

private theorem node_above [WellFoundedLT I] (x : UpperSetSigma I) :
    above (node x : RigidWellOrderForest I f c) := by
  let u := wellFounded_lt.min (Set.univ : Set I) ⟨x.idx, trivial⟩
  have hm (i : I) : u ≤ i := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ i))
  refine ⟨node ⟨x.idx, u, hm _⟩, ?_⟩
  rintro (_ | _ | y) h <;> try exact False.elim h
  change x.idx = y.idx ∧ _ at h
  exact ⟨h.1.symm, hm _⟩

/-- The least point of the block over `i`. -/
def bottomNode (i : I) : UpperSetSigma I := ⟨i, i, le_rfl⟩

private theorem fork_many [Nontrivial I] (h : f = true) (a : Fin 4) :
    ¬oneChain (fork h a : RigidWellOrderForest I f c) := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  intro hin
  rcases hin (node (bottomNode i)) (node (bottomNode j)) trivial trivial with hi | hi
  · exact hij hi.1
  exact hij hi.1.symm

private theorem ray_step (h : c = true) (a : ℕ) :
    oneChain (chain h a : RigidWellOrderForest I f c) := by
  intro x y k l
  change below _ _ at k l
  cases x <;> cases y <;> simp only [below] at k l
  rename_i m _ n
  exact le_total m n

private theorem ray_unbounded (h : c = true) (a : ℕ) :
    ¬above (chain h a : RigidWellOrderForest I f c) := by
  rintro ⟨y, hy⟩
  have := hy _ le_rfl
  cases y with
  | chain _ n =>
    exact (Nat.lt_succ_self n).not_ge (hy (chain h (n+1)) (Nat.le_succ_of_le this))
  | _ => exact this

section Symmetry

variable [WellFoundedLT I] [Nontrivial I]

private theorem preserve_node (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (x : UpperSetSigma I) :
    ∃ y, e (node x) = node y := by
  have h := chain_map e (node_chain x)
  have k := above_map e (node_above x)
  cases he : e (node x) with
  | node y => exact ⟨y, rfl⟩
  | fork hf a => exact (fork_many hf a (he ▸ h)).elim
  | chain hc n => exact (ray_unbounded hc n (he ▸ k)).elim

omit [WellFoundedLT I] in
private theorem preserve_fork (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : f = true) (a : Fin 4) :
    ∃ b, e (fork h a) = fork h b := by
  have hn : ¬ oneChain (e (fork h a)) := fun h' ↦ fork_many h a
    (by simpa using chain_map e.symm h')
  cases hx : e (fork h a) with
  | fork _ b => exact ⟨b, rfl⟩
  | node y => exact (hn (by rw [hx]; exact node_chain y)).elim
  | chain k n => exact (hn (by rw [hx]; exact ray_step k n)).elim

omit [WellFoundedLT I] in
private theorem fix_fork (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : f = true) (a : Fin 4) :
    e (fork h a) = fork h a := by
  choose g hg using preserve_fork e h
  have rel (u v : Fin 4) : arm (g u) (g v) ↔ arm u v := by
    change (fork h (g u) : RigidWellOrderForest I f c) ≤ fork h (g v) ↔ _
    rw [← hg, ← hg, order]
    rfl
  have inj : Function.Injective g := fun x y hxy ↦ by
    have he := e.injective ((hg x).trans (by rw [hxy, hg]))
    exact (fork.inj he)
  have h01 := inj.ne (show (0 : Fin 4) ≠ 1 by decide)
  have h12 := inj.ne (show (1 : Fin 4) ≠ 2 by decide)
  have h03 := inj.ne (show (0 : Fin 4) ≠ 3 by decide)
  have h13 := inj.ne (show (1 : Fin 4) ≠ 3 by decide)
  have h23 := inj.ne (show (2 : Fin 4) ≠ 3 by decide)
  have h1 := (rel 0 1).mpr (by decide)
  have h2 := (rel 1 2).mpr (by decide)
  have h3 := (rel 0 3).mpr (by decide)
  rw [hg]
  congr 1
  unfold arm at h1 h2 h3
  fin_cases a <;> simp only [Fin.zero_eta, Fin.reduceFinMk] <;> omega

private theorem preserve_ray (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : c = true) (a : ℕ) :
    ∃ b, e (chain h a) = chain h b := by
  have hn : ¬ above (e (chain h a)) := fun h' ↦ ray_unbounded h a
    (by simpa using above_map e.symm h')
  cases hx : e (chain h a) with
  | fork k b =>
    exact (fork_many k b (by rw [← hx]; exact chain_map e (ray_step h a))).elim
  | node y => exact (hn (by rw [hx]; exact node_above y)).elim
  | chain _ n => exact ⟨n, rfl⟩

private theorem ray_le (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (h : c = true) (a : ℕ) :
    chain h a ≤ e (chain h a) := by
  induction a using Nat.strong_induction_on with
  | ind a ih =>
    obtain ⟨b, hb⟩ := preserve_ray e h a
    rw [hb]
    change a ≤ b
    by_contra! hlt
    have hle := ih b hlt
    conv_lhs at hle => rw [← hb]
    exact hlt.not_ge ((order e).mp hle)

private theorem fixed_node (e : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
    (x : UpperSetSigma I) :
    e (node x) = node x := by
  choose g hg using preserve_node e
  choose r hr using preserve_node e.symm
  have cont : ∀ (k : RigidWellOrderForest I f c ≃ₜ RigidWellOrderForest I f c)
      (p : UpperSetSigma I → UpperSetSigma I),
      (∀ z, k (node z) = node (p z)) → Continuous p := by
    intro k p hk
    refine continuous_def.mpr fun S hs ↦ ?_
    intro i b d hb hbd
    apply (UpperSetSigma.mem_open_iff_le _ _).mpr _ S hs hb
    have he := (order k).mpr
      (show (node ⟨i, d⟩ : RigidWellOrderForest I f c) ≤ node ⟨i, b⟩ from ⟨rfl, hbd⟩)
    rw [hk, hk] at he
    exact he
  let iso : UpperSetSigma I ≃ₜ UpperSetSigma I := {
    toFun := g
    invFun := r
    left_inv := fun z ↦ node.inj (show (node (r (g z)) : RigidWellOrderForest I f c) = node z by
      rw [← hr, ← hg, Homeomorph.symm_apply_apply])
    right_inv := fun z ↦ node.inj (show (node (g (r z)) : RigidWellOrderForest I f c) = node z by
      rw [← hg, ← hr, Homeomorph.apply_symm_apply])
    continuous_toFun := cont e g hg
    continuous_invFun := cont e.symm r hr }
  exact (hg x).trans (congrArg node (UpperSetSigma.homeo_eq_id iso x))

instance : RigidSpace (RigidWellOrderForest I f c) where
  out e := by
    ext x
    cases x with
    | node p => exact fixed_node e p
    | fork h a => exact fix_fork e h a
    | chain h a =>
      refine le_antisymm ?_ (ray_le e h a)
      obtain ⟨b, hb⟩ := preserve_ray e h a
      change e (chain h a) ≤ chain h a
      simpa only [← hb, Homeomorph.symm_apply_apply] using ray_le e.symm h b

end Symmetry

theorem isOpen_cone (x : RigidWellOrderForest I f c) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

theorem isCompact_cone (x : RigidWellOrderForest I f c) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

instance : LocallyCompactSpace (RigidWellOrderForest I f c) where
  local_compact_nhds x V h := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
    exact ⟨Ici x, (isOpen_cone x).mem_nhds self_mem_Ici,
      fun _ hy ↦ hu (isOpen_iff_isUpperSet.mp ho hy hx), isCompact_cone x⟩

instance : PSpace (RigidWellOrderForest I f c) where
  isOpen_of_isGδ S h := by
    obtain ⟨A, ha, rfl⟩ := h.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ha n))

/-- The block over `i`: the set of points of the form `node ⟨i, _⟩`. -/
def block (i : I) : Set (RigidWellOrderForest I f c) := Ici (node (bottomNode i))

theorem mem_block (i : I) (x : UpperSetSigma I) :
    (node x : RigidWellOrderForest I f c) ∈ block i ↔ i = x.idx :=
  ⟨fun h ↦ h.1, by rintro rfl; exact ⟨rfl, x.el.property⟩⟩

theorem block_unique {x : RigidWellOrderForest I f c} {i j : I} (hi : x ∈ block i)
    (hj : x ∈ block j) : i = j := by
  cases x with
  | node z => exact hi.1.trans hj.1.symm
  | _ => exact False.elim hi

theorem block_nonempty (i : I) : (block (f := f) (c := c) i).Nonempty :=
  ⟨_, self_mem_Ici⟩

theorem not_coherentSpace [Infinite I] : ¬CoherentSpace (RigidWellOrderForest I true c) := by
  intro h
  let b : RigidWellOrderForest I true c := fork rfl 2
  let d : RigidWellOrderForest I true c := fork rfl 3
  have hk := h.isCompact_inter _ _ (isCompact_cone b) (IsOpen.isSaturated (isOpen_cone b))
    (isCompact_cone d) (IsOpen.isSaturated (isOpen_cone d))
  have hc : Ici b ∩ Ici d ⊆ ⋃ i, block i := by
    rintro x ⟨hb, hd⟩
    cases x with
    | node p => exact mem_iUnion.mpr ⟨_, (mem_block _ _).mpr rfl⟩
    | chain => exact False.elim hb
    | fork _ a =>
      change arm 2 a at hb
      change arm 3 a at hd
      unfold arm at *
      omega
  obtain ⟨s, hs⟩ := isCompact_iff_finite_subcover.mp hk block (fun _ ↦ isOpen_cone _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs
    (show node (bottomNode i) ∈ Ici b ∩ Ici d from ⟨trivial, trivial⟩))
  exact hi ((show j = i from (mem_block _ _).mp hm) ▸ hj)

private theorem max_exists [WellFoundedLT I] (S : Set (RigidWellOrderForest I f false))
    (hne : S.Nonempty) :
    ∃ x ∈ S, ∀ y ∈ S, x ≤ y → y = x := by
  by_cases hn : ∃ p, node p ∈ S
  · obtain ⟨p, hp⟩ := hn
    let A := {j : I | ∃ z, node z ∈ S ∧ z.idx = p.idx ∧ z.el.val = j}
    have ha : A.Nonempty := ⟨_, p, hp, rfl, rfl⟩
    obtain ⟨z, hz, he, hv⟩ := wellFounded_lt.min_mem A ha
    refine ⟨node z, hz, ?_⟩
    intro y hy h
    cases y with
    | node q =>
      have hq : q.el.val ∈ A := ⟨q, hy, h.1.symm.trans he, rfl⟩
      refine congrArg node (UpperSetSigma.ext h.1.symm (le_antisymm h.2 ?_))
      rw [hv]
      exact le_of_not_gt (wellFounded_lt.not_lt_min _ hq)
    | _ => exact False.elim h
  have hfin : S.Finite := by
    refine (finite_range (fun p : {_a : Fin 4 // f = true} ↦
      (fork p.property p.val : RigidWellOrderForest I f false))).subset ?_
    rintro x hx
    cases x with
    | fork h a => exact ⟨⟨a, h⟩, rfl⟩
    | chain h => cases h
    | node p => exact (hn ⟨p, hx⟩).elim
  obtain ⟨x, hx, hm⟩ := hfin.exists_maximalFor id S hne
  exact ⟨x, hx, fun _ hy h ↦ le_antisymm (hm hy h) h⟩

instance [WellFoundedLT I] : ScatteredSpace (RigidWellOrderForest I f false) where
  eq_empty_of_preperfect S h := by
    by_contra hn
    obtain ⟨x, hx, hm⟩ := max_exists S (ne_empty_iff_nonempty.mp hn)
    obtain ⟨y, ⟨hy, hys⟩, ne⟩ :=
      accPt_iff_nhds.mp (h _ hx) _ ((isOpen_cone x).mem_nhds self_mem_Ici)
    exact ne (hm y hys hy)

private theorem spec {x y : RigidWellOrderForest I f c} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans specializes_iff_le

instance [WellFoundedLT I] : DSpace (RigidWellOrderForest I f false) where
  t0 := inferInstance
  exists_lub_and_mem_closure S hn hd := by
    obtain ⟨x, hx, hm⟩ := max_exists S hn
    refine ⟨x, ⟨?_, fun y hy ↦ hy x hx⟩, subset_closure hx⟩
    intro z hz
    obtain ⟨y, hy, hxy, hzy⟩ := hd x hx z hz
    exact (hm y hy (spec.mp hxy)) ▸ hzy

instance [WellFoundedLT I] : FixedPointProperty (RigidWellOrderForest I true false) where
  out g hg := by
    let o : RigidWellOrderForest I true false := fork rfl 0
    have ho : o ≤ g o := by
      cases g o with
      | fork => exact Or.inl rfl
      | node => trivial
      | chain h => cases h
    have hstep (n : ℕ) : g^[n] o ≤ g (g^[n] o) := by
      induction n with
      | zero => exact ho
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact specializes_iff_le.mp ((specializes_iff_le.mpr ih).map hg)
    obtain ⟨_, ⟨n, rfl⟩, hm⟩ := max_exists (range fun n ↦ g^[n] o) (range_nonempty _)
    exact ⟨_, hm _ ⟨n+1, Function.iterate_succ_apply' _ _ _⟩ (hstep n)⟩

theorem not_dSpace : ¬DSpace (RigidWellOrderForest I f true) := by
  intro h
  let u := fun n : ℕ ↦ (chain rfl n : RigidWellOrderForest I f true)
  have hd : DirectedOn SpecLE (range u) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨u (max m n), mem_range_self _, spec.mpr (le_max_left m n),
      spec.mpr (le_max_right m n)⟩
  obtain ⟨x, hx, -⟩ := h.exists_lub_and_mem_closure _ (range_nonempty u) hd
  have hu (n : ℕ) := spec.mp (hx.1 _ (mem_range_self n))
  cases x with
  | chain _ n => exact (Nat.lt_succ_self n).not_ge (hu (n+1))
  | _ => exact hu 0

theorem not_wellFilteredSpace : ¬WellFilteredSpace (RigidWellOrderForest I f true) :=
  fun _ ↦ not_dSpace (I := I) (f := f) dSpace_of_wellFilteredSpace

theorem not_soberSpace : ¬SoberSpace (RigidWellOrderForest I f true) :=
  fun _ ↦ not_wellFilteredSpace (I := I) (f := f) wellFilteredSpace_of_soberSpace

/-- The least point `bottomNode i` of the block over `i`, as a point of the forest. -/
def point (i : I) : RigidWellOrderForest I f c := node (bottomNode i)

theorem point_injective : Function.Injective (point (I := I) (f := f) (c := c)) :=
  fun _ _ h ↦ congrArg UpperSetSigma.idx (node.inj h)

private def code : RigidWellOrderForest I f c → (Fin 4 ⊕ ℕ) ⊕ I × I
  | fork _ a => .inl (.inl a)
  | chain _ n => .inl (.inr n)
  | node x => .inr (x.idx, x.el.val)

private theorem code_injective : Function.Injective (code (I := I) (f := f) (c := c)) := by
  intro x y
  cases x <;> cases y <;> simp only [code, reduceCtorEq, Sum.inl.injEq,
    Sum.inr.injEq, Prod.mk.injEq, fork.injEq, chain.injEq, node.injEq, imp_self,
    and_imp]
  exact fun h k ↦ UpperSetSigma.ext h k

/-- The cardinality of the forest is at least that of the index set. -/
theorem card_le : #I ≤ #(RigidWellOrderForest I f c) :=
  mk_le_of_injective point_injective

/-- A forest over a countable index set is countable. -/
instance [Countable I] : Countable (RigidWellOrderForest I f c) := code_injective.countable

/-- A forest over a countable index set is second countable. -/
instance [Countable I] : SecondCountableTopology (RigidWellOrderForest I f c) := by
  have : BSpace (RigidWellOrderForest I f c) := bSpace_of_alexandrovDiscrete
  have : CSpace (RigidWellOrderForest I f c) := cSpace_of_bSpace
  exact secondCountableTopology_of_countable_of_cSpace

/-- A forest over a countable index set is hereditarily separable. -/
instance [Countable I] : HereditarilySeparableSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.countable_hereditarilySeparable

/-- A forest over a countable index set has weight at most `𝔠`. -/
instance [Countable I] : WeightAtMostContinuum (RigidWellOrderForest I f c) :=
  CompactHausdorff.secondCountable_weightAtMostContinuum

/-- A forest is countably tight. -/
instance : CountablyTightSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.sequential_countablyTight

/-- A forest is radial. -/
instance : RadialSpace (RigidWellOrderForest I f c) :=
  CompactHausdorff.frechetUrysohn_radial

/-- A forest is core-compact, being locally compact. -/
instance : CoreCompactSpace (RigidWellOrderForest I f c) :=
  coreCompactSpace_of_locallyCompactSpace

/-- A forest over a countable index set has cardinality below `𝔠`. -/
theorem card_lt_continuum [Countable I] : #(RigidWellOrderForest I f c) < 𝔠 :=
  mk_le_aleph0.trans_lt aleph0_lt_continuum

/-- A forest over a countable index set contains no copy of `βℕ`. -/
theorem not_containsBetaNat [Countable I] : ¬ContainsBetaNat (RigidWellOrderForest I f c) := by
  rintro ⟨u, hu⟩
  have h : 𝔠 ≤ #(RigidWellOrderForest I f c) := by
    rw [← StoneCechNaturals.mk_range_branchUltrafilter]
    exact mk_le_of_injective (hu.injective.comp (Subtype.val_injective))
  exact card_lt_continuum.not_ge h

private abbrev Small := RigidWellOrderForest ℕ true false

private def arms : Set Small := range (fun a : Fin 4 ↦ fork rfl a)

private theorem block_finite (i : ℕ) : (block i : Set Small).Finite := by
  refine (finite_range (fun p : Iic i ↦ (node ⟨i, p⟩ : Small))).subset ?_
  intro x hx
  cases x with
  | node z =>
    obtain ⟨j, p⟩ := z
    obtain rfl := (mem_block _ _).mp hx
    exact ⟨p, rfl⟩
  | _ => exact False.elim hx

private theorem compact_of_arm {S : Set Small} (h : (S ∩ arms).Nonempty) :
    IsCompact S := by
  obtain ⟨_, hx, a, rfl⟩ := h
  have hsub : S ⊆ (S ∩ arms) ∪ Ici (fork rfl a) := by
    intro x hy
    cases x with
    | fork _ j => exact Or.inl ⟨hy, mem_range_self j⟩
    | node p => exact Or.inr trivial
    | chain h => cases h
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  have hf : (S ∩ arms).Finite := (finite_range _).subset inter_subset_right
  obtain ⟨s, hs⟩ := isCompact_iff_finite_subcover.mp hf.isCompact U ho
    (inter_subset_left.trans hc)
  refine ⟨insert i s, fun x hh ↦ ?_⟩
  rcases hsub hh with ha | ha
  · obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hs ha)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, isOpen_iff_isUpperSet.mp (ho i) ha hi⟩


/-- The forest over `ℕ` with the fork but without the chain is hereditarily paracompact. -/
instance : HereditarilyParacompactSpace (RigidWellOrderForest ℕ true false) where
  out S := by
    by_cases h : (S ∩ arms).Nonempty
    · have := isCompact_iff_compactSpace.mp (compact_of_arm h)
      infer_instance
    have piece (x : S) : ∃ i : ℕ, x.val ∈ block i := by
      obtain ⟨x, hx⟩ := x
      cases x with
      | fork _ a => exact (h ⟨_, hx, mem_range_self a⟩).elim
      | chain k => cases k
      | node z => exact ⟨z.idx, (mem_block _ _).mpr rfl⟩
    choose idx hidx using piece
    refine ⟨fun α U ho hc ↦ ?_⟩
    let V (x : S) : Set S := Subtype.val ⁻¹' Ici x.val
    have hv (x : S) : IsOpen (V x) := (isOpen_cone _).preimage continuous_subtypeVal
    refine ⟨S, V, hv,
      eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩), ?_, ?_⟩
    · intro x
      refine ⟨V x, (hv x).mem_nhds self_mem_Ici, ?_⟩
      refine ((block_finite (idx x)).preimage Subtype.val_injective.injOn).subset ?_
      rintro y ⟨z, hy, hx⟩
      have hi : idx x = idx y := block_unique
        (x := z.val) (mem_Ici.mpr (le_trans (mem_Ici.mp (hidx x)) (mem_Ici.mp hx)))
          (mem_Ici.mpr (le_trans (mem_Ici.mp (hidx y)) (mem_Ici.mp hy)))
      exact hi.symm ▸ hidx y
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ a, U a by rw [hc]; trivial)
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho i)
    rw [← he] at hi
    refine ⟨i, ?_⟩
    rw [← he]
    exact fun _ hy ↦ isOpen_iff_isUpperSet.mp hw hy hi


/-- If the index set has cardinality `𝔠` then so does the forest. -/
theorem card_eq_continuum (h : #I = 𝔠) : #(RigidWellOrderForest I f c) = 𝔠 := by
  apply le_antisymm
  · refine (mk_le_of_injective (code_injective (I := I) (f := f) (c := c))).trans ?_
    rw [mk_sum, mk_prod]
    simp only [lift_id, h, continuum_mul_self]
    exact (add_le_add (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_add_self
  rw [← h]
  exact card_le

/-- If the index set is an uncountable well-order, the forest with the fork has no countable
dispersion set. -/
theorem not_hasCountableDispersionSet [Uncountable I] [WellFoundedLT I] :
    ¬HasCountableDispersionSet (RigidWellOrderForest I true false) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  have : Nonempty I := inferInstance
  let i := wellFounded_lt.min (Set.univ : Set I) Set.univ_nonempty
  have hi (j : I) : i ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min _ (mem_univ j))
  let q := fun j : I ↦ (node ⟨j, i, hi j⟩ : RigidWellOrderForest I true false)
  have inj : Function.Injective q := fun _ _ e ↦ congrArg UpperSetSigma.idx (node.inj e)
  have count := ((hd.preimage (point_injective (I := I) (f := true) (c := false))).union
      (hd.preimage inj)).insert i
  obtain ⟨j, hj⟩ := not_forall.mp (fun hs ↦
    Set.not_countable_univ (count.mono (fun x _ ↦ hs x)))
  simp only [mem_insert_iff, mem_union, mem_preimage, not_or] at hj
  have hle : (point j : RigidWellOrderForest I true false) ≤ q j := ⟨rfl, hi j⟩
  let S : Set (RigidWellOrderForest I true false) := {point j, q j}
  have hconn : IsPreconnected S := by
    intro U V hu hv _ hU hV
    have aux (W : Set (RigidWellOrderForest I true false)) (ho : IsOpen W)
        (hn : (S ∩ W).Nonempty) : q j ∈ W := by
      rcases hn with ⟨x, (rfl | hx), hm⟩
      · exact isOpen_iff_isUpperSet.mp ho hle hm
      rwa [mem_singleton_iff.mp hx] at hm
    exact ⟨q j, Or.inr rfl, aux U hu hU, aux V hv hV⟩
  have hs : S ⊆ Dᶜ := insert_subset hj.2.1 (singleton_subset_iff.mpr hj.2.2)
  have he := ht S hs hconn (show point j ∈ S from Or.inl rfl) (show q j ∈ S from Or.inr rfl)
  exact hj.1 (congrArg (fun p : UpperSetSigma I ↦ p.el.val) (node.inj he))

/-- If the index set has cardinality above `𝔠` then the forest has weight above `𝔠`. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #I) :
    ¬WeightAtMostContinuum (RigidWellOrderForest I f c) := by
  intro hw
  obtain ⟨B, hb, hc⟩ := hw.out
  have pick (i : I) : ∃ U ∈ B, (point i : RigidWellOrderForest I f c) ∈ U ∧ U ⊆ block i :=
    hb.exists_subset_of_mem_open (self_mem_Ici (a := point i)) (isOpen_cone _)
  choose g hg hp hs using pick
  have inj : Function.Injective (fun i ↦ (⟨g i, hg i⟩ : B)) := by
    intro i j h
    have he : g i = g j := congrArg Subtype.val h
    exact block_unique (x := point i) self_mem_Ici (hs j (he ▸ hp i))
  exact (h.trans_le ((mk_le_of_injective inj).trans hc)).false

/-- A forest over an uncountable index set does not satisfy the countable chain condition: the
blocks are disjoint nonempty open sets. -/
theorem not_countableChainCondition [Uncountable I] :
    ¬(∀ S : Set (Set (RigidWellOrderForest I f c)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hc := h (range block) (by
    rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_cone _, block_nonempty i⟩) (by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact disjoint_left.mpr fun _ hi hj ↦ he (congrArg _ (block_unique hi hj)))
  have inj : Function.Injective (block (I := I) (f := f) (c := c)) := by
    intro i j he
    obtain ⟨x, hx⟩ := block_nonempty (f := f) (c := c) i
    exact block_unique hx (he ▸ hx)
  have ht : Countable (range (block (I := I) (f := f) (c := c))) := hc
  have : Countable I := Function.Injective.countable
    (f := fun i : I ↦ (⟨block i, mem_range_self _⟩ : range (block (f := f) (c := c))))
    (fun _ _ he ↦ inj (congrArg Subtype.val he))
  exact Set.not_countable_univ (Set.to_countable (Set.univ : Set I))

/-- The index of the block containing a point of a forest without fork (an arbitrary index for
points of the chain). -/
noncomputable def index [Nonempty I] : RigidWellOrderForest I false c → I
  | fork h _ => by cases h
  | chain .. => Classical.choice inferInstance
  | node x => x.idx

theorem index_const [Nonempty I] {x y : RigidWellOrderForest I false c} (h : x ≤ y) :
    index x = index y := by
  cases x with
  | fork hf => cases hf
  | chain =>
    cases y with
    | chain => rfl
    | _ => exact False.elim h
  | node =>
    cases y with
    | node => exact h.1
    | _ => exact False.elim h

/-- A forest without fork over an uncountable index set is not Lindelöf: the fibres of `index`
form an uncountable open partition. -/
theorem not_lindelofSpace [Uncountable I] : ¬LindelofSpace (RigidWellOrderForest I false c) := by
  intro _
  let U (i : I) := {z : RigidWellOrderForest I false c | index z = i}
  have ho (i) : IsOpen (U i) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h hx ↦ (index_const h).symm.trans hx
  obtain ⟨s, hs, h⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨index x, rfl⟩)
  apply Set.not_countable_univ (α := I)
  refine hs.mono fun i _ ↦ ?_
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (h (mem_univ (point i)))
  exact (show i = j from he).symm ▸ hj

/-- A forest with neither fork nor chain over an uncountable index set is not separable. -/
theorem not_separableSpace [Uncountable I] :
    ¬SeparableSpace (RigidWellOrderForest I false false) := by
  intro _
  obtain ⟨s, hs, hd⟩ := exists_countable_dense (RigidWellOrderForest I false false)
  apply Set.not_countable_univ (α := I)
  refine (hs.image index).mono fun i _ ↦ ?_
  obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty (block i) (isOpen_cone _) (block_nonempty i)
  exact ⟨x, hs, (index_const (x := point i) hx).symm⟩

/-- A forest with neither fork nor chain over an infinite index set is not limit point
compact. -/
theorem not_limitPointCompact [Infinite I] :
    ¬(∀ s : Set (RigidWellOrderForest I false false), s.Infinite →
      ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x, hx⟩ := h (range point) (Set.infinite_range_of_injective point_injective)
  obtain ⟨_, ⟨hy, ⟨i, rfl⟩⟩, he⟩ :=
    accPt_iff_nhds.mp hx _ ((isOpen_cone x).mem_nhds self_mem_Ici)
  apply he
  cases x with
  | node z =>
    have hle : i ≤ z.el.val := hy.2
    exact congrArg node (UpperSetSigma.ext hy.1.symm
      (le_antisymm hle (z.el.property.trans_eq hy.1)))
  | fork h => cases h
  | chain h => cases h

/-- A forest with neither fork nor chain over an infinite index set is not pseudocompact. -/
theorem not_pseudocompactSpace [Infinite I] :
    ¬PseudocompactSpace (RigidWellOrderForest I false false) := by
  intro h
  have : Nonempty I := inferInstance
  let e := Infinite.natEmbedding I
  let r := Function.invFun e
  let g : RigidWellOrderForest I false false → ℝ := fun x ↦ (r (index x) : ℝ)
  have hg : Continuous g := by
    refine continuous_def.mpr fun U _ ↦ isOpen_iff_isUpperSet.mpr ?_
    intro x y hxy hx
    change (r (index y) : ℝ) ∈ U
    rw [← index_const hxy]
    exact hx
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range ⟨g, hg⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have he := hb (mem_range_self (point (e n)))
  change (r (e n) : ℝ) ≤ b at he
  rw [show r (e n) = n from Function.leftInverse_invFun e.injective n] at he
  exact hn.not_ge he

/-- A forest with neither fork nor chain over an uncountable index set is not hereditarily
separable. -/
theorem not_hereditarilySeparableSpace [Uncountable I] :
    ¬HereditarilySeparableSpace (RigidWellOrderForest I false false) := by
  intro h
  have := h.out Set.univ
  let e := Homeomorph.Set.univ (RigidWellOrderForest I false false)
  exact not_separableSpace (e.surjective.denseRange.separableSpace e.continuous)

/-- A forest with a chain and no fork over an uncountable index set is not hereditarily
Lindelöf. -/
theorem not_hereditarilyLindelofSpace [Uncountable I] :
    ¬HereditarilyLindelofSpace (RigidWellOrderForest I false true) :=
  fun _ ↦ not_lindelofSpace (I := I) (c := true) inferInstance

end RigidWellOrderForest

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.UpperNatRigidSum
section _Consolidated_009

/-!
# A rigid space containing `βℕ` that is not a `d`-space

Let `Up` be `ℕ` whose open sets are the upper sets, and take the sum `RigidBetaNat ⊕ Up` with the
library's rigid space `RigidBetaNat` containing `βℕ`.

* `Up` is rigid: its specialisation order is the order of `ℕ`, which has no nontrivial
  automorphism.
* The points of `Up` are characterised topologically: they have no finite open neighbourhood, and
  some other point without a finite open neighbourhood lies in each of their open neighbourhoods.
  Points of `RigidBetaNat` either have finite open neighbourhoods or are free ultrafilters, which
  are separated from all other free ultrafilters by open sets. So a homeomorphism of the sum
  preserves both summands, and is the identity on each.
* The directed set `Up` has no upper bound in the specialisation order, so the sum is not a
  `d`-space.

The declarations are in the namespace `TopologyByExample.UpperNatRigidSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UpperNatRigidSum

/-- `ℕ`, to be given the topology of upper sets. -/
def Up : Type := ℕ

/-- The identity from `ℕ`. -/
def up : ℕ → Up := id

/-- The identity to `ℕ`. -/
def down : Up → ℕ := id

instance : TopologicalSpace Up where
  IsOpen U := IsUpperSet (up ⁻¹' U)
  isOpen_univ := isUpperSet_univ
  isOpen_inter _ _ hs ht := hs.inter ht
  isOpen_sUnion _ h := by
    rw [preimage_sUnion]
    exact isUpperSet_iUnion₂ fun U hU ↦ h U hU

theorem isOpen_Up {U : Set Up} : IsOpen U ↔ IsUpperSet (up ⁻¹' U) := Iff.rfl

theorem specializes_iff {m n : ℕ} : up m ⤳ up n ↔ n ≤ m := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ h {x | n ≤ down x} (fun a b hab ha ↦ le_trans ha hab) (le_refl n), ?_⟩
  intro hnm U hU hn
  exact hU hnm hn

theorem rigidSpace_Up : RigidSpace Up := by
  refine ⟨fun φ ↦ ?_⟩
  have hmono : ∀ ψ : Up ≃ₜ Up, StrictMono fun n ↦ down (ψ (up n)) := by
    intro ψ
    refine Monotone.strictMono_of_injective (fun m n hmn ↦ ?_) fun m n h ↦ ψ.injective h
    have : up n ⤳ up m := specializes_iff.2 hmn
    exact specializes_iff.1 (this.map ψ.continuous)
  ext x
  change down (φ x) = down x
  have h1 : down x ≤ down (φ (up (down x))) := (hmono φ).id_le (down x)
  have h2 : down x ≤ down (φ.symm (up (down x))) := (hmono φ.symm).id_le (down x)
  have h3 := (hmono φ).monotone h2
  have h4 : down (φ (up (down (φ.symm (up (down x)))))) = down x := by
    change down (φ (φ.symm x)) = down x
    rw [φ.apply_symm_apply]
  exact le_antisymm (h4 ▸ h3) h1

section Invariants

variable {X : Type*} [TopologicalSpace X]

/-- The point has a finite open neighbourhood. -/
def P1 (x : X) : Prop := ∃ U, IsOpen U ∧ x ∈ U ∧ U.Finite

/-- Some other point without a finite open neighbourhood lies in every open neighbourhood. -/
def P2 (x : X) : Prop := ∃ y, y ≠ x ∧ ¬P1 y ∧ ∀ U, IsOpen U → x ∈ U → y ∈ U

/-- The combined invariant singling out the points of `Up` in the sum. -/
def T (x : X) : Prop := ¬P1 x ∧ P2 x

theorem P1_map (h : X ≃ₜ X) {x : X} (hx : P1 x) : P1 (h x) :=
  let ⟨U, hU, hxU, hUf⟩ := hx
  ⟨h '' U, h.isOpenMap U hU, mem_image_of_mem h hxU, hUf.image h⟩

theorem P1_iff (h : X ≃ₜ X) (x : X) : P1 (h x) ↔ P1 x :=
  ⟨fun H ↦ by simpa using P1_map h.symm H, P1_map h⟩

theorem T_map (h : X ≃ₜ X) {x : X} (hx : T x) : T (h x) := by
  obtain ⟨hx1, y, hyx, hy, hyU⟩ := hx
  exact ⟨(P1_iff h x).not.2 hx1, h y, h.injective.ne hyx, (P1_iff h y).not.2 hy,
    fun U hU hxU ↦ hyU (h ⁻¹' U) (hU.preimage h.continuous) hxU⟩

theorem T_iff (h : X ≃ₜ X) (x : X) : T (h x) ↔ T x :=
  ⟨fun H ↦ by simpa using T_map h.symm H, T_map h⟩

end Invariants

/-- The sum of the rigid space containing `βℕ` with `Up`. -/
abbrev S : Type := RigidBetaNat ⊕ Up

open Sum

theorem not_P1_inr (n : Up) : ¬P1 (inr n : S) := by
  rintro ⟨U, hU, hnU, hUf⟩
  have hV : IsUpperSet (up ⁻¹' (inr ⁻¹' U : Set Up)) := isOpen_Up.1 (hU.preimage continuous_inr)
  have hfin : (inr ⁻¹' U : Set Up).Finite := hUf.preimage inr_injective.injOn
  refine ((Set.Ici_infinite (down n)).image (f := up) (fun _ _ _ _ h ↦ h)) (hfin.subset ?_)
  rintro _ ⟨k, hk, rfl⟩
  exact hV hk hnU

theorem T_inr (n : Up) : T (inr n : S) := by
  refine ⟨not_P1_inr n, inr (up (down n + 1)), fun h ↦ ?_, not_P1_inr _, fun U hU hnU ↦ ?_⟩
  · exact Nat.succ_ne_self (down n) (inr_injective h)
  · exact isOpen_Up.1 (hU.preimage continuous_inr) (Nat.le_succ (down n)) hnU

theorem P1_inl_fib (p : UpperSetSigma ℕ) : P1 (inl (RigidBetaNat.fib p) : S) := by
  obtain ⟨U, hU, hpU, hUf⟩ := (RigidBetaNat.has_finite_open_iff _).2 ⟨p, rfl⟩
  exact ⟨inl '' U, isOpenMap_inl U hU, mem_image_of_mem _ hpU, hUf.image _⟩

theorem not_P2_inl_free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n}) :
    ¬P2 (inl (RigidBetaNat.free u) : S) := by
  rintro ⟨y, hyx, hy, hyU⟩
  obtain ⟨b, rfl⟩ : y ∈ range inl := hyU _ isOpen_range_inl (mem_range_self _)
  cases b with
  | fib p => exact hy (P1_inl_fib p)
  | free v =>
    have hvu : v.val ≠ u.val := fun h ↦ hyx (by rw [Subtype.ext h])
    have key : ∀ w, RigidBetaNat.emb w ∈ RigidBetaNat.liftOpen ({v.val}ᶜ) ↔ w ≠ v.val :=
      fun w ↦ by rw [← mem_preimage, RigidBetaNat.emb_preimage_liftOpen]; rfl
    obtain ⟨c, hc, hcv⟩ := hyU (inl '' RigidBetaNat.liftOpen {v.val}ᶜ)
      (isOpenMap_inl _ (RigidBetaNat.isOpen_liftOpen isOpen_compl_singleton))
      ⟨_, by rw [← RigidBetaNat.emb_free u]; exact (key _).2 hvu.symm, rfl⟩
    rw [inl_injective hcv, ← RigidBetaNat.emb_free v, key] at hc
    exact hc rfl

theorem T_iff_mem_range (x : S) : T x ↔ x ∈ range inr := by
  refine ⟨fun hT ↦ ?_, ?_⟩
  · rcases x with (a | n)
    · cases a with
      | fib p => exact absurd (P1_inl_fib p) hT.1
      | free u => exact absurd hT.2 (not_P2_inl_free u)
    · exact ⟨n, rfl⟩
  · rintro ⟨n, rfl⟩
    exact T_inr n

theorem mem_range_inl_iff (x : S) : x ∈ range inl ↔ x ∉ range inr := by
  rcases x with (a | n) <;> simp

theorem rigidSpace_S : RigidSpace S := by
  refine ⟨fun h ↦ ?_⟩
  have hr : ∀ x : S, x ∈ range inr ↔ h x ∈ range inr := fun x ↦ by
    rw [← T_iff_mem_range, ← T_iff_mem_range, T_iff]
  have hl : ∀ x : S, x ∈ range inl ↔ h x ∈ range inl := fun x ↦ by
    rw [mem_range_inl_iff, mem_range_inl_iff, hr]
  let eA := (IsEmbedding.inl (X := RigidBetaNat) (Y := Up)).toHomeomorph
  let eB := (IsEmbedding.inr (X := RigidBetaNat) (Y := Up)).toHomeomorph
  have hA := (inferInstance : RigidSpace RigidBetaNat).out (eA.trans ((h.subtype hl).trans eA.symm))
  have hB := rigidSpace_Up.out (eB.trans ((h.subtype hr).trans eB.symm))
  ext x
  rcases x with (a | n)
  · have := congrArg Subtype.val (congrArg eA (DFunLike.congr_fun hA a))
    simpa [eA] using this
  · have := congrArg Subtype.val (congrArg eB (DFunLike.congr_fun hB n))
    simpa [eB] using this

theorem specLE_inr {m n : ℕ} : SpecLE (inr (up m) : S) (inr (up n)) ↔ m ≤ n := by
  rw [specLE_iff_specializes, IsEmbedding.inr.isInducing.specializes_iff, specializes_iff]

theorem not_dSpace_S : ¬DSpace S := by
  intro hD
  obtain ⟨s, ⟨hub, -⟩, -⟩ := hD.exists_lub_and_mem_closure (range inr)
    ⟨inr (up 0), mem_range_self _⟩ (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      refine ⟨inr (up (max (down a) (down b))), mem_range_self _, ?_, ?_⟩
      · exact specLE_inr.2 (le_max_left _ _)
      · exact specLE_inr.2 (le_max_right _ _))
  rcases s with (a | m)
  · have h0 : (inr (up 0) : S) ∈ closure {inl a} := hub _ (mem_range_self _)
    have hsub : closure {(inl a : S)} ⊆ range inl :=
      isClosed_range_inl.closure_subset_iff.2 (singleton_subset_iff.2 (mem_range_self a))
    obtain ⟨b, hb⟩ := hsub h0
    exact inl_ne_inr hb
  · have := specLE_inr.1 (hub (inr (up (down m + 1))) (mem_range_self _))
    exact Nat.not_succ_le_self _ this

end TopologyByExample.UpperNatRigidSum

end

end _Consolidated_009
