/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Weight

/-!
# Euler weights away from vertices

If the local membership condition ignores a coordinate, the sum
of the three possible factors vanishes along that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

private def advance : Option Bool → Option Bool
  | none => some false
  | some false => some true
  | some true => none

private def rotate (i : Axis) (d : Dir) : Dir := update d i (advance (d i))

private theorem third (i : Axis) (d : Dir) : rotate i (rotate i (rotate i d)) = d := by
  have he : ∀ t, advance (advance (advance t)) = t := by decide
  simp only [rotate, update_self, update_idem, he, update_eq_self]

private def shift (i : Axis) : Equiv.Perm Dir where
  toFun := rotate i
  invFun d := rotate i (rotate i d)
  left_inv := third i
  right_inv := third i

private theorem ordered (i : Axis) (d : Dir) :
    weight d = factor (d i) * (factor (d (nextAxis i)) * factor (d (prevAxis i))) := by
  fin_cases i
  · exact mul_assoc _ _ _
  · change factor (d 0) * factor (d 1) * factor (d 2) = factor (d 1) * (factor (d 2) * factor (d 0))
    ac_rfl
  change factor (d 0) * factor (d 1) * factor (d 2) = factor (d 2) * (factor (d 0) * factor (d 1))
  ac_rfl

private theorem cancel (i : Axis) (d : Dir) :
    weight d + weight (rotate i d) + weight (rotate i (rotate i d)) = 0 := by
  have he : ∀ t, factor t + factor (advance t) + factor (advance (advance t)) = 0 := by decide
  have h := cyclic i
  simp only [ordered i, rotate, update_self, update_idem, update_of_ne h.ij.symm,
    update_of_ne h.ik.symm, ← add_mul, he, zero_mul]

theorem mass_inactive {m : Dir → Prop} (i : Axis)
    (h : ∀ d t, m (update d i t) ↔ m d) : mass m = 0 := by
  let f (d : Dir) := ind (m d) * weight d
  have eq (g : Dir → ℤ) : (∑ d, g d) = ∑ d, g (rotate i d) :=
    Fintype.sum_equiv (shift i).symm _ _ fun d ↦
      congrArg g ((shift i).apply_symm_apply d).symm
  have sum : mass m + mass m + mass m = 0 := by
    change (∑ d, f d) + (∑ d, f d) + (∑ d, f d) = 0
    conv_lhs =>
      lhs
      rhs
      rw [eq f]
    conv_lhs =>
      rhs
      rw [eq f, eq (fun d ↦ f (rotate i d))]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro d _
    have ht (e : Dir) : m (rotate i e) ↔ m e := h _ _
    simp only [f, ht, ← mul_add, cancel, mul_zero]
  omega

end TopologyByExample.FixedPointIndex.Cubical
