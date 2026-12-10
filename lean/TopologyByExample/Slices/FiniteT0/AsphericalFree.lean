/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import Mathlib.SetTheory.Cardinal.NatCard
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homology of aspherical spaces with free fundamental groups

The graph comparison is an explicit literature input. McCord's weak comparison
with the order complex and uniqueness of CW models of a (K(G,1)) identify
the homology on each component with that of a bouquet of circles. This file
checks the implications of that comparison for torsion and Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.FinitePoset

/-- Homological comparison to a graph for finite aspherical spaces with free fundamental groups.
The rank statement uses the finite free basis of the fundamental group of a connected component. -/
def AsphericalFreeComparison : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X],
    AsphericalSpace X → ∀ (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)),
      (∀ n, Module.Free ℤ (SingularHomology ℤ X n)) ∧
      (∀ n, 2 ≤ n →
        Subsingleton (SingularHomology ℤ X n) ∧ Subsingleton (SingularHomology ℚ X n)) ∧
      (PreconnectedSpace X → ∀ x : X,
        let : IsFreeGroup (FundamentalGroup X x) := free x
        Finite (IsFreeGroup.Generators (FundamentalGroup X x)) ∧
          Module.finrank ℚ (SingularHomology ℚ X 1) =
            Nat.card (IsFreeGroup.Generators (FundamentalGroup X x)))

/-- Freeness of integral homology excludes torsion in the aspherical free case. -/
theorem torsionFreeHomology_of_aspherical_free (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let : Module.Free ℤ (SingularHomology ℤ X n) := (comparison X ha free).1 n
  let e := (Module.Free.chooseBasis ℤ (SingularHomology ℤ X n)).repr
  have hz : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
  apply e.injective
  rw [map_zero]
  refine Finsupp.ext fun i ↦ ?_
  have hi : k • e x i = 0 := by simpa only [Finsupp.smul_apply, Finsupp.zero_apply] using
    (congrArg (fun v ↦ v i) hz)
  simpa only [Finsupp.zero_apply] using (smul_eq_zero.mp hi).resolve_left hk

private theorem finrank_one_gt_one_of_nonabelian (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (hc : PreconnectedSpace X) (hn : ¬ AbelianFundamentalGroupSpace X) :
    1 < Module.finrank ℚ (SingularHomology ℚ X 1) := by
  by_contra! hb
  apply hn
  constructor
  intro x a b
  let : IsFreeGroup (FundamentalGroup X x) := free x
  obtain ⟨hfin, hrank⟩ := (comparison X ha free).2.2 hc x
  let : Finite (IsFreeGroup.Generators (FundamentalGroup X x)) := hfin
  let : Subsingleton (IsFreeGroup.Generators (FundamentalGroup X x)) :=
    Finite.card_le_one_iff_subsingleton.mp (hrank ▸ hb)
  let e := (IsFreeGroup.mulEquiv (FundamentalGroup X x)).symm
  let : IsMulCommutative (FreeGroup (IsFreeGroup.Generators (FundamentalGroup X x))) :=
    FreeGroup.isMulCommutative_iff_subsingleton.mpr inferInstance
  apply e.injective
  simpa only [map_mul] using mul_comm' (e a) (e b)

/-- A connected space in the graph comparison with nonabelian fundamental group has nonzero
Euler characteristic, since its first Betti number is at least two. -/
theorem not_eulerZero_of_aspherical_free_nonabelian (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (ha : AsphericalSpace X) (free : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (hc : PreconnectedSpace X) (hn : ¬ AbelianFundamentalGroupSpace X) :
    ¬ EulerCharacteristicZeroSpace X := by
  classical
  have hb := finrank_one_gt_one_of_nonabelian comparison ha free hc hn
  have hne : Nonempty X := by
    by_contra h
    have : IsEmpty X := not_nonempty_iff.mp h
    exact hn ⟨fun x ↦ isEmptyElim x⟩
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  let : Nonempty X := hne
  let : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have h0 : Module.finrank ℚ (SingularHomology ℚ X 0) = 1 :=
    (CWComplexes.pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq.trans
      (Module.finrank_self ℚ)
  rintro ⟨N, hvan, _, hsum⟩
  have hN : 2 ≤ N := by
    by_contra! h
    have : Subsingleton (SingularHomology ℚ X 1) := hvan 1 (by omega)
    have hz : Module.finrank ℚ (SingularHomology ℚ X 1) = 0 :=
      Module.finrank_zero_of_subsingleton
    omega
  have hsmall : (∑ n ∈ Finset.range 2,
      (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = 0 := by
    rw [← hsum]
    apply Finset.sum_subset (Finset.range_mono hN)
    intro i _ hi
    have : Subsingleton (SingularHomology ℚ X i) :=
      ((comparison X ha free).2.1 i (by simp only [Finset.mem_range] at hi; omega)).2
    simp [Module.finrank_zero_of_subsingleton]
  rw [Finset.sum_range_succ, Finset.sum_range_succ] at hsmall
  simp [h0] at hsmall
  omega

/-- A simply connected aspherical space has the homology of a point, by the graph comparison
with trivial free fundamental group. -/
theorem acyclic_of_simplyConnected_aspherical (comparison : AsphericalFreeComparison.{u})
    {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X] [SimplyConnectedSpace X]
    (ha : AsphericalSpace X) : AcyclicSpace X := by
  have free (x : X) : IsFreeGroup (FundamentalGroup X x) := by
    let : Unique (FreeGroup Empty) := uniqueOfSubsingleton 1
    let : Unique (FundamentalGroup X x) := uniqueOfSubsingleton 1
    exact IsFreeGroup.ofMulEquiv (MulEquiv.ofUnique : FreeGroup Empty ≃* FundamentalGroup X x)
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  by_cases heq : n = 1
  · subst n
    exact (simplyConnected_trivialFirstHomology (X := X)).out
  · exact ((comparison X ha free).2.1 n (by omega)).1

end TopologyByExample.FinitePoset
