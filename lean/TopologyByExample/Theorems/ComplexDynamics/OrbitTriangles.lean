/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeSums
public import TopologyByExample.Theorems.PlaneTopology.CirclePhase
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
import TopologyByExample.Theorems.RepellingCycles

/-!
# Three consecutive terms on an escaping orbit

The affine map taking two consecutive points of an orbit to zero and one
takes the third to one plus their sum. Thus the sum is the remaining coordinate
of the configuration once translation and scaling have been factored out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

/-- An unbounded orbit cannot contain a repeated term. -/
theorem injective_iterate_of_notMem_boundedOrbitSet {X : Type*} [Bornology X]
    {f : X → X} {x : X} (hx : x ∉ boundedOrbitSet f) : Injective fun n : ℕ ↦ f^[n] x := by
  have h {i j : ℕ} (hij : i < j) (he : f^[i] x = f^[j] x) : False := by
    apply hx
    apply (iterate_mem_boundedOrbitSet_iff i).mp
    apply mem_boundedOrbitSet_of_periodic (Nat.sub_pos_of_lt hij)
    change f^[j - i] (f^[i] x) = f^[i] x
    rw [← iterate_add_apply, Nat.sub_add_cancel hij.le, he]
  intro i j he
  exact le_antisymm (le_of_not_gt fun hi ↦ h hi he.symm) (le_of_not_gt fun hi ↦ h hi he)

/-- Evaluation at a chosen time on the space of escaping pairs. -/
def escapeTerm (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), ℂ) where
  toFun x := (quadraticMap x.val.1)^[n] x.val.2
  continuous_toFun :=
    continuous_iterate_quadraticMap continuous_subtypeVal.fst continuous_subtypeVal.snd n

/-- Distinct times give distinct points. -/
theorem escapeTerm_injective (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    Injective fun n ↦ escapeTerm n x :=
  injective_iterate_of_notMem_boundedOrbitSet (f := quadraticMap x.val.1)
    (x := x.val.2) x.property

/-- The next orbit term. -/
theorem escapeTerm_succ (n : ℕ) (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    escapeTerm (n + 1) x = quadraticMap x.val.1 (escapeTerm n x) :=
  iterate_succ_apply' _ _ _

/-- The complex displacement between consecutive orbit terms. -/
def escapeDifference (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), ℂ) :=
  escapeTerm (n + 1) - escapeTerm n

/-- No displacement is zero. -/
theorem escapeDifference_ne_zero (n : ℕ) (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    escapeDifference n x ≠ 0 :=
  sub_ne_zero.mpr ((escapeTerm_injective x).ne (Nat.succ_ne_self n))

/-- The sum coordinate is the ratio of consecutive differences. -/
theorem escapeSum_ratio (n : ℕ) (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    (escapeSum n x).val = escapeDifference (n + 1) x / escapeDifference n x := by
  rw [eq_div_iff (escapeDifference_ne_zero n x)]
  change (escapeTerm n x + escapeTerm (n + 1) x) * (escapeTerm (n + 1) x - escapeTerm n x) =
    escapeTerm (n + 2) x - escapeTerm (n + 1) x
  conv_rhs =>
    lhs; rw [escapeTerm_succ]
  conv_rhs =>
    rhs; rw [escapeTerm_succ]
  change _ = (escapeTerm (n + 1) x ^ 2 + x.val.1) - (escapeTerm n x ^ 2 + x.val.1)
  ring

/-- The direction of the chord between successive orbit terms. -/
def escapeDirection (n : ℕ) : C(↥(quadraticFilledJuliaGraphᶜ), Circle) where
  toFun x := circlePhase (escapeDifference n x) (escapeDifference_ne_zero n x)
  continuous_toFun := continuous_circlePhase (escapeDifference n).continuous _

/-- Record the ratio of consecutive differences and the direction of the first. -/
def escapeTriangle (n : ℕ) :
    C(↥(quadraticFilledJuliaGraphᶜ), TwoPunctures.Space × Circle) :=
  (escapeSum n).prodMk (escapeDirection n)

end TopologyByExample
