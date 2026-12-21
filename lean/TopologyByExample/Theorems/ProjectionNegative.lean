/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionEuler
public import TopologyByExample.Theorems.SparseTwin029
public import TopologyByExample.Theorems.SparseTwin034
public import TopologyByExample.Theorems.SuspensionOrbits
import TopologyByExample.Theorems.BinaryCW

/-!
# Compact simply connected CW complexes with prescribed Euler characteristic

The two open cones in a suspension are contractible and their intersection
is homotopy equivalent to the original space. Thus suspension takes an
Euler characteristic of `z` to `2 - z`. Starting with a nonempty finite
discrete space and suspending twice gives positive Euler characteristics.
A third suspension gives the negative ones. All these spaces have
torsion-free integral homology and finitely many homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample.IndependentProjection

open CWComplexes CWSuspension

/-- A finite alternating sum cutting off where rational homology vanishes
is equivalent to the stable value of the partial sums. -/
theorem hasEuler_iff_over_rat {X : Type*} [TopologicalSpace X] {z : ℤ} :
    HasEuler X z ↔ HasEulerOver ℚ X z := by
  constructor
  · rintro ⟨N, hv, hf, hs⟩
    refine ⟨hf, eventually_atTop.mpr ⟨N, hv⟩, ?_⟩
    filter_upwards [eventually_ge_atTop N] with n hn
    unfold partialEuler
    rw [← hs]
    symm
    refine Finset.sum_subset (Finset.range_mono (Nat.le_succ_of_le hn)) fun i _ hi ↦ ?_
    have := hv i (le_of_not_gt (mt Finset.mem_range.mpr hi))
    simp [Module.finrank_zero_of_subsingleton]
  · intro h
    obtain ⟨N, hN⟩ := eventually_atTop.mp (h.value.and h.bounded)
    exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, h.finite, (hN N le_rfl).1⟩

private theorem contractible_euler (X : Type) [TopologicalSpace X] [ContractibleSpace X] :
    HasEulerOver ℚ X 1 := by
  have := contractible_acyclic (X := X)
  have := acyclic_rationallyAcyclic (X := X)
  exact HasEulerOver.of_acyclic

/-- Mayer–Vietoris additivity on the open cones computes the Euler characteristic. -/
theorem HasEuler.suspension {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] {z : ℤ} (h : HasEuler X z) : HasEuler (CWSuspension X) (2 - z) := by
  have := lower_contractible (X := X)
  have := upper_contractible (X := X)
  apply hasEuler_iff_over_rat.mpr
  exact HasEulerOver.union (open_away 1) (open_away 0) cover
    (contractible_euler _) (contractible_euler _)
    (HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ middleEquiv)
      (hasEuler_iff_over_rat.mp h))

/-- The first homology of the suspension embeds in the zeroth homology of
the overlap. Higher homology shifts up by one degree. -/
theorem torsionFree_suspension {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] (h : TorsionFreeHomologySpace X) :
    TorsionFreeHomologySpace (CWSuspension X) := by
  refine ⟨fun n x k hk he ↦ ?_⟩
  match n with
  | 0 => exact singularHomology_zero_torsionFree x k hk he
  | 1 =>
    have := lower_contractible (X := X)
    have := upper_contractible (X := X)
    apply mayerVietoris_boundary_zero_injective_of_contractible_cover ℤ
      (open_away 1) (open_away 0) cover
    rw [map_zero]
    exact singularHomology_zero_torsionFree _ k hk (by rw [← map_nsmul, he, map_zero])
  | n + 2 =>
    let e := shift (X := X) ℤ (Nat.succ_pos n)
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, he, map_zero])

/-- Suspension gives a simply connected compact CW complex and transforms
the Euler characteristic by reflection in one. -/
theorem suspension_cw {X : Type} [TopologicalSpace X] [h : CWComplexSpace X]
    [CompactSpace X] [PathConnectedSpace X] {z : ℤ}
    (ht : TorsionFreeHomologySpace X) (he : HasEuler X z) :
    CWComplexSpace (CWSuspension X) ∧ CompactSpace (CWSuspension X) ∧
      SimplyConnectedSpace (CWSuspension X) ∧ TorsionFreeHomologySpace (CWSuspension X) ∧
      HasEuler (CWSuspension X) (2 - z) := by
  have := h.t2
  obtain ⟨c⟩ := h.cw
  let := c
  exact ⟨CWSuspension.cw, inferInstance, CWSuspension.simplyConnected,
    torsionFree_suspension ht, he.suspension⟩

