/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Marked
public import TopologyByExample.Theorems.TriangleGroups.Nearest

/-!
# Sharpness of the side bound

For two consecutive marked vertices the least possible distance is also
the greatest permitted by the midpoint estimate. Hence their rotation
exponents are fundamental and one even word brings both centres home.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Real Set

namespace TopologyByExample.TriangleGroups

namespace Signature.Marked

variable {t : Signature} {f : t.D →* t.D} (m : Marked f)

theorem lower :
    t.form (t.vertex 0) (t.vertex 1) ≤ m.side 0 ∧
      (t.form (t.vertex 0) (t.vertex 1) = m.side 0 →
        ∃ w : t.D, t.act w.val (m.point 0) = t.vertex 0 ∧
          t.act w.val (m.point 1) = t.vertex 1) := by
  let v := (m.u 0).val
  let u := v⁻¹ * (m.u 1).val
  have hk : t.act u (t.vertex 1) = t.act v⁻¹ (m.point 1) := t.act_mul _ _ _
  have he : m.side 0 = t.form (t.vertex 0) (t.act u (t.vertex 1)) := by
    rw [hk, ← t.invariant v, act_cancel]
    rfl
  rw [he]
  obtain ⟨hl, h⟩ := nearest (t := t) 0 1 u
  refine ⟨hl, fun h' ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := h h'
  let z := w * v⁻¹
  have hz₀ : t.act z (m.point 0) = t.vertex 0 := by
    change t.act (w * v⁻¹) (t.act v (t.vertex 0)) = _
    rw [act_mul, act_cancel', hw]
  have hz₁ : t.act z (m.point 1) = t.vertex 1 := by
    rw [hk] at hw'
    exact (t.act_mul _ _ _).trans hw'
  rcases Int.units_eq_one_or (t.parity z) with hz | hz
  · exact ⟨⟨z, hz⟩, hz₀, hz₁⟩
  · refine ⟨⟨t.s 2 * z, MonoidHom.mem_ker.mpr (by simp [hz])⟩, ?_, ?_⟩
    · change t.act (t.s 2 * z) (m.point 0) = _
      rw [act_mul, act_s, hz₀, ref_fixed _ _ (t.vertex_zero (by decide))]
    · change t.act (t.s 2 * z) (m.point 1) = _
      rw [act_mul, act_s, hz₁, ref_fixed _ _ (t.vertex_zero (by decide))]

theorem sharp :
    t.form (t.vertex 0) (t.vertex 1) = m.side 0 ∧
    sin (t.angle 0) = sin (m.k 0 * t.angle 0) ∧
    sin (t.angle 1) = sin (m.k 1 * t.angle 1) := by
  have h := side_bound (m.side_lt 0) (m.side_lt 1) (m.side_lt 2)
    (m.estimate 0) (m.estimate 1) (m.estimate 2)
  have h₀ := (t.least_sine (m.pos 0) (m.lt 0)).1
  have h₁ := (t.least_sine (m.pos 1) (m.lt 1)).1
  have a := t.sin_angle_pos 0
  have b := t.sin_angle_pos 1
  have c := zero_lt_one.trans (m.side_lt 0)
  have hd : t.form (t.vertex 0) (t.vertex 1) * (sin (t.angle 0) * sin (t.angle 1)) =
      t.co 2 + t.co 0 * t.co 1 := by
    exact (eq_div_iff (mul_pos a b).ne').mp (t.vertices 2)
  have hs := m.lower.1
  have hm := mul_le_mul h₀ h₁ b.le (a.le.trans h₀)
  refine ⟨hs.antisymm ?_, h₀.eq_or_lt.resolve_right ?_, h₁.eq_or_lt.resolve_right ?_⟩
  · exact le_of_mul_le_mul_right
      (((mul_le_mul_of_nonneg_left hm c.le).trans h).trans hd.ge) (mul_pos a b)
  · intro h'
    apply (not_lt_of_ge h)
    rw [← hd]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right hs (mul_pos a b).le)
      (mul_lt_mul_of_pos_left (mul_lt_mul_of_lt_of_le_of_pos_of_nonneg h' h₁ b
        (a.le.trans h₀)) c)
  · intro h'
    apply (not_lt_of_ge h)
    rw [← hd]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right hs (mul_pos a b).le)
      (mul_lt_mul_of_pos_left ((mul_lt_mul_of_pos_left h' a).trans_le
        (mul_le_mul_of_nonneg_right h₀ (b.le.trans h₁))) c)

end Signature.Marked

end TopologyByExample.TriangleGroups
