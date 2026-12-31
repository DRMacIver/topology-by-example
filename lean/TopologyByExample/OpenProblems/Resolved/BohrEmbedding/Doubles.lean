/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Maps

/-!
# Doubles in a countable direct sum of cyclic groups

The subgroup used for the retraction obstruction can be parametrized
by finite binary vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open Finsupp

/-- A direct sum of cyclic groups of order four. -/
abbrev Four (I : Type) := I →₀ ZMod 4

/-- A direct sum of cyclic groups of order two. -/
abbrev Two (I : Type) := I →₀ ZMod 2

variable {I : Type}

theorem four_killed (x : Four I) : 4 • x = 0 := by
  ext i
  exact (by decide : ∀ a : ZMod 4, 4 • a = 0) (x i)

theorem two_killed (x : Two I) : 4 • x = 0 := by
  ext i
  exact (by decide : ∀ a : ZMod 2, 4 • a = 0) (x i)

/-- One of the natural generators for the subgroup of doubles. -/
def vector (i : I) : Four I := single i 2

theorem vector_injective : Injective (vector (I := I)) := by
  intro i j he
  by_contra h
  have he' := DFunLike.congr_fun he i
  rw [vector, vector, single_eq_same, single_eq_of_ne h] at he'
  exact (by decide : (2 : ZMod 4) ≠ 0) he'

/-- Identify the two-element group with the doubles in the four-element group. -/
def bit : ZMod 2 →+ ZMod 4 where
  toFun x := if x = 0 then 0 else 2
  map_zero' := by decide
  map_add' := by decide

/-- Regard a binary vector as a vector of doubles. -/
def doubles : Two ℕ →+ Four ℕ := mapRange.addMonoidHom bit

theorem doubles_apply (x : Two ℕ) (n : ℕ) : doubles x n = if x n = 0 then 0 else 2 := rfl

theorem doubles_sum (x : Two ℕ) : doubles x = ∑ n ∈ x.support, vector n := by
  calc
    doubles x = ∑ n ∈ x.support, doubles (single n (x n)) := by
      rw [← map_sum]
      exact congrArg doubles (sum_single x).symm
    _ = _ := by
      refine Finset.sum_congr rfl fun n hn ↦ ?_
      change mapRange bit bit.map_zero (single n (x n)) = _
      rw [mapRange_single, show bit (x n) = 2 from ite_eq_right (mem_support_iff.mp hn)]
      rfl

theorem doubles_infinite : Infinite doubles.range := by
  let e n := doubles.rangeRestrict (single n 1)
  have he (n : ℕ) : (e n).val = vector n := by
    change mapRange bit bit.map_zero (single n 1) = _
    rw [mapRange_single, show bit 1 = 2 by decide]
    rfl
  exact Infinite.of_injective e (fun i j h ↦ vector_injective <| by rw [← he, ← he, h])

theorem doubles_lift (v : doubles.range) : ∃ x : Four ℕ, 2 • x = v.val := by
  obtain ⟨x, hx⟩ := v.property
  let g (z : ZMod 2) : ZMod 4 := if z = 0 then 0 else 1
  refine ⟨mapRange g (by decide) x, ?_⟩
  rw [← hx]
  ext i
  exact (by decide : ∀ z : ZMod 2, 2 • g z = bit z) (x i)

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
