/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The three-fold tent map

All branches are nonexpansive, and interchanging the outer branches
implements reflection. The three branches are distinct over each interior
point, and two adjacent branches coincide over an endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- The three inverse branches. -/
def branch (i : Fin 3) : C(I, I) where
  toFun s := ⟨if i = 0 then s.val / 3 else if i = 1 then (2 - s.val) / 3 else
    (2 + s.val) / 3, by
      split_ifs <;> constructor <;> linarith [s.property.1, s.property.2]⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    split_ifs <;> fun_prop

@[simp] theorem branch_zero (s : I) : (branch 0 s).val = s.val / 3 := rfl

@[simp] theorem branch_one (s : I) : (branch 1 s).val = (2 - s.val) / 3 := rfl

@[simp] theorem branch_two (s : I) : (branch 2 s).val = (2 + s.val) / 3 := rfl

/-- Reflection swaps the two outer branches. -/
theorem branch_mirror (i : Fin 3) (s : I) : branch i.rev (σ s) = σ (branch i s) := by
  apply Subtype.ext
  fin_cases i
  · change (2 + (1 - s.val)) / 3 = 1 - s.val / 3
    ring
  · change (2 - (1 - s.val)) / 3 = 1 - (2 - s.val) / 3
    ring
  · change (1 - s.val) / 3 = 1 - (2 + s.val) / 3
    ring

theorem branch_dist (i : Fin 3) (s t : I) :
    dist (branch i s) (branch i t) ≤ dist s t := by
  change dist (branch i s).val (branch i t).val ≤ dist s.val t.val
  rw [Real.dist_eq, Real.dist_eq, abs_le]
  have h := abs_le.mp (le_refl |s.val - t.val|)
  have hp := abs_nonneg (s.val - t.val)
  fin_cases i <;> norm_num <;> constructor <;> linarith

/-- The increasing, decreasing and increasing pieces of the full tent. -/
def tent : C(I, I) where
  toFun s := ⟨if 3 * s.val ≤ 1 then 3 * s.val else if 3 * s.val ≤ 2 then
    2 - 3 * s.val else 3 * s.val - 2, by
      split_ifs <;> constructor <;> linarith [s.property.1, s.property.2]⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have h : Continuous (fun s : I ↦ if 3 * s.val ≤ 2 then 2 - 3 * s.val else
        3 * s.val - 2) :=
      continuous_if_le (by fun_prop) continuous_const (by fun_prop) (by fun_prop)
        (by intro x hx; linarith)
    apply continuous_if_le (by fun_prop) continuous_const (by fun_prop) h.continuousOn
    intro x hx
    split_ifs <;> linarith

theorem tent_val (s : I) : (tent s).val =
    if 3 * s.val ≤ 1 then 3 * s.val else if 3 * s.val ≤ 2 then 2 - 3 * s.val else
      3 * s.val - 2 := rfl

@[simp] theorem tent_zero : tent 0 = 0 := by
  apply Subtype.ext
  norm_num [tent_val]

@[simp] theorem tent_one : tent 1 = 1 := by
  apply Subtype.ext
  norm_num [tent_val]

@[simp] theorem tent_branch (i : Fin 3) (s : I) : tent (branch i s) = s := by
  apply Subtype.ext
  rw [tent_val]
  split_ifs with h h' <;> fin_cases i <;> norm_num at * <;>
    linarith [s.property.1, s.property.2]

theorem exists_branch (s : I) : ∃ i, branch i (tent s) = s := by
  by_cases h : 3 * s.val ≤ 1
  · refine ⟨0, Subtype.ext ?_⟩
    rw [branch_zero, tent_val, ite_eq_left h]
    ring
  by_cases h' : 3 * s.val ≤ 2
  · refine ⟨1, Subtype.ext ?_⟩
    rw [branch_one, tent_val, ite_eq_right h, ite_eq_left h']
    ring
  refine ⟨2, Subtype.ext ?_⟩
  rw [branch_two, tent_val, ite_eq_right h, ite_eq_right h']
  ring

theorem branch_injective {s : I} (hl : s ≠ 0) (hr : s ≠ 1) :
    Injective fun i ↦ branch i s := by
  have h : 0 < s.val := lt_of_le_of_ne s.property.1 (coe_ne_zero.mpr hl).symm
  have h' : s.val < 1 := lt_of_le_of_ne s.property.2 (coe_ne_one.mpr hr)
  intro i j he
  have e := congrArg Subtype.val he
  fin_cases i <;> fin_cases j <;> first | rfl | (norm_num at e; first | done | linarith)

end TopologyByExample.Krzempek
