/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BoundaryHomology

/-!
# Integral coordinates in a page

When the first two multiplicities are consecutive, two generators are
given by the sum of the first two core curves and the last core curve.
Computing in these coordinates makes the boundary maps explicit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

namespace Surface

/-- Coordinates with respect to the two belts and two crossings. -/
def combine (a b c d : ℤ) : H Surface 1 :=
  (a • belt 0 + b • belt 1) + (c • beta 0 + d • beta 1)

theorem combine_zero : combine 0 0 0 0 = 0 := by simp [combine]

end Surface

namespace Spine

variable (p : Fin 3 → ℕ)

/-- The combination of all three oriented core curves. -/
def sumCores (a b c : ℤ) : H (Spine p) 1 := a • e p 0 + (b • e p 1 + c • e p 2)

theorem sumCores_eq (a b c x y z : ℤ) :
    sumCores p a b c = sumCores p x y z ↔
      ∃ m : ℤ, a - x = m * p 0 ∧ b - y = m * p 1 ∧ c - z = m * p 2 := by
  rw [← sub_eq_zero, ← relation]
  have he : sumCores p a b c - sumCores p x y z =
      (a - x) • e p 0 + ((b - y) • e p 1 + (c - z) • e p 2) := by
    simp only [sumCores, sub_zsmul]
    abel
  rw [he]

/-- Take the sum of the first two core curves as the first vector. -/
def pairCores : (ℤ × ℤ) →ₗ[ℤ] H (Spine p) 1 where
  toFun x := sumCores p x.1 x.1 x.2
  map_add' x y := by
    simp only [Prod.fst_add, Prod.snd_add, sumCores, add_zsmul]
    abel
  map_smul' n x := by
    simp only [Prod.smul_fst, Prod.smul_snd, RingHom.id_apply, smul_eq_mul,
      sumCores, mul_zsmul]
    rw [← zsmul_add, ← zsmul_add]
    exact (int_smul_eq_zsmul _ _ _).symm

theorem pairCores_apply (x y : ℤ) : pairCores p (x, y) = sumCores p x x y := rfl

variable (hp : p 1 = p 0 + 1)

include hp in
theorem sumCores_coordinates (a b c : ℤ) :
    sumCores p a b c = pairCores p (a + (a - b) * p 0, c + (a - b) * p 2) := by
  rw [pairCores_apply, sumCores_eq]
  refine ⟨b - a, ?_, ?_, ?_⟩
  · ring
  · rw [hp, Nat.cast_add, Nat.cast_one]
    ring
  ring

include hp in
theorem pairCores_bijective : Bijective (pairCores p) := by
  constructor
  · rintro ⟨x, y⟩ ⟨u, v⟩ h
    rw [pairCores_apply, pairCores_apply, sumCores_eq] at h
    obtain ⟨m, hm, hm', he⟩ := h
    rw [hp, Nat.cast_add, Nat.cast_one, mul_add, mul_one] at hm'
    have h0 : m = 0 := by omega
    subst m
    simp only [zero_mul, sub_eq_zero] at hm he
    rw [hm, he]
  intro z
  obtain ⟨a, b, c, rfl⟩ := span p z
  exact ⟨_, (sumCores_coordinates p hp a b c).symm⟩

/-- The rank-two integral group on the page. -/
def coordinates (hp : p 1 = p 0 + 1) : H (Spine p) 1 ≃ₗ[ℤ] ℤ × ℤ :=
  (LinearEquiv.ofBijective (pairCores p) (pairCores_bijective p hp)).symm

theorem coordinates_sumCores (a b c : ℤ) :
    coordinates p hp (sumCores p a b c) = (a + (a - b) * p 0, c + (a - b) * p 2) := by
  rw [sumCores_coordinates p hp]
  exact (coordinates p hp).apply_symm_apply _

theorem boundary_combine (q : Fin 3 → ℤ) (a b c d : ℤ) :
    hmap (boundary p q) 1 (Surface.combine a b c d) =
      sumCores p (a * p 0 + c * q 0) (b * p 1 + d * q 1) (-((c + d) * q 2)) := by
  simp only [Surface.combine, map_add, map_zsmul, boundary_belt, boundary_beta, sumCores,
    neg_zsmul, add_zsmul, mul_zsmul, zsmul_sub]
  abel

end Spine

end TopologyByExample.CWOctagon
