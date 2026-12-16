/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.ComponentHomology
public import TopologyByExample.Slices.FiniteT0.BouquetClassifyingMap
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Wip.FiniteT0SmallSplittingSharp
public import TopologyByExample.Theorems.AlgebraicTopology.Hurewicz
import TopologyByExample.Crosswalk.AssertDecl

/-!
# First homology and acyclicity through twelve points

The abelianization of a free group is free abelian. The degree-one Hurewicz
isomorphism therefore gives the homology assertion of Cianci and Ottina,
*Poset splitting and minimality of finite models*, Theorem 5.7
(arXiv:1512.06088). A free group with torsion abelianization is trivial,
so rational acyclicity at this size implies simple connectivity. In the
integrally acyclic case Hurewicz then gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open Topology

variable {X : Type} [TopologicalSpace X] [T0Space X] [Finite X]

/-- Integral first homology is free abelian, including for disconnected spaces. -/
theorem firstHomology_free (hc : Nat.card X ≤ 12) :
    Module.Free ℤ (SingularHomology ℤ X 1) := by
  have : LocallyPathConnectedSpace X := by
    let : PartialOrder X := specializationOrder X
    have := FiniteT0.isUpperSet_specializationOrder X
    infer_instance
  apply FiniteT0.singularHomology_free_of_pathComponent
  intro x
  let Y := pathComponent x
  let y : Y := ⟨x, mem_pathComponent_self x⟩
  have : PathConnectedSpace Y :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have hy : Nat.card Y ≤ 12 := by
    rw [Nat.card_coe_set_eq]
    exact (Set.ncard_le_ncard (Set.subset_univ _)).trans ((Set.ncard_univ X).le.trans hc)
  have := free_t0_le_twelve hy y
  let e := (hurewiczH1 y).symm.trans
    ((IsFreeGroup.mulEquiv (FundamentalGroup Y y)).symm.abelianizationCongr.trans
      (freeGroupAbelianizationEquiv _))
  let f : SingularHomology ℤ Y 1 ≃ₗ[ℤ] (IsFreeGroup.Generators (FundamentalGroup Y y) →₀ ℤ) :=
    e.toAdditive.toIntLinearEquiv
  exact Module.Free.of_equiv f.symm

/-- A nonzero integral first homology class of finite order needs thirteen points. -/
theorem thirteen_of_firstHomology_torsion {x : SingularHomology ℤ X 1}
    (hx : x ≠ 0) {n : ℕ} (hn : n ≠ 0) (h : n • x = 0) : 13 ≤ Nat.card X := by
  by_contra! small
  have := firstHomology_free (X := X) (by omega)
  have := HasUniqueDiv.of_isTorsionFree ℤ (SingularHomology ℤ X 1)
  exact hx ((smul_eq_zero.mp h).resolve_left hn)

/-- Rational acyclicity forces simple connectivity on at most twelve points. -/
theorem simplyConnected_of_rationallyAcyclic [h : RationallyAcyclicSpace X]
    (hc : Nat.card X ≤ 12) : SimplyConnectedSpace X := by
  have := h.pathConnected
  apply simplyConnected_of_freeFundamentalGroup_of_abelianization_torsion (free_t0_le_twelve hc)
  intro x a
  let e := hurewiczH1 x
  obtain ⟨k, hk, h₀⟩ := FiniteT0.rationallyAcyclic_firstHomology_torsion (e a).toAdd
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨k, Nat.pos_of_ne_zero hk, e.injective ?_⟩
  rw [map_pow, map_one]
  exact h₀

