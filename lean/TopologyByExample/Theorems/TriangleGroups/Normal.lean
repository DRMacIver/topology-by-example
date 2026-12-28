/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Stabilizer
public import TopologyByExample.Theorems.TriangleGroups.Projection
import Mathlib.Tactic.Group

/-!
# Commuting normal subgroups of a perfect triangle subgroup

If every conjugate of one nonidentity element commutes with a second,
the ambient subgroup preserves a line. For an involution the line
comes from a point of the sheet and otherwise from the skew operator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} {x y : t.D}

theorem involution_fixed (hx : x ^ 2 = 1) :
    ∃ p ∈ t.sheet, t.act x.val p = p := by
  apply fixed_of_torsion
  exact isOfFinOrder_iff_pow_eq_one.mpr ⟨2, by decide, by
    rw [← Subgroup.coe_pow, hx, Subgroup.coe_one]⟩

theorem centralizer_fixed {p} (hp : p ∈ t.sheet) (hx : x ≠ 1)
    (hf : t.act x.val p = p) (hc : Commute x y) : t.act y.val p = p := by
  apply unique_fixed hx (t.act_mem _ hp) hp _ hf
  rw [← act_mul, ← Subgroup.coe_mul, hc.eq, Subgroup.coe_mul, act_mul, hf]

theorem centralizer_point (hx : x ≠ 1) :
    ∃ v : Coord, v ≠ 0 ∧ ∀ y : t.D, Commute x y → t.act y.val v = v := by
  by_cases he : x ^ 2 = 1
  · obtain ⟨p, hp, hf⟩ := involution_fixed he
    exact ⟨p, fun h ↦ by simpa [h] using unit_of_mem hp, fun _ ↦ centralizer_fixed hp hx hf⟩
  exact ⟨pole x, pole_ne x he, fun _ h ↦ fix_pole h.symm⟩

theorem inverse_commute {z : t.D} (h : Commute (z * x * z⁻¹) y) :
    Commute x (z⁻¹ * y * z) := by
  change x * _ = _ * x
  calc
    _ = z⁻¹ * (z * x * z⁻¹ * y) * z := by group
    _ = _ := by rw [h.eq]; group

theorem no_commuting (t : Signature) : NoCommutingPair t.D := by
  intro H hH x hx y hy hc
  by_cases hx' : x = 1
  · exact Or.inl hx'
  by_cases hy' : y = 1
  · exact Or.inr hy'
  left
  have hxy : Commute x y := by simpa using hc 1 H.one_mem
  by_cases he : y ^ 2 = 1
  · obtain ⟨p, hp, hf⟩ := involution_fixed he
    have hh := centralizer_fixed hp hy' hf hxy.symm
    refine trivial_of_line (v := p) (fun h ↦ by simpa [h] using unit_of_mem hp) ?_ x hx
    intro z hz
    have ha := centralizer_fixed hp hy' hf (hc z⁻¹ (H.inv_mem hz)).symm
    rw [inv_inv, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, act_mul, act_mul] at ha
    have hb := congrArg (t.act z.val) ha
    rw [act_cancel] at hb
    exact ⟨1, by rw [one_smul]; exact unique_fixed hx' (t.act_mem _ hp) hp hb hh⟩
  obtain ⟨v, hv, hf⟩ := centralizer_point hx'
  obtain ⟨a, ha⟩ := span_of_fix y he (hf y hxy)
  have hn : a ≠ 0 := fun h ↦ hv (ha.trans (by rw [h, zero_smul]))
  refine trivial_of_line hv ?_ x hx
  intro z hz
  have hb := hf _ (inverse_commute (hc z hz))
  rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, act_mul, act_mul] at hb
  have hd := congrArg (t.act z.val) hb
  rw [act_cancel] at hd
  obtain ⟨b, hb⟩ := span_of_fix y he hd
  exact ⟨b / a, by rw [hb, ha, smul_smul, div_mul_cancel₀ b hn]⟩

end Signature

end TopologyByExample.TriangleGroups
