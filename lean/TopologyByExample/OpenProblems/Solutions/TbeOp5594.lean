/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms
public import TopologyByExample.Spaces.DoubleArrow

/-!
# TBE-OP-5594: the double arrow space has an uncountable homeomorphism group

We prove `¬ FrontierMined.PartialMatchDoubleArrowHasCountableHomeomorphismGroup`. For each
`s > 0` the map `t ↦ t ^ s` is an order automorphism of `[0, 1]` fixing `0` and `1`; applying it
to the first coordinate, `(t, b) ↦ (t ^ s, b)`, is an order automorphism of the double arrow, hence
a homeomorphism of its order topology. These homeomorphisms are pairwise distinct (they send the
point `(1/2, 1)` to `((1/2) ^ s, 1)`), so there are uncountably many. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5594

open Set TopologyByExample TopologyByExample.OpenProblems Prod.Lex
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- The order automorphism `t ↦ t ^ s` of `[0, 1]`, for `s > 0`. -/
def iccPow (s : ℝ) (hs : 0 < s) : unitInterval ≃o unitInterval where
  toFun t := ⟨t.val ^ s, Real.rpow_nonneg t.property.1 s,
    Real.rpow_le_one t.property.1 t.property.2 hs.le⟩
  invFun t := ⟨t.val ^ s⁻¹, Real.rpow_nonneg t.property.1 _,
    Real.rpow_le_one t.property.1 t.property.2 (inv_pos.2 hs).le⟩
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 hs.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 hs.ne')
  map_rel_iff' {t u} := Real.rpow_le_rpow_iff t.property.1 u.property.1 hs

/-- Apply an order automorphism of `[0, 1]` to the first coordinate of `[0, 1] ×ₗ {0, 1}`. -/
def lexMap (e : unitInterval ≃o unitInterval) : unitInterval ×ₗ Bool ≃o unitInterval ×ₗ Bool where
  toFun x := toLex (e (ofLex x).1, (ofLex x).2)
  invFun x := toLex (e.symm (ofLex x).1, (ofLex x).2)
  left_inv x := by simp
  right_inv x := by simp
  map_rel_iff' {x y} := by simp [Prod.Lex.le_iff]

/-- An order automorphism of `[0, 1]` fixes `0`. -/
theorem orderIso_zero (e : unitInterval ≃o unitInterval) : e 0 = 0 := e.map_bot

/-- An order automorphism of `[0, 1]` fixes `1`. -/
theorem orderIso_one (e : unitInterval ≃o unitInterval) : e 1 = 1 := e.map_top

/-- The order automorphism of the double arrow induced by one of `[0, 1]`. -/
def arrowMap (e : unitInterval ≃o unitInterval) : DoubleArrow ≃o DoubleArrow where
  toFun p := ⟨lexMap e p.val, by
    have h0 : lexMap e DoubleArrow.leftEnd = DoubleArrow.leftEnd := by
      simp [lexMap, orderIso_zero]
    have h1 : lexMap e DoubleArrow.rightEnd = DoubleArrow.rightEnd := by
      simp [lexMap, orderIso_one]
    exact ⟨h0.symm.trans_le ((lexMap e).monotone p.property.1),
      ((lexMap e).monotone p.property.2).trans_eq h1⟩⟩
  invFun p := ⟨(lexMap e).symm p.val, by
    have h0 : (lexMap e).symm DoubleArrow.leftEnd = DoubleArrow.leftEnd := by
      rw [OrderIso.symm_apply_eq]; simp [lexMap, orderIso_zero]
    have h1 : (lexMap e).symm DoubleArrow.rightEnd = DoubleArrow.rightEnd := by
      rw [OrderIso.symm_apply_eq]; simp [lexMap, orderIso_one]
    exact ⟨h0.symm.trans_le ((lexMap e).symm.monotone p.property.1),
      ((lexMap e).symm.monotone p.property.2).trans_eq h1⟩⟩
  left_inv p := Subtype.ext ((lexMap e).symm_apply_apply p.val)
  right_inv p := Subtype.ext ((lexMap e).apply_symm_apply p.val)
  map_rel_iff' {p q} := (lexMap e).le_iff_le

/-- TBE-OP-5594 fails: the double arrow space has uncountably many autohomeomorphisms. -/
theorem disproved : ¬FrontierMined.PartialMatchDoubleArrowHasCountableHomeomorphismGroup := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦ (arrowMap (iccPow (Real.exp c) (Real.exp_pos c))).toHomeomorph)
    fun c d hcd ↦ Real.exp_injective ?_
  let x : DoubleArrow := DoubleArrow.upper ⟨1 / 2, by norm_num, by norm_num⟩
    (by change (1 / 2 : ℝ) < 1; norm_num)
  have h := congrArg (fun k : DoubleArrow ≃ₜ DoubleArrow ↦ (((ofLex (k x).val).1 : ℝ))) hcd
  change (1 / 2 : ℝ) ^ Real.exp c = (1 / 2 : ℝ) ^ Real.exp d at h
  exact (Real.rpow_right_inj (by norm_num) (by norm_num)).1 h

end TopologyByExample.OpenProblems.Solutions.TbeOp5594
