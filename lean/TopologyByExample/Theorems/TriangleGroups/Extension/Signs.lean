/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Central

/-!
# Squares of lifts in a perfect central extension

After passing to the quotient by the involutions in the kernel,
one double transposition has an involutory lift. Thus the kernel
has exponent dividing two, and the square of a lift depends only
on the conjugacy class of its label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Extension

open Letters

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)}
  (hp : p.range = G) (hc : p.ker ≤ center E)

private def signs (hc : p.ker ≤ center E) : Subgroup E where
  carrier := {g | p g = 1 ∧ g ^ 2 = 1}
  one_mem' := by simp
  mul_mem' := by
    rintro x y ⟨hx, hx'⟩ ⟨hy, hy'⟩
    have h : Commute x y := mem_center_iff.mp (hc (MonoidHom.mem_ker.mpr hy)) _
    exact ⟨by rw [map_mul, hx, hy, one_mul], by rw [h.mul_pow, hx', hy', one_mul]⟩
  inv_mem' := by
    rintro x ⟨hx, hx'⟩
    exact ⟨by rw [map_inv, hx, inv_one], by rw [inv_pow, hx', inv_one]⟩

include hp hc in
theorem kernel_square [Group.IsPerfect E] {g} (hg : p g = 1) : g ^ 2 = 1 := by
  have hs : signs hc ≤ p.ker := fun _ hx ↦ hx.1
  have := normal_of_le_center (hs.trans hc)
  let q := QuotientGroup.mk' (signs hc)
  let f := QuotientGroup.lift (signs hc) p hs
  have he : f.range = G := by
    rw [← hp]
    apply le_antisymm
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective (signs hc) x
      exact ⟨y, rfl⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨q x, rfl⟩
  have hf : f.ker ≤ center (E ⧸ signs hc) := by
    intro x hx
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective (signs hc) x
    apply mem_center_iff.mpr
    intro y
    obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective (signs hc) y
    exact (show Commute y x from mem_center_iff.mp (hc hx) y).map q
  obtain ⟨u, hu, hu'⟩ := small_lift hp hc
  have h₂ : q u ^ 2 = 1 := by
    rw [← map_pow]
    exact (QuotientGroup.eq_one_iff _).mpr
      ⟨by rw [map_pow, hu, ← order_a, pow_orderOf_eq_one], hu'⟩
  have hq := no_extension f he hf (q u) hu h₂ (g := q g) hg
  exact ((QuotientGroup.eq_one_iff _).mp hq : g ∈ signs hc).2

end TopologyByExample.TriangleGroups.Extension
