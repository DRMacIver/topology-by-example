/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TwoPole
public import TopologyByExample.Theorems.ProjectionNegative
import all TopologyByExample.Operators.TwoPoleTransfers

/-!
# Euler characteristic of a two-pole extension

The two contractible patches meet in the original space. Over three
discrete points this gives a five-point connected space of Euler
characteristic minus one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

universe u

open IndependentProjection
open CWComplexes hiding HasEuler

namespace TwoPoleExtension

variable {X : Type*} [TopologicalSpace X]

private theorem patch_euler (b : Bool) : HasEulerOver ℚ (patchSet X b) 1 := by
  have := contractible_patchSet (X := X) b
  have := contractible_acyclic (X := patchSet X b)
  have := acyclic_rationallyAcyclic (X := patchSet X b)
  exact HasEulerOver.of_acyclic

/-- Additivity on the two open patches gives the alternating sum on the extension. -/
theorem hasEuler {z : ℤ} (h : HasEuler X z) : HasEuler (TwoPoleExtension X) (2 - z) := by
  apply hasEuler_iff_over_rat.mpr
  have ht := HasEulerOver.union (isOpen_patchSet (X := X) false) (isOpen_patchSet true)
    patchSet_cover (patch_euler false) (patch_euler true)
    (HasEulerOver.of_homeomorph (overlapHomeo X) (hasEuler_iff_over_rat.mp h))
  norm_num at ht
  exact ht

/-- The finite upper set space with two minimal and three maximal points. -/
abbrev Three := TwoPoleExtension (Fin 3)

/-- The two poles and the three original points form a finite space. -/
theorem finite_three : Finite Three := finite_iff.mpr inferInstance

/-- The three isolated points form a maximum antichain. The two poles are closed. -/
theorem three_profile : Cardinals.Unfloored.Profile Three 5 5 3 2 3 2 :=
  Cardinals.Unfloored.Examples.threePointDiscrete.twoPole

/-- The two poles increase the size of the discrete space by two. -/
theorem three_size : Cardinal.mk Three = 5 := by
  simpa using three_profile.size

/-- The Euler characteristic of the two-pole extension of three discrete points. -/
theorem three_euler : HasEuler Three (-1) := by
  have ht : HasEuler (Fin 3) 3 := hasEuler_iff_over_rat.mpr (by
    simpa only [Nat.card_fin, Nat.cast_ofNat] using
      HasEulerOver.of_discrete (Z := Fin 3) (K := ℚ))
  have he := hasEuler ht
  norm_num at he
  exact he

/-- The five-point space has nonvanishing Euler characteristic. -/
theorem three_not_zero : ¬EulerCharacteristicZeroSpace Three := by
  intro h
  have := three_euler.unique (hasEuler_zero_iff.mpr h)
  omega

end TwoPoleExtension

/-- A rationally acyclic space balances any summand of Euler characteristic minus one. -/
theorem eulerZero_sum_of_minus_one {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hy : HasEuler Y (-1)) (hx : RationallyAcyclicSpace X) :
    EulerCharacteristicZeroSpace (X ⊕ Y) := by
  have h : HasEuler X 1 := hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic
  apply hasEuler_zero_iff.mp
  simpa using h.sum hy

end TopologyByExample
