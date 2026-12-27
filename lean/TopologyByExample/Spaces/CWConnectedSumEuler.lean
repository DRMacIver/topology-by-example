/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumHomology
public import TopologyByExample.Theorems.SparseTwin030

/-!
# Betti numbers and Euler characteristic of the connected sum

The five Betti numbers in degrees zero through four are all one, over
every field. The Euler characteristic is therefore one, and the first
integral homology is infinite cyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Module

namespace TopologyByExample.CWConnectedSum.Projective

open CWManifolds CWComplexes

/-- Homology has one generator up through degree four and vanishes above. -/
theorem homology (R : Type) [CommRing R] (n : ℕ) :
    (n ≤ 4 → Nonempty (SingularHomology R M n ≃ₗ[R] R)) ∧
      (4 < n → Subsingleton (SingularHomology R M n)) :=
  ⟨fun h ↦ ⟨homologyEquiv R n h⟩, vanish R n⟩

/-- The first integral homology is infinite cyclic, in particular nonzero. -/
theorem notTrivialFirst : ¬TrivialFirstHomologySpace M := by
  intro h
  have := h.out
  have : Subsingleton ℤ := (homologyEquiv ℤ 1 (by decide)).surjective.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

/-- There is no integral torsion in any degree. -/
theorem free : TorsionFreeHomologySpace M := by
  refine ⟨fun n ↦ ?_⟩
  by_cases hn : n ≤ 4
  · exact torsionFree_of_linearEquiv_int (homologyEquiv ℤ n hn)
  · exact torsionFree_of_subsingleton (vanish ℤ n (not_le.mp hn))

variable (K : Type) [Field K]

/-- The Betti numbers in every characteristic. -/
theorem rank (n : ℕ) : finrank K (SingularHomology K M n) = if n ≤ 4 then 1 else 0 := by
  split
  · exact (homologyEquiv K n ‹n ≤ 4›).finrank_eq.trans (Module.finrank_self K)
  · have := vanish K n (by omega)
    exact Module.finrank_zero_of_subsingleton

/-- Each Betti number is at most one. -/
theorem rank_le (n : ℕ) : finrank K (SingularHomology K M n) ≤ 1 := by
  rw [rank]
  split <;> decide

/-- The alternating sum in degrees zero through four is one. -/
theorem euler : HasEulerOver K M 1 := by
  refine ⟨fun n ↦ ?_, ?_, ?_⟩
  · by_cases hn : n ≤ 4
    · exact Module.Finite.equiv (homologyEquiv K n hn).symm
    · have := vanish K n (not_le.mp hn)
      exact module_finite_of_subsingleton K _
  · filter_upwards [eventually_gt_atTop 4] with n hn
    exact vanish K n hn
  · filter_upwards [eventually_ge_atTop 4] with n hn
    induction n, hn using Nat.le_induction with
    | base => norm_num [partialEuler, Finset.sum_range_succ, rank]
    | succ m hm ih =>
      rw [partialEuler, Finset.sum_range_succ, ← partialEuler, ih, rank,
        ite_eq_right (by omega : ¬m + 1 ≤ 4)]
      simp

/-- Nonvanishing of the Euler characteristic. -/
theorem nonzero : ¬EulerCharacteristicZeroSpace M :=
  fun h ↦ one_ne_zero ((HasEulerOver.zero_iff (euler ℚ)).mp h)

end TopologyByExample.CWConnectedSum.Projective
