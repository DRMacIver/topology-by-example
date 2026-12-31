/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Symmetry
public import Mathlib.Data.ZMod.Basic

/-!
# The subgroup carrying the rotation character

Restrict the marked subgroup to elements labelled by powers of
the last rotation. The exponent modulo its order is a character
taking the value one on that rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Subgroup Equiv

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- Permutation corresponding to the last turn. -/
def turn : Perm (Fin 17) := labels (first.rot 2)

theorem turn_order : orderOf turn = 55 := Letters.first_realizes.order 2

/-- The group of words labelled by powers of the last turn and fixing the marked sheet. -/
def P : Subgroup first.D := H ⊓ (zpowers turn).comap labels

instance : P.FiniteIndex := by unfold P; infer_instance

/-- The inclusion of this group in the full marked subgroup. -/
def intoH : P →* H := Subgroup.inclusion inf_le_left

theorem intoH_val (x : P) : (intoH x).val = x.val := rfl

theorem intoH_injective : Function.Injective intoH :=
  fun _ _ h ↦ Subtype.ext (congrArg (fun z : H ↦ z.val) h)

/-- Last rotation in this subgroup. -/
def generator : P := ⟨first.rot 2, lastTurn.property, mem_zpowers turn⟩

theorem generator_val : generator.val = first.rot 2 := rfl

theorem generator_mark : intoH generator = lastTurn := rfl

theorem power (x : P) : ∃ n : ℤ, turn ^ n = labels x.val := x.property.2

/-- Exponent of the permutation labelling an element. -/
def angle (x : P) : ZMod 55 := (power x).choose

theorem angle_eq (x : P) (n : ℤ) : angle x = n ↔ turn ^ n = labels x.val := by
  rw [angle, ← sub_eq_zero, ← Int.cast_sub, ZMod.intCast_zmod_eq_zero_iff_dvd,
    ← turn_order, orderOf_dvd_sub_iff_zpow_eq_zpow, (power x).choose_spec, eq_comm]

theorem angle_generator : angle generator = 1 := by
  rw [← Int.cast_one, angle_eq, zpow_one]
  rfl

theorem angle_mul (x y : P) : angle (x * y) = angle x + angle y := by
  have h : angle (x * y) = (((power x).choose + (power y).choose : ℤ) : ZMod 55) := by
    rw [angle_eq, zpow_add, (power x).choose_spec, (power y).choose_spec, Subgroup.coe_mul, map_mul]
  rw [h, Int.cast_add]
  rfl

end TopologyByExample.TriangleGroups.Marked
