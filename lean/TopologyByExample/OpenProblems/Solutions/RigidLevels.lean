/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Theorems.RigidTests
import TopologyByExample.Spaces.LeafBundle012
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03

/-!
# A rigid weak Hausdorff space failing well-filteredness

Applying the rigid envelope to the evaluation levels preserves both
weak Hausdorffness and the failure of well-filteredness. Its homeomorphism
group is trivial. Thus the same example answers both questions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems

open FrontierMined HomeoGroups Spaces.RigidEnvelope

private theorem levels_size : #EvaluationLevels.Space ≤ 2 ^ 𝔠 := by
  have hi : #EvaluationLevels.Stage = ℵ₁ := by
    change #(Ordinal.omega (0 + 1)).ToType = _
    rw [mk_toType, Ordinal.card_omega, zero_add]
  have hf : #EvaluationLevels.Fibre ≤ 2 ^ 𝔠 := by
    change #((ℕ → Option ℚ) → Option ℚ) ≤ _
    simp only [mk_arrow, lift_id, mk_eq_aleph0, aleph0_power_aleph0]
    calc (ℵ₀ : Cardinal.{0}) ^ 𝔠 ≤ (2 ^ ℵ₀) ^ 𝔠 :=
          Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
      _ = 2 ^ 𝔠 := by
        rw [← Cardinal.power_mul, Cardinal.mul_eq_right aleph0_le_continuum
          aleph0_le_continuum aleph0_ne_zero]
  refine (mk_le_of_injective (f := fun x : EvaluationLevels.Space ↦ (x.rank, x.val))
    (by rintro ⟨a,b⟩ ⟨c,d⟩ h; simpa using h)).trans ?_
  rw [mk_prod, lift_id, lift_id, hi]
  exact (mul_le_mul' (aleph_one_le_continuum.trans (cantor _).le) hf).trans_eq
    (mul_eq_self (aleph0_le_continuum.trans (cantor _).le))

local instance : Fact (#EvaluationLevels.Space ≤ 2 ^ 𝔠) := ⟨levels_size⟩

local instance : WeakHausdorffSpace EvaluationLevels.Space := EvaluationLevels.weak

local instance : T1Space EvaluationLevels.Space := t1_of_weakHausdorff

private theorem levels_fail : ¬WellFilteredSpace (Space EvaluationLevels.Space) :=
  fun _ ↦ EvaluationLevels.fails wellFiltered_base

/-- The rigid envelope of the evaluation levels is weak Hausdorff and fails KC. -/
public theorem op11487 : RankedTriple0941 := by
  let X := Space EvaluationLevels.Space
  have : FiniteHomeomorphismGroup X := rigid_finiteHomeomorphismGroup
  exact ⟨X, inferInstance, fun _ ↦ levels_fail wellFilteredSpace_of_kcSpace,
    finiteHomeomorphismGroup_torsionHomeomorphismGroup, weakHausdorff⟩

/-- The same envelope is k₂-Hausdorff and fails well-filteredness. -/
public theorem op11491 : RankedTriple0963 := by
  let X := Space EvaluationLevels.Space
  have : WeakHausdorffSpace X := weakHausdorff
  exact ⟨X, inferInstance, rigid_abelianHomeomorphismGroup, EvaluationGlue.k_two, levels_fail⟩

end TopologyByExample.OpenProblems
