/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Characteristic

/-!
# Recovering the kernel of the permutation action

A base element has trivial permutation precisely when it admits
a lift centralising the fibre subgroup. This interpretation is
invariant under automorphisms of the whole group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Equiv

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (N slot slot_apply)

theorem centralizes {g : TotalGroup} (h : ∀ x : N, Commute g (inl x)) :
    ρ g.right = 1 := by
  obtain ⟨y, hy⟩ := PermutedPower.nonidentity
  apply Equiv.ext
  intro i
  by_contra hi
  have he := congrArg (fun z : TotalGroup ↦ z.left i) (h (slot i y)).eq
  have hn : (ρ g.right)⁻¹ i ≠ i := fun e ↦ hi (Perm.inv_eq_iff_eq.mp e).symm
  rw [mul_left, mul_left, right_inl, left_inl, map_one, MulAut.one_apply, Pi.mul_apply,
    Pi.mul_apply, φ_apply, slot_apply, slot_apply, ite_eq_right hn, ite_eq_left rfl,
    mul_one,
    eq_comm, mul_eq_right] at he
  exact hy he

theorem preserves (F : TotalGroup ≃* TotalGroup) (g : Deck) (h : ρ g = 1) :
    ρ (baseMap F.toMonoidHom g) = 1 := by
  change ρ (F (inr g)).right = 1
  apply centralizes
  intro x
  let z := F.symm (inl x)
  have hz : z.right = 1 := normal F.symm.toMonoidHom x
  have hc : Commute (inr g) z := by
    change inr g * z = z * inr g
    apply SemidirectProduct.ext
    · funext i
      simp only [mul_left, right_inr, left_inr, φ_apply, h, inv_one, Perm.one_apply,
        Pi.mul_apply, Pi.one_apply, one_mul, mul_one]
    rw [mul_right, mul_right, hz, mul_one, one_mul]
  simpa only [z, F.apply_symm_apply] using hc.map F

theorem base_onto (F : TotalGroup ≃* TotalGroup) :
    Function.Surjective (baseMap F.toMonoidHom) := by
  intro g
  refine ⟨(F.symm (inr g)).right, ?_⟩
  rw [← right_eq, MulEquiv.coe_toMonoidHom, F.apply_symm_apply, right_inr]

end TopologyByExample.TriangleGroups.Reflected
