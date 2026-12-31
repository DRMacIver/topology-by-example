/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Sharp
public import TopologyByExample.Theorems.TriangleGroups.Rigidity
import Mathlib.Tactic.Group

/-!
# Alignment of triangle endomorphisms

Two of the three marked vertices determine the conjugation. The remaining
freedom at either vertex is cyclic, so changing a conjugator to the common
one does not change the rotation exponent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Real

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} {f : t.D →* t.D}

/-- An even word fixing a base vertex is a power of its rotation. -/
theorem power_of_fix {u : t.D} {i} (hu : t.act u.val (t.vertex i) = t.vertex i) :
    ∃ k : ℤ, t.rot i ^ k = u := by
  rw [t.stabilizer (t.vertex_mem _), corner_eq] at hu
  obtain ⟨k, hk⟩ := t.corner_even hu (MonoidHom.mem_ker.mp u.property)
  exact ⟨k, Subtype.ext ((Subgroup.coe_zpow _ _ _).trans hk)⟩

theorem Marked.conjugate (m : Marked f) {w : t.D} {i}
    (hw : t.act w.val (m.point i) = t.vertex i) :
    (MulAut.conj w).toMonoidHom.comp f (t.rot i) = t.rot i ^ m.k i := by
  obtain ⟨k, hk⟩ := power_of_fix (u := w * m.u i) (i := i) (by
    rw [Subgroup.coe_mul, act_mul]; exact hw)
  change w * f (t.rot i) * w⁻¹ = _
  rw [← m.image]
  calc
    _ = (w * m.u i) * t.rot i ^ m.k i * (w * m.u i)⁻¹ := by group
    _ = _ := by rw [← hk, (Commute.refl _).zpow_left k |>.pow_right (m.k i) |>.eq,
        mul_assoc, mul_inv_cancel, mul_one]

theorem align (f : t.D →* t.D) (hf : f ≠ 1) :
    ∃ u : t.D, Aligned ((MulAut.conj u⁻¹).toMonoidHom.comp f) := by
  obtain ⟨m⟩ := Marked.exists_of_ne hf
  obtain ⟨hs, h₀, h₁⟩ := m.sharp
  obtain ⟨w, hw₀, hw₁⟩ := m.lower.2 hs
  refine ⟨w⁻¹, ?_⟩
  rw [inv_inv, Aligned, m.conjugate hw₀, m.conjugate hw₁]
  exact ⟨t.fundamental_rotation (m.pos _) (m.lt _) h₀,
    t.fundamental_rotation (m.pos _) (m.lt _) h₁⟩

end Signature

end TopologyByExample.TriangleGroups
