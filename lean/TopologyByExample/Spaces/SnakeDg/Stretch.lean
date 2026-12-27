/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Vertical
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Positivity

/-!
# Stretching a vertical by finitely many ramps

The average of the original height and any finite selection of the
additional coordinates is strictly increasing with the original height
on each vertical. It also distinguishes any two distinct values of a
selected coordinate at a fixed code and height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

namespace Graph

variable (F : Finset Transversal) {z w : Graph}

/-- The numerator of the stretched height. -/
def total (z : Graph) : ℝ := height z + ∑ j ∈ F, (values z j : ℝ)

theorem continuous_total : Continuous (total F) :=
  (continuous_subtypeVal.comp height.continuous).add
    (continuous_finsetSum _ fun j _ ↦
      continuous_subtypeVal.comp ((continuous_apply j).comp values.continuous))

theorem denominator_pos : 0 < 1 + (F.card : ℝ) := by positivity

/-- Stretched height, renormalized to the unit interval. -/
def stretch : C(Graph, I) where
  toFun z := ⟨total F z / (1 + (F.card : ℝ)), by
    refine ⟨div_nonneg (add_nonneg (height z).property.1
      (Finset.sum_nonneg fun j _ ↦ (values z j).property.1)) (denominator_pos F).le,
      (div_le_iff₀ (denominator_pos F)).mpr ?_⟩
    rw [one_mul]
    apply add_le_add (height z).property.2
    calc
      _ ≤ ∑ _j ∈ F, (1 : ℝ) := Finset.sum_le_sum fun j _ ↦ (values z j).property.2
      _ = (F.card : ℝ) := by simp⟩
  continuous_toFun := ((continuous_total F).div_const _).subtype_mk _

theorem stretch_zero (h : height z = 0) : stretch F z = 0 := by
  apply Subtype.ext
  change total F z / _ = (0 : ℝ)
  simp [total, h, endpoint_zero h]

theorem stretch_one (h : height z = 1) : stretch F z = 1 := by
  apply Subtype.ext
  change total F z / _ = (1 : ℝ)
  simp only [total, h, endpoint_one h, Set.Icc.coe_one, Finset.sum_const, nsmul_eq_mul,
    mul_one]
  exact div_self (denominator_pos F).ne'

theorem stretch_lt (hc : code z = code w) (ht : height z < height w) :
    stretch F z < stretch F w :=
  div_lt_div_of_pos_right (add_lt_add_of_lt_of_le
    (show (height z : ℝ) < height w from ht)
    (Finset.sum_le_sum fun j _ ↦ show (values z j : ℝ) ≤ values w j from increasing hc ht j))
    (denominator_pos F)

theorem stretch_value_lt (hc : code z = code w) (ht : height z = height w)
    {j : Transversal} (hj : j ∈ F) (hle : values z j < values w j) :
    stretch F z < stretch F w := by
  have hn : code w = label j := by
    by_contra h
    exact hle.ne (agree hc ht j h)
  have hs : ∀ k ∈ F, (values z k : ℝ) ≤ values w k := by
    intro k _
    by_cases he : k = j
    · subst k
      exact hle.le
    · exact (congrArg Subtype.val (agree hc ht k
        (fun e ↦ he (label_injective (e.symm.trans hn))))).le
  change total F z / _ < total F w / _
  apply div_lt_div_of_pos_right _ (denominator_pos F)
  unfold total
  rw [ht]
  exact add_lt_add_right (Finset.sum_lt_sum hs ⟨j, hj, hle⟩) _

end Graph

end TopologyByExample.SnakeDg
