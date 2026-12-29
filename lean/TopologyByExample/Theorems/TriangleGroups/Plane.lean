/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Sheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

/-!
# The plane and the unit sheet

Projection to the two coordinates transverse to the first vertex
is a homeomorphism, by the completed square formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

@[fun_prop] theorem continuous_quad : Continuous (fun x ↦ t.form x x) :=
  t.continuous_form.comp (continuous_id.prodMk continuous_id)

theorem closed_sheet : IsClosed t.sheet := by
  have he : t.sheet = {x | t.form x x = 1} ∩ {x | 0 ≤ t.height 0 x} := by
    ext x
    exact ⟨fun h ↦ ⟨h.1, h.2.le⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 (Ne.symm
      (t.height_ne _ (show 0 < t.form x x by rw [show t.form x x = 1 from h.1]; exact one_pos)))⟩⟩
  rw [he]
  exact (isClosed_eq t.continuous_quad continuous_const).inter
    (isClosed_le continuous_const (t.continuous_height _))

private def side (z : ℝ × ℝ) : Coord := ![0, z.1, z.2]

private theorem continuous_side : Continuous side := by
  apply continuous_pi
  intro i
  fin_cases i
  · exact continuous_const
  · exact continuous_fst
  · exact continuous_snd

private def radius (z : ℝ × ℝ) := t.weight 0 + t.gap * t.transverse 0 (side z)

private theorem radius_pos (z) : 0 < t.radius z :=
  add_pos_of_pos_of_nonneg (t.weight_pos _) (mul_nonneg t.gap_pos.le (t.transverse_nonneg _ _))

private def sectionAt (z : ℝ × ℝ) :=
  ((√(t.radius z) - t.height 0 (side z)) / t.weight 0) • axis 0 + side z

private theorem section_height (z) : t.height 0 (t.sectionAt z) = √(t.radius z) := by
  rw [sectionAt, height_add, height_smul, height_axis, div_mul_cancel₀ _ (t.weight_pos _).ne',
    sub_add_cancel]

private theorem section_mem (z) : t.sectionAt z ∈ t.sheet := by
  refine ⟨?_, by rw [section_height]; exact sqrt_pos.mpr (t.radius_pos z)⟩
  have he : t.transverse 0 (t.sectionAt z) = t.transverse 0 (side z) := by
    simp [transverse, sectionAt, axis]
  have h := t.square 0 (t.sectionAt z)
  rw [he, section_height, sq_sqrt (t.radius_pos z).le, radius] at h
  apply mul_left_cancel₀ (t.weight_pos 0).ne'
  linarith

private theorem section_eq (x : Coord) (hx : x ∈ t.sheet) :
    t.sectionAt (x 1, x 2) = x := by
  let z := (x 1, x 2)
  have he : t.transverse 0 (side z) = t.transverse 0 x := rfl
  have hh : √(t.radius z) = t.height 0 x := by
    have h := t.square 0 x
    rw [hx.1, mul_one] at h
    rw [radius, he, ← h, add_sub_cancel, sqrt_sq hx.2.le]
  have h₁ : t.sectionAt z (0 + 1) = x (0 + 1) := by
    simp [sectionAt, axis, side, z]
  have h₂ : t.sectionAt z (0 + 2) = x (0 + 2) := by
    simp [sectionAt, axis, side, z]
  have h := (t.section_height z).trans hh
  simp only [height, h₁, h₂, add_left_inj] at h
  exact coord_ext 0 (mul_left_cancel₀ (t.weight_pos _).ne' h) h₁ h₂

/-- Coordinates identifying the upper sheet with the ordinary plane. -/
def planeHomeo : t.Plane ≃ₜ ℝ × ℝ where
  toFun x := (x.val 1, x.val 2)
  invFun z := ⟨t.sectionAt z, t.section_mem z⟩
  left_inv x := Subtype.ext (t.section_eq x x.property)
  right_inv z := by
    have he : ∀ i : Fin 3, i ≠ 0 → t.sectionAt z i = side z i := by
      intro i hi
      simp [sectionAt, axis, hi]
    exact Prod.ext (he 1 (by decide)) (he 2 (by decide))
  continuous_toFun := ((continuous_apply _).comp continuous_subtypeVal).prodMk
    ((continuous_apply _).comp continuous_subtypeVal)
  continuous_invFun := by
    have := continuous_side
    unfold sectionAt radius
    fun_prop

end Signature

end TopologyByExample.TriangleGroups
