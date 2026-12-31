/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Action
public import TopologyByExample.Theorems.OrderRealizationProduct

/-!
# Normalizing a simplex onto a chamber

For a three-element total order the order complex consists of all
probability vectors. A positive rescaling puts each vector on the
unit sheet and preserves the set of vanishing coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups

open Set Real McCord

/-- Barycentric coordinates on a closed triangle. -/
abbrev Triangle := Realization (Fin 3)

namespace Signature

variable (t : Signature)

private theorem sum_axis (p : Triangle) : (∑ i, p.val i • axis i) = p.val := by
  ext i
  simp [Finset.sum_apply, axis]

private theorem probability_pos (p : Triangle) (f : Fin 3 → ℝ) (h : ∀ i, 0 < f i) :
    0 < ∑ i, p.val i * f i := by
  obtain ⟨i, hi⟩ := Realization.exists_pos_weight p
  exact Finset.sum_pos' (fun j _ ↦ mul_nonneg (p.property.1 j) (h j).le)
    ⟨i, Finset.mem_univ _, mul_pos hi (h i)⟩

theorem triangle_height (p : Triangle) (i : Fin 3) : 0 < t.height i p.val := by
  rw [← form_axis, ← sum_axis p, form_sum']
  simp only [form_smul', form_axis]
  exact probability_pos p _ (t.axis_pos i)

theorem triangle_square (p : Triangle) : 0 < t.form p.val p.val := by
  conv_rhs =>
    lhs
    rw [← sum_axis p]
  rw [form_sum]
  simp only [form_smul, form_axis]
  exact probability_pos p _ (t.triangle_height p)

/-- The normalized point on the unit sheet. -/
def triangulate (p : Triangle) : t.Plane :=
  ⟨t.unit p.val, t.unit_mem (t.triangle_square p) (t.triangle_height p 0)⟩

theorem triangulate_mem (p : Triangle) : (t.triangulate p).val ∈ t.chamber :=
  ⟨(t.triangulate p).property, fun i ↦
    mul_nonneg (inv_nonneg.mpr (sqrt_nonneg _)) (p.property.1 i)⟩

theorem triangulate_zero (p : Triangle) (i : Fin 3) :
    (t.triangulate p).val i = 0 ↔ p.val i = 0 :=
  mul_eq_zero.trans (or_iff_right (inv_ne_zero (sqrt_pos.mpr (t.triangle_square p)).ne'))

theorem continuous_triangulate : Continuous t.triangulate := by
  have h : Continuous (fun p : Triangle ↦ t.unit p.val) := by
    apply continuous_iff_continuousAt.mpr
    intro p
    exact (t.continuousAt_unit (t.triangle_square p)).comp continuous_subtypeVal.continuousAt
  exact h.subtype_mk _

private theorem sum_triangulate (p : Triangle) :
    (∑ i, (t.triangulate p).val i) = (√(t.form p.val p.val))⁻¹ := by
  simp only [triangulate, unit_apply, ← Finset.mul_sum, p.property.2.1, mul_one]

theorem triangulate_injective : Function.Injective t.triangulate := by
  intro p q h
  have he := t.sum_triangulate p
  rw [h, sum_triangulate] at he
  refine Subtype.ext (funext fun i ↦ ?_)
  have hi := congrArg (fun x : t.Plane ↦ x.val i) h
  change t.unit p.val i = t.unit q.val i at hi
  rw [unit_apply, unit_apply, he] at hi
  exact mul_left_cancel₀ (inv_ne_zero (sqrt_pos.mpr (t.triangle_square p)).ne') hi

/-- Every chamber point comes from a triangle point by dividing by the
sum of its coordinates. -/
theorem triangulate_onto {x : Coord} (hx : x ∈ t.chamber) :
    ∃ p, (t.triangulate p).val = x := by
  obtain ⟨i, hi⟩ := t.has_positive hx.1
  have h : 0 < ∑ j, x j :=
    Finset.sum_pos' (fun j _ ↦ hx.2 j) ⟨i, Finset.mem_univ i, hi⟩
  let c := (∑ j, x j)⁻¹
  have hc : 0 < c := inv_pos.mpr h
  let p : Triangle := ⟨c • x, fun j ↦ mul_nonneg hc.le (hx.2 j), by
    simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, c, inv_mul_cancel₀ h.ne'],
    fun _ _ _ _ ↦ le_total _ _⟩
  refine ⟨p, ?_⟩
  change t.unit (c • x) = x
  rw [unit, form_smul, form_smul', hx.1.1, mul_one, ← sq, sqrt_sq hc.le,
    inv_smul_smul₀ hc.ne']

end Signature

end TopologyByExample.TriangleGroups