/-- Suspending a finite discrete space gives a graph with two vertices
and one edge per point. -/
theorem bouquet_data (r : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
    FinitelyManyOrbitsSpace X ∧ CWComplexSpace X ∧ CompactSpace X ∧ PathConnectedSpace X ∧
      TorsionFreeHomologySpace X ∧ HasEuler X (1 - (r : ℤ)) := by
  let X := Fin (r + 1)
  have ht : TorsionFreeHomologySpace X := by
    refine ⟨fun n x k hk he ↦ ?_⟩
    cases n with
    | zero => exact singularHomology_zero_torsionFree x k hk he
    | succ n =>
      have := totallyDisconnected_singularHomology_subsingleton ℤ (X := X) (Nat.succ_pos n)
      exact Subsingleton.elim _ _
  have : FinitelyManyOrbitsSpace X := ⟨inferInstance⟩
  refine ⟨CWSuspension X, inferInstance, suspension_finitelyManyOrbits, ?_, inferInstance,
    ?_, torsionFree_suspension ht, ?_⟩
  · obtain ⟨c⟩ := (discrete_cwComplexSpace (X := X)).cw
    let := c
    exact CWSuspension.cw
  · have := lower_contractible (X := X)
    have := upper_contractible (X := X)
    rw [pathConnectedSpace_iff_univ, ← CWSuspension.cover (X := X)]
    refine IsPathConnected.union (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
      (isPathConnected_iff_pathConnectedSpace.mpr inferInstance) ?_
    exact Set.nonempty_coe_sort.mp ⟨middle.symm (0, ⟨1 / 2, by norm_num, by norm_num⟩)⟩
  · have he : HasEuler X (Nat.card X) := hasEuler_iff_over_rat.mpr HasEulerOver.of_discrete
    rw [show 1 - (r : ℤ) = 2 - (Nat.card X : ℤ) by simp [X]; omega]
    exact he.suspension

/-- A second suspension gives simply connected examples of every Euler
characteristic at least two. -/
theorem positive_cw_orbits (n : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
    FinitelyManyOrbitsSpace X ∧ CWComplexSpace X ∧ CompactSpace X ∧ SimplyConnectedSpace X ∧
      TorsionFreeHomologySpace X ∧ HasEuler X ((n : ℤ) + 2) := by
  obtain ⟨X, tx, ho, cwX, hX, hp, ht, he⟩ := bouquet_data (n + 1)
  have := cwX.t2
  rw [show (n : ℤ) + 2 = 2 - (1 - (↑(n + 1 : ℕ) : ℤ)) by omega]
  exact ⟨CWSuspension X, inferInstance, suspension_finitelyManyOrbits, suspension_cw ht he⟩

/-- A third suspension gives simply connected examples of every negative
Euler characteristic. -/
theorem negative_cw_orbits (n : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
    FinitelyManyOrbitsSpace X ∧ CWComplexSpace X ∧ CompactSpace X ∧ SimplyConnectedSpace X ∧
      TorsionFreeHomologySpace X ∧ HasEuler X (-(n : ℤ) - 1) := by
  obtain ⟨X, tx, ho, cwX, hX, hp, ht, he⟩ := positive_cw_orbits (n + 1)
  have := cwX.t2
  rw [show -(n : ℤ) - 1 = 2 - ((↑(n + 1 : ℕ) : ℤ) + 2) by omega]
  exact ⟨CWSuspension X, inferInstance, suspension_finitelyManyOrbits, suspension_cw ht he⟩

/-- Simply connected corrections for any Euler characteristic at least two. -/
theorem positive_cw (n : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
    CWComplexSpace X ∧ CompactSpace X ∧ SimplyConnectedSpace X ∧
      TorsionFreeHomologySpace X ∧ HasEuler X ((n : ℤ) + 2) := by
  obtain ⟨X, tx, _, h⟩ := positive_cw_orbits n
  exact ⟨X, tx, h⟩

/-- Simply connected corrections for any negative Euler characteristic. -/
theorem negative_cw (n : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X),
    CWComplexSpace X ∧ CompactSpace X ∧ SimplyConnectedSpace X ∧
      TorsionFreeHomologySpace X ∧ HasEuler X (-(n : ℤ) - 1) := by
  obtain ⟨X, tx, _, h⟩ := negative_cw_orbits n
  exact ⟨X, tx, h⟩

end TopologyByExample.IndependentProjection
