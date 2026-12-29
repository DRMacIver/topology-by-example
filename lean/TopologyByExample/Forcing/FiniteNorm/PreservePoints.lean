/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Proper
public import TopologyByExample.Forcing.FiniteNorm.Tests
public import TopologyByExample.Forcing.MeasuredModel.Param

/-!
# Keeping a point off narrow tests

Only the tests at one sequence of lengths need to be read. The number of possibilities
at each place is narrow, even after combining the possibilities from all earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionTight PointKept MeasuredModel CreatureQSet
open MeasuredQSet (Narrow narrow_two_pow narrow_two_pow_sqrt)
open RandomGuess (OneStepR)

private theorem double_le (n : ℕ) : n + n ≤ 2 ^ n := by
  cases n with
  | zero => simp
  | succ n =>
    rw [pow_succ]
    have : n < 2 ^ n := Nat.lt_two_pow_self
    omega

/-- The logarithms of the numbers of points form a narrow sequence. -/
theorem narrow_k : Narrow Num.k := by
  refine narrow_two_pow_sqrt.mono (.of_forall fun j ↦ ?_)
  rw [Num.k_eq]
  refine Nat.pow_le_pow_right two_pos (Nat.le_sqrt.mpr ?_)
  unfold height
  rw [← pow_add]
  exact Nat.pow_le_pow_right two_pos (double_le _)

/-- The one-step preservation property for tests of length `k m`. -/
theorem fkPoset_preservesPoints {M : CTM.{u}} {x : ℕ → Bool} {l z : ZFSet.{u}}
    (hx : {i | x i = true} ∈ reals M.carrier) (hl : l ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier l) (h1 : aleph1In M.carrier ∈ l) :
    OneStepR M (pointSystem x) (rates Num.k) (fkPoset M.carrier)
      (ZFSet.pair (ZFSet.pair z inclusions) (heredCardLtIn M.carrier l)) := by
  have hn : Narrow Nat.succ := (narrow_two_pow 1).mono (.of_forall fun j ↦ by
    rw [pow_one]
    exact (Nat.le_succ _).trans Nat.lt_two_pow_self.le)
  intro θ N W D r g c n
  refine (readsTables_fkPoset hx).point_pair (z₀ := z)
    (fun _ hρ ↦ ⟨finite_rate hρ, ?_⟩)
    fkPoset_isProper hx hl hr h1
  exact merge_rate_of_narrow (hn.mul (hn.mul narrow_k)) hρ

end TopologyByExample.Forcing.FiniteNorm
