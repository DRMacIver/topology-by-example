/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Finishing all but finitely many coordinate paths at each positive time

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

/-- Traverse the nth path at speed n+1 and wait at its endpoint. -/
def speed (n : ℕ) (t : unitInterval) : unitInterval :=
  projIcc (0 : ℝ) 1 zero_le_one (t.val * (n + 1 : ℝ))

theorem continuous_speed (n) : Continuous (speed n) :=
  (continuous_projIcc (h := zero_le_one)).comp (continuous_subtypeVal.mul continuous_const)

@[simp]
theorem speed_zero (n) : speed n 0 = 0 := by simp [speed]

@[simp]
theorem speed_one (n) : speed n 1 = 1 := by simp [speed]

theorem speed_finite (t : unitInterval) (ht : t ≠ 0) : {n | speed n t ≠ 1}.Finite := by
  have h : 0 < t.val := lt_of_le_of_ne t.property.1 fun he ↦ ht (Subtype.ext he.symm)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt h
  refine (finite_Iio m).subset fun n hn ↦ mem_Iio.mpr <| lt_of_not_ge fun hmn ↦ hn ?_
  apply projIcc_eq_one.mpr
  exact ((div_lt_iff₀ (by positivity : (0 : ℝ) < m + 1)).mp hm).le.trans
    (mul_le_mul_of_nonneg_left (add_le_add_left (Nat.cast_le.mpr hmn) _) h.le)

end TopologyByExample.SparseCube
