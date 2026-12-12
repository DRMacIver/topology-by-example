/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CardinalityTransfers

/-!
# Exact and strict bounds at the cardinality of the power set of the reals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

universe u v

/-- Equality to the cardinality of the power set of the reals is invariant. -/
theorem Homeomorph.powerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = 2 ^ 𝔠 ↔ #Y = 2 ^ 𝔠 := by
  rw [← lift_inj.{u, v}, ← lift_inj.{v, u}, e.toEquiv.lift_cardinal_eq]
  simp only [lift_power, lift_ofNat, lift_continuum]

/-- The corresponding strict upper bound is invariant. -/
theorem Homeomorph.ltPowerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X < 2 ^ 𝔠 ↔ #Y < 2 ^ 𝔠 := by
  rw [lt_iff_le_and_ne, lt_iff_le_and_ne]
  exact and_congr (cardinalityAtMostTwoToContinuum_iff e)
    (not_congr (Homeomorph.powerContinuum_iff e))

variable {X Y : Type u}

/-- Taking a product with a nonempty factor of no greater cardinality preserves this size. -/
theorem powerContinuum_prod [Nonempty X] (hx : #X ≤ 2 ^ 𝔠) (hy : #Y = 2 ^ 𝔠) :
    #(X × Y) = 2 ^ 𝔠 := by
  refine le_antisymm (cardinalityAtMostTwoToContinuum_prod hx hy.le) ?_
  rw [← hy]
  exact mk_le_of_injective (f := fun y ↦ (Classical.arbitrary X, y)) fun _ _ h ↦ congrArg Prod.snd h

/-- Cantor's theorem gives the strict upper bound for sets of size at most continuum. -/
theorem ltPowerContinuum_of_le_continuum (h : #X ≤ 𝔠) : #X < 2 ^ 𝔠 :=
  h.trans_lt (cantor _)

end TopologyByExample
