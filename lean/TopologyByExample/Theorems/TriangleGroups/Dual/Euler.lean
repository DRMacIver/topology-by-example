/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Homology
public import TopologyByExample.Theorems.SparseTwin030
import TopologyByExample.Theorems.HomologyRank
import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Euler characteristic from the integral groups

A path-connected compact CW complex with the indicated integral
homology has Euler characteristic two plus its second Betti number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Homology

open Filter Module CWComplexes

variable {X : Type} [TopologicalSpace X]

theorem fourth_rank (h : Homology X) : finrank ℚ (SingularHomology ℚ X 4) = 1 := by
  obtain ⟨e⟩ := h.fourth
  exact (finrank_rational_eq_integral X 3).trans (e.finrank_eq.trans (finrank_self ℤ))

theorem not_rational (h : Homology X) : ¬RationallyAcyclicSpace X := by
  intro q
  have := q.vanish 4 (by decide)
  exact Nat.zero_ne_one (finrank_zero_of_subsingleton.symm.trans h.fourth_rank)

variable [PathConnectedSpace X] [CompactSpace X] [CWComplexSpace X]

theorem euler (h : Homology X) :
    HasEuler X (2 + (finrank ℚ (SingularHomology ℚ X 2) : ℤ)) := by
  obtain ⟨d, hd⟩ := Lefschetz.cw_finite_homology X
  refine ⟨fun n ↦ (hd n).1, (eventually_gt_atTop d).mono (fun n hn ↦ (hd n).2 hn),
    (eventually_ge_atTop 4).mono ?_⟩
  intro n hn
  induction n, hn using Nat.le_induction with
  | base =>
    have := h.first.out
    have := h.third
    have one : finrank ℚ (SingularHomology ℚ X 1) = 0 :=
      (finrank_rational_eq_integral X 0).trans finrank_zero_of_subsingleton
    have three : finrank ℚ (SingularHomology ℚ X 3) = 0 :=
      (finrank_rational_eq_integral X 2).trans finrank_zero_of_subsingleton
    have zero := (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq
    norm_num [partialEuler, Finset.sum_range_succ, zero, one, three, h.fourth_rank]
    omega
  | succ n hn ih =>
    have := h.high (n + 1) (by omega)
    rw [partialEuler, Finset.sum_range_succ, finrank_rational_eq_integral,
      finrank_zero_of_subsingleton, Nat.cast_zero, mul_zero, add_zero]
    exact ih

theorem not_eulerZero (h : Homology X) : ¬EulerCharacteristicZeroSpace X := by
  intro e
  have := (HasEulerOver.zero_iff h.euler).mp e
  omega

assert_standard_axioms euler
assert_standard_axioms not_eulerZero

end TopologyByExample.TriangleGroups.Dual.Homology
