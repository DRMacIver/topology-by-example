/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Data
public import TopologyByExample.Spaces.PolygonCover.Homology.Integral
public import TopologyByExample.Spaces.PolygonCover.FixedPoint
import TopologyByExample.Theorems.SparseTwin030

/-!
# The pentagon-heptagon small cover

This closed aspherical four-manifold has Euler characteristic three
and first homology torsion. Every continuous self-map has a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Module

namespace TopologyByExample.PolygonCover

open CWComplexes

attribute [local instance] connected cw

theorem nonempty : Nonempty Space := ⟨base⟩

theorem preconnected : PreconnectedSpace Space := inferInstance

/-- Upper bounds on all positive rational Betti numbers. -/
theorem rational_bounds :
    Subsingleton (SingularHomology ℚ Space 1) ∧
    finrank ℚ (SingularHomology ℚ Space 2) ≤ 2 ∧
    ∀ n, 2 < n → Subsingleton (SingularHomology ℚ Space n) :=
  ⟨rational_one, rational_two, rational_high⟩

/-- The second Betti number and the restriction on the second trace. -/
theorem second_trace (f : C(Space, Space)) :
    finrank ℚ (SingularHomology ℚ Space 2) = 2 ∧
      LinearMap.trace ℚ _ (singularHomologyMap ℚ f 2).hom ≠ -1 := by
  have := ((Lefschetz.cw_finite_homology Space).choose_spec 2).1
  exact criterion.some.rank_trace rational_two f

theorem rank : finrank ℚ (SingularHomology ℚ Space 2) = 2 :=
  (second_trace (ContinuousMap.id Space)).1

theorem not_rational : ¬RationallyAcyclicSpace Space := by
  intro h
  have := h.vanish 2 one_le_two
  exact (show (0 : ℕ) ≠ 2 by decide) (finrank_zero_of_subsingleton.symm.trans rank)

/-- The Euler characteristic is three. -/
theorem euler : HasEuler Space 3 := by
  refine ⟨fun n ↦ ((Lefschetz.cw_finite_homology Space).choose_spec n).1,
    (eventually_gt_atTop 2).mono rational_high, (eventually_ge_atTop 2).mono ?_⟩
  intro n hn
  induction n, hn using Nat.le_induction with
  | base =>
    have := rational_one
    rw [partialEuler, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
      (pathConnectedSingularHomologyZeroEquiv (X := Space) ℚ).finrank_eq, finrank_self,
      finrank_zero_of_subsingleton, rank]
    norm_num
  | succ n hn ih =>
    have := rational_high (n + 1) (by omega)
    rw [partialEuler, Finset.sum_range_succ, finrank_zero_of_subsingleton, Nat.cast_zero,
      mul_zero, add_zero]
    exact ih

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space :=
  fun h ↦ (show (3 : ℤ) ≠ 0 by decide) ((HasEulerOver.zero_iff euler).mp h)

/-- Every continuous self-map has a fixed point. -/
theorem fixedPoint : FixedPointProperty Space :=
  criterion.some.fixedPoint rational_two rational_one rational_high

assert_standard_axioms manifold
assert_standard_axioms aspherical
assert_standard_axioms torsion
assert_standard_axioms euler
assert_standard_axioms fixedPoint

end TopologyByExample.PolygonCover
