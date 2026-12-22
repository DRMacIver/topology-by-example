/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicDouble
public import TopologyByExample.Theorems.ProjectionEuler
import TopologyByExample.Spaces.TowerEulerTransfer
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Euler characteristic of the dyadic double

The only nonzero rational homology groups are in degrees zero and two.
Each has rank one even though the integral group in degree two is
not finitely generated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DyadicDouble

open CWComplexes IndependentProjection

/-- The double has the rational Betti numbers of a two-sphere. -/
theorem euler : IndependentProjection.HasEuler Space 2 := by
  have := pathConnected
  have := middle_path
  have := base_acyclic
  have hq : RationallyAcyclicSpace Base := acyclic_rationallyAcyclic
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Space) ℚ
  have h₁ := OpenDouble.first_subsingleton f ℚ (hq.vanish 1 le_rfl)
  obtain ⟨e⟩ := CircleTower.rational_one (tower 1)
  let e₂ := (OpenDouble.homologyShift f ℚ hq.vanish 1 le_rfl).trans e
  have hv (n : ℕ) (hn : 3 ≤ n) : Subsingleton (SingularHomology ℚ Space n) := by
    obtain _ | _ | k := n
    · omega
    · omega
    obtain ⟨a⟩ := tower (k + 1)
    have := CircleTower.vanish ℚ (k + 1) (by omega)
    exact ((OpenDouble.homologyShift f ℚ hq.vanish (k + 1) (Nat.succ_pos k)).trans
      (rationalHomologyEquivOfIntegral k a)).injective.subsingleton
  refine ⟨3, hv, ?_, ?_⟩
  · rintro (_ | _ | _ | n)
    · exact Module.Finite.equiv e₀.symm
    · change Subsingleton (SingularHomology ℚ Space 1) at h₁
      infer_instance
    · exact Module.Finite.equiv e₂.symm
    · have := hv (n + 3) (by omega)
      infer_instance
  · change Subsingleton (SingularHomology ℚ Space 1) at h₁
    norm_num [Finset.sum_range_succ, e₀.finrank_eq, e₂.finrank_eq,
      Module.finrank_self, Module.finrank_zero_of_subsingleton]

theorem finiteRational : FiniteRationalHomology Space :=
  exists_hasEuler_iff.mp ⟨2, euler⟩

theorem not_eulerZero : ¬ EulerCharacteristicZeroSpace Space :=
  fun h ↦ (by decide : (2 : ℤ) ≠ 0) (euler.unique (hasEuler_zero_iff.mpr h))

end TopologyByExample.DyadicDouble
