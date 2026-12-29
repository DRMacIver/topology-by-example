/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Cocycle
public import TopologyByExample.Spaces.MarkedTriangle.Transversal
import Mathlib.Tactic.Group

/-!
# Extending a character of the stabilizer to path labels

Close a path with the chosen representatives at its two ends.
The extended labels vanish on the reverse of the last rotation
except possibly at the marked sheet. Summing over all sheets
forces that value to vanish too.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- Close a path, based at the marked sheet. -/
def close (g : first.D) (s : Sheet) : H := ⟨(rep (sheets g s))⁻¹ * g * rep s, by
  rw [mem_H, map_mul, map_mul, map_inv, Perm.mul_apply, rep_sheet, Perm.mul_apply]
  exact (sheets _).symm_apply_eq.mpr (rep_sheet _).symm⟩

theorem close_mul (g h : first.D) (s : Sheet) :
    close (g * h) s = close g (sheets h s) * close h s := by
  apply Subtype.ext
  simp only [close, map_mul, Perm.mul_apply, Subgroup.coe_mul]
  group

theorem close_first : close (first.rot 0) 0 = firstTurn := by
  apply Subtype.ext
  change (rep (sheets _ 0))⁻¹ * _ * _ = path * first.rot 0 * path⁻¹
  rw [sheets_left, (left_fixed 0).mpr rfl, rep_zero, inv_inv]

theorem close_mark (g : H) : close g 1 = g := by
  apply Subtype.ext
  change (rep (sheets _ 1))⁻¹ * _ * _ = _
  rw [(mem_H _).mp g.property, rep_base, inv_one, one_mul, mul_one]

theorem close_step {s : Sheet} (hs : s ≠ 1) : close step s = 1 := by
  apply Subtype.ext
  change (rep (sheets step s))⁻¹ * step * rep s = 1
  rw [rep_advance _ hs, mul_assoc, inv_mul_cancel]

namespace Labels

variable {A : Type*} [AddCommGroup A] (f : H →* Multiplicative A)

/-- Extend a character of the stabilizer. -/
def extend : Labels A where
  val g s := (f (close g s)).toAdd
  mul g h s := by rw [close_mul, map_mul]; rfl

theorem extend_mark (g : H) : (extend f).val g 1 = (f g).toAdd :=
  congrArg (fun x ↦ (f x).toAdd) (close_mark g)

theorem extend_step (s : Sheet) : (extend f).val step s = 0 := by
  have hz (i : Sheet) (hi : i ≠ 1) : (extend f).val step i = 0 := by
    change (f (close step i)).toAdd = 0
    rw [close_step hi, map_one f]
    rfl
  by_cases hs : s = 1
  · subst s
    have h := (extend f).sum_zero step
    rwa [Finset.sum_eq_single 1 (fun i _ hi ↦ hz i hi) (by simp)] at h
  exact hz s hs

theorem extend_right (s : Sheet) :
    (extend f).val (first.rot 1) s = -(extend f).val (first.rot 0) (right s) := by
  have h := extend_step f s
  rw [step, mul, sheets_right] at h
  exact eq_neg_of_add_eq_zero_right h

end Labels

end TopologyByExample.TriangleGroups.Marked
