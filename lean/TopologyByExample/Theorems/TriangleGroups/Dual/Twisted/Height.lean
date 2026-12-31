/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Period
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Permutation

/-!
# Choosing a triangle chain of norm zero

For a fixed homology class, translation changes a cycle by a
boundary. The corresponding difference of potentials determines
a unique filling after normalizing by the orientation class.
Its cyclic norm vanishes by telescoping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

/-- Signed coefficient of a chamber chain. -/
def height (w : t.W) : L.F₂ →ₗ[ℤ] ℤ := sign w • atCell L.K w

theorem height_apply (w x) : L.height w x = sign w * atCell L.K w x := rfl

theorem height_top (m w) : L.height w (L.top m) = m := by
  rw [height_apply, top_apply, map_smul, orientation_read, smul_eq_mul,
    mul_left_comm, sign_square, mul_one]

theorem height_move (g w x) : L.height w (L.a₂ g x) = L.height (g⁻¹.val * w) x := by
  rw [height_apply, a₂, read_act, height_apply, sign_translate]
  rfl

theorem norm_telescopes (g : t.D) (p : t.W → ℤ) (x)
    (hx : ∀ w, L.height w x = p (g⁻¹.val * w) - p w) (m : ℕ) (w) :
    L.height w (norm L.a₂ g m x) = p ((g ^ m)⁻¹.val * w) - p w := by
  induction m generalizing w with
  | zero => simp [norm_apply]
  | succ m ih =>
    rw [norm_first, map_add, height_move, ih, hx, pow_succ', mul_inv_rev,
      Subgroup.coe_mul, mul_assoc]
    abel

theorem normalize (g : t.D) (z : L.Z) (b : L.F₂)
    (h : L.bound b = L.zAct g z - z) :
    ∃ c, L.bound c = L.zAct g z - z ∧
      ∀ w, L.height w c = L.primitive z (g⁻¹.val * w) - L.primitive z w := by
  let p := L.primitive z
  have hp := L.primitive_spec z
  have he : L.Potential (L.sides b) (fun w ↦ p (g⁻¹.val * w) - p w) := by
    rw [← inc_bound, h, map_sub, inc_equivariant]
    exact (hp.translate g).sub hp
  let m := p (g⁻¹.val * 1) - p 1 - L.height 1 b
  refine ⟨b + L.top m, ?_, fun w ↦ ?_⟩
  · have hb : L.bound (L.top m) = 0 := Subtype.ext (L.sides_top m)
    rw [map_add, hb, add_zero, h]
  rw [map_add, height_top]
  have hw : p (g⁻¹.val * w) - p w - L.height w b = m :=
    he.difference (L.sides_potential b) w
  exact (add_comm _ _).trans (sub_eq_iff_eq_add.mp hw).symm

theorem norm_zero_filling {g : t.D} {n : ℕ} (h : g ^ n = 1)
    (z : L.Z) (hz : L.action g (L.π z) = L.π z) :
    ∃ c, L.bound c = L.zAct g z - z ∧ norm L.a₂ g n c = 0 := by
  rw [← π_equivariant, ← sub_eq_zero, ← map_sub, π_zero] at hz
  obtain ⟨b, hb⟩ := hz
  obtain ⟨c, hc, he⟩ := L.normalize g z b hb
  refine ⟨c, hc, atCell_ext fun w ↦ ?_⟩
  have ho := L.norm_telescopes g (L.primitive z) c he n w
  rw [h, inv_one, Subgroup.coe_one, one_mul, sub_self, height_apply] at ho
  have hs : sign w ≠ 0 := left_ne_zero_of_mul ((sign_square w).trans_ne one_ne_zero)
  rw [map_zero, (mul_eq_zero.mp ho).resolve_left hs]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
