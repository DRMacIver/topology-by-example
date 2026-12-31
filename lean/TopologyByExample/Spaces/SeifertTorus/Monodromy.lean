/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.BraidMap
public import Mathlib.Data.Fin.VecNotation

/-!
# A permutation representation on seven letters

One generator acts as a full cycle. The other takes a specified consecutive
pair to a pair two steps apart. A short word interchanges two letters
while fixing a third.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open FinitePoset.SmallOrders.Seifert

/-- The full seven-cycle. -/
def cycle : Equiv.Perm (Fin 7) where
  toFun i := i + 1
  invFun i := i - 1
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The second generator of the permutation representation. -/
def jump : Equiv.Perm (Fin 7) where
  toFun := ![5, 0, 6, 4, 2, 3, 1]
  invFun := ![1, 6, 4, 5, 3, 0, 2]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem braid_identity : cycle * jump * cycle = jump * cycle * jump := by
  apply Equiv.ext
  decide +kernel

theorem power_identity : (cycle * jump) ^ 3 = cycle ^ 7 := by
  apply Equiv.ext
  decide +kernel

/-- The permutation representation of the Seifert group. -/
def monodromy : braid.Group →* Equiv.Perm (Fin 7) :=
  braidMap cycle jump braid_identity power_identity

theorem monodromy_a : monodromy a = cycle := braidMap_a _ _ _ _

theorem monodromy_b : monodromy b = jump := braidMap_b _ _ _ _

theorem monodromy_swap :
    monodromy (a ^ 2 * b) 0 = 0 ∧ monodromy (a ^ 2 * b) 1 = 2 ∧ monodromy (a ^ 2 * b) 2 = 1 := by
  rw [map_mul, map_pow, monodromy_a, monodromy_b]
  decide +kernel

end TopologyByExample.TwistedTorus
