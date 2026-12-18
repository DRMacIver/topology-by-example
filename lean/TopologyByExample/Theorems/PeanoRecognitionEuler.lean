/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionBranch
public import TopologyByExample.Theorems.PeanoRecognitionFundamental
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.Circle
import Mathlib.Topology.NatEmbedding

/-!
# Recognising the circle from finite-dimensional first homology

Circles inside disjoint open sets give linearly independent homology classes
in degree one. In covering dimension at most one the inverse parametrisations
extend to the ambient space, each constant outside its own open set. Thus the
extension for one circle detects its own class and kills the others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function CategoryTheory

namespace TopologyByExample.PolishSpaces

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem infinite_homology_of_retractions {R : Type} [CommRing R] [Nontrivial R]
    (a : SingularHomology R Y 1 ≃ₗ[R] R) (e : ℕ → C(Y, X)) (r : ℕ → C(X, Y)) (y : Y)
    (hs : ∀ i x, r i (e i x) = x) (hc : ∀ i j, i ≠ j → ∀ x, r i (e j x) = y) :
    ¬Module.Finite R (SingularHomology R X 1) := by
  intro h
  let c := a.symm 1
  let v (i : ℕ) := singularHomologyMap R (e i) 1 c
  let φ (i : ℕ) : SingularHomology R X 1 →ₗ[R] R :=
    a.toLinearMap.comp (singularHomologyMap R (r i) 1).hom
  have pair (i j : ℕ) : φ i (v j) = if i = j then 1 else 0 := by
    change a ((singularHomologyMap R (e j) 1 ≫ singularHomologyMap R (r i) 1) c) = _
    rw [← singularHomologyMap_comp]
    split
    · next hij =>
      subst j
      rw [show (r i).comp (e i) = ContinuousMap.id Y from ContinuousMap.ext (hs i),
        singularHomologyMap_id, ModuleCat.id_apply]
      exact a.apply_symm_apply 1
    · next hij =>
      let p : C(Y, PUnit.{u + 1}) := ContinuousMap.const Y PUnit.unit
      let q : C(PUnit.{u + 1}, Y) := ContinuousMap.const _ y
      have : Subsingleton (SingularHomology R PUnit.{u + 1} 1) :=
        totallyDisconnected_singularHomology_subsingleton R le_rfl
      have hp : singularHomologyMap R p 1 c = 0 := Subsingleton.elim _ _
      rw [show (r i).comp (e j) = q.comp p from ContinuousMap.ext (hc i j hij),
        singularHomologyMap_comp, ConcreteCategory.comp_apply, hp, map_zero, map_zero]
  apply Module.Finite.not_linearIndependent_of_infinite (R := R) v
  rw [linearIndependent_iff']
  intro s g hsum i hi
  have he := congrArg (φ i) hsum
  rw [map_sum, map_zero, Finset.sum_eq_single_of_mem i hi] at he
  · rw [map_smul, pair, ite_eq_left rfl, smul_eq_mul, mul_one] at he
    exact he
  · intro j _ hji
    rw [map_smul, pair, ite_eq_right hji.symm, smul_zero]

section Separated

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- In dimension at most one, circles in every nonempty open set force first
homology to fail finite generation over any nontrivial commutative ring. -/
theorem infinite_first_homology_of_small_circles [Nonempty X] (R : Type) [CommRing R]
    [Nontrivial R] (hall : ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ e : C(Circle, X), Injective e ∧ range e ⊆ U) :
    ¬Module.Finite R (SingularHomology R X 1) := by
  have : Infinite X := by
    obtain ⟨e, he, _⟩ := hall univ isOpen_univ univ_nonempty
    have := Circle.infinite
    exact Infinite.of_injective e he
  obtain ⟨U, hU, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  choose e he hsub using fun n ↦ hall (U n) (ho n) (hU n).nonempty
  choose r hr hconst using fun n ↦
    supported_inverse ((e n).continuous.isClosedEmbedding (he n)) (ho n) (hsub n)
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  let a := (Homeomorph.singularHomologyEquiv R b 1).trans (singularHomologyCircleEquiv R).2.1
  refine infinite_homology_of_retractions a (fun i ↦ (e i).comp b.toContinuousMap)
    (fun i ↦ b.symm.toContinuousMap.comp (r i)) (b.symm 1) ?_ ?_
  · exact fun i z ↦ (congrArg b.symm (hr i (b z))).trans (b.symm_apply_apply z)
  · intro i j hij z
    exact congrArg b.symm (hconst i (e j (b z)) fun h ↦
      disjoint_left.mp (hd hij) h (hsub j (mem_range_self _)))

/-- Small circles rule out vanishing Euler characteristic, since the first
rational homology group is infinite-dimensional. -/
theorem not_euler_of_small_circles [Nonempty X] (hall : ∀ U : Set X,
    IsOpen U → U.Nonempty → ∃ e : C(Circle, X), Injective e ∧ range e ⊆ U) :
    ¬EulerCharacteristicZeroSpace X := by
  intro h
  obtain ⟨_, _, hfin, _⟩ := h.out
  exact infinite_first_homology_of_small_circles ℚ hall (hfin 1)

section Charts

variable [SecondCountableTopology X] [BaireSpace X] [Nontrivial X] [PreconnectedSpace X]
  [LocallyPathConnectedSpace X] [HomogeneousSpace X]

/-- Finite-dimensional first homology over any field forces local real coordinates.
Finite generation over any nontrivial commutative ring suffices. -/
theorem charts_of_homogeneous_finite_first_homology (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalModels.Charts X ℝ := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have hl : ∃ (W : Set X) (p : X), IsOpen W ∧ IsPreconnected W ∧ p ∈ W ∧
      ¬IsPreconnected (W \ {p}) := by
    by_contra hn
    exact infinite_first_homology_of_small_circles R
      (fun _ ho hu ↦ (circle_inside_or_local_cut ho hu).resolve_right hn) h
  obtain ⟨W, p, ho, hc, hp, hcut⟩ := hl
  exact charts_of_homogeneous_local_cut ho hc hp hcut

/-- Vanishing Euler characteristic gives local real coordinates. -/
theorem charts_of_homogeneous_euler [h : EulerCharacteristicZeroSpace X] :
    LocalModels.Charts X ℝ := by
  obtain ⟨_, _, hfin, _⟩ := h.out
  exact charts_of_homogeneous_finite_first_homology ℚ (hfin 1)

/-- The Euler characteristic excludes the real line, so the local coordinates
already identify a circle without any compactness hypothesis. -/
theorem circle_of_homogeneous_euler_baire [h : EulerCharacteristicZeroSpace X] :
    Nonempty (X ≃ₜ Circle) := by
  refine (Characterisations.connected_oneManifold charts_of_homogeneous_euler
    (not_isEmpty_of_nonempty X)).resolve_left ?_
  rintro ⟨e⟩
  have : RationallyAcyclicSpace ℝ := CWComplexes.contractible_rationallyAcyclic
  exact CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero
    ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mp h)

end Charts

end Separated

/-- Vanishing Euler characteristic recognises the circle among nondegenerate
homogeneous Peano continua of dimension at most one. -/
theorem circle_of_homogeneous_euler [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    [DimAtMostOneSpace X] [EulerCharacteristicZeroSpace X] : Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact circle_of_homogeneous_euler_baire

end TopologyByExample.PolishSpaces
