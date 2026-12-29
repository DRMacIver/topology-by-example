/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Horizontal
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Develop

/-!
# Integrating a closed cochain on the covering resolution

Exactness gives a primitive on vertices by choosing paths from
a fixed vertex. If the original cochain is equivariant, translating
this primitive changes it by a crossed homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz

variable {G A : Type} [Group G] [AddCommGroup A] (R : Resolution G)

theorem integrate (L : Ch (R.B 1) →ₗ[ℤ] A) (h : ∀ z, L (R.d 1 z) = 0) :
    ∃ F : R.B 0 → A, ∀ z, lin F (R.d 0 z) = L z := by
  choose p hp using fun v ↦ connected R v R.base
  have he (x : Ch (R.B 0)) : R.d 0 (lin p x) = x - aug _ x • atom R.base := by
    induction x using chain_induction with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, add_smul, add_sub_add_comm]
    | term s k =>
      rw [map_smul, map_smul, lin_atom, hp, map_smul, aug_atom, smul_eq_mul, mul_one,
        smul_sub]
  let F := L ∘ p
  have hF : lin F = L.comp (lin p) := by
    apply on_atoms
    intro s
    rw [lin_atom, LinearMap.comp_apply, lin_atom]
    rfl
  refine ⟨F, fun z ↦ ?_⟩
  have hh : R.d 0 (lin p (R.d 0 z) - z) = 0 := by
    rw [map_sub, he, boundary_aug, zero_smul, sub_zero, sub_self]
  obtain ⟨w, hw⟩ := R.exactS 0 _ hh
  rw [hF, LinearMap.comp_apply, ← sub_eq_zero, ← map_sub, ← hw, h]

theorem integrate_equivariant (a : Rep G A) (L : Ch (R.B 1) →ₗ[ℤ] A)
    (h : ∀ z, L (R.d 1 z) = 0) (he : ∀ g z, L (push (g • ·) z) = a g (L z)) :
    ∃ (F : R.B 0 → A) (c : G → A), Crossed a c ∧ Transforms a c F ∧
      ∀ z, lin F (R.d 0 z) = L z := by
  obtain ⟨F, hF⟩ := integrate R L h
  have hd (g : G) (x) : F (g • x) - a g (F x) = F (g • R.base) - a g (F R.base) := by
    obtain ⟨z, hz⟩ := connected R x R.base
    have eq := he g z
    rw [← hF, compatible R 0, hz, map_sub, push_atom, push_atom, map_sub, lin_atom, lin_atom,
      ← hF, hz, map_sub, lin_atom, lin_atom, map_sub] at eq
    exact sub_eq_zero.mp (by
      rw [sub_sub_sub_comm, eq, sub_self])
  obtain ⟨c, hc, ht⟩ := defect a F R.base hd
  exact ⟨F, c, hc, ht, hF⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