/-- Every acyclic nonaspherical finite T₀ space has at least thirteen points. -/
theorem thirteen_of_acyclic_not_aspherical [ha : AcyclicSpace X]
    (hn : ¬ AsphericalSpace X) : 13 ≤ Nat.card X := by
  by_contra! small
  have := ha.pathConnected
  have : TrivialFirstHomologySpace X := ⟨ha.vanish 1 (by decide)⟩
  apply hn
  apply hurewiczAcyclic X ha
  apply simplyConnectedSpace_of_subsingleton_fundamentalGroup
  intro x
  have := free_t0_le_twelve (X := X) (by omega) x
  have := FiniteT0.abelianization_subsingleton_of_trivialFirstHomology X x
  exact subsingleton_of_finite_abelianization_of_isFreeGroup _

assert_standard_axioms firstHomology_free
assert_standard_axioms thirteen_of_firstHomology_torsion
assert_standard_axioms simplyConnected_of_rationallyAcyclic
assert_standard_axioms thirteen_of_acyclic_not_aspherical

open Pi1Cert.Examples

/-- The first integral homology group of the thirteen-point plane has order two. -/
theorem plane_firstHomology_order :
    Nat.card (SingularHomology ℤ projectivePlaneCode.Space 1) = 2 := by
  have := projectivePlane_pathConnectedSpace
  let x := projectivePlaneTree.rootPoint projectivePlaneTree_check
  have ab := projectivePlane_pi1Values.abelianFundamentalGroup.mpr rfl
  let : CommGroup (FundamentalGroup projectivePlaneCode.Space x) := { mul_comm := ab.out x }
  let e := Group.Abelianization.equivOfComm.trans (hurewiczH1 x)
  exact (Nat.card_congr e.toEquiv).symm.trans plane_group_order

/-- Thirteen points are necessary and sufficient for torsion in integral first homology. -/
theorem least_firstHomology_torsion :
    IsLeast {n : ℕ | ∃ (Y : Type) (_ : TopologicalSpace Y), Finite Y ∧ T0Space Y ∧
      Nat.card Y = n ∧ ∃ x : SingularHomology ℤ Y 1, x ≠ 0 ∧ ∃ k : ℕ, k ≠ 0 ∧ k • x = 0} 13 := by
  constructor
  · refine ⟨projectivePlaneCode.Space, inferInstance, inferInstance, inferInstance,
      VoltagePlane.card_base, ?_⟩
    have := Nat.finite_of_card_ne_zero (ne_of_eq_of_ne plane_firstHomology_order (by decide))
    have : Nontrivial (SingularHomology ℤ projectivePlaneCode.Space 1) :=
      Finite.one_lt_card_iff_nontrivial.mp (by rw [plane_firstHomology_order]; decide)
    obtain ⟨x, hx⟩ := exists_ne (0 : SingularHomology ℤ projectivePlaneCode.Space 1)
    refine ⟨x, hx, 2, by decide, ?_⟩
    rw [← plane_firstHomology_order]
    exact card_nsmul_eq_zero'
  · rintro n ⟨Y, t, hf, ht, rfl, x, hx, k, hk, h⟩
    exact thirteen_of_firstHomology_torsion hx hk h

/-- The same plane has least size among rationally acyclic finite T₀ spaces
that are not simply connected. -/
theorem least_rationallyAcyclic_not_simplyConnected :
    IsLeast {n : ℕ | ∃ (Y : Type) (_ : TopologicalSpace Y), Finite Y ∧ T0Space Y ∧
      Nat.card Y = n ∧ RationallyAcyclicSpace Y ∧ ¬ SimplyConnectedSpace Y} 13 := by
  constructor
  · exact ⟨projectivePlaneCode.Space, inferInstance, inferInstance, inferInstance,
      VoltagePlane.card_base, VoltagePlane.rationallyAcyclic,
      fun h ↦ Bool.false_ne_true (projectivePlane_pi1Values.simplyConnected.mp h)⟩
  · rintro n ⟨Y, t, hf, ht, rfl, hr, h⟩
    by_contra! hn
    exact h (simplyConnected_of_rationallyAcyclic (by omega))

assert_standard_axioms least_firstHomology_torsion
assert_standard_axioms least_rationallyAcyclic_not_simplyConnected

end TopologyByExample.FinitePoset.SmallSplitting
