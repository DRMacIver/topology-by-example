/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Orientations
import Mathlib.Tactic.FinCases

/-!
# A basis of three doubles

The boundary identifies the third homology of the four-page book with
the augmentation kernel on its four pages. The first three neighbouring
pairs give a basis of this kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon.Book

attribute [local instance high] Prod.instModule Pi.module

open Pages Bridge

/-- A linear combination of the first three neighbouring doubles. -/
def assemble : (Fin 3 → ℤ) →ₗ[ℤ] H Book 3 where
  toFun x := x 0 • cycle (false, false) + (x 1 • cycle (false, true) + x 2 • cycle (true, false))
  map_add' x y := by
    simp only [Pi.add_apply, add_zsmul]
    abel
  map_smul' n x := by
    simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, mul_zsmul]
    rw [← zsmul_add, ← zsmul_add]
    exact (int_smul_eq_zsmul _ _ _).symm

theorem assemble_apply (x : Fin 3 → ℤ) :
    assemble x = x 0 • cycle (false, false) +
      (x 1 • cycle (false, true) + x 2 • cycle (true, false)) := rfl

/-- Coefficients of the boundary surfaces. -/
def coefficients (a b c d : ℤ) : H (Σ _ : Side, Surface) 2 :=
  fourH (fun _ ↦ Surface) 2 ((a • Surface.orientation, b • Surface.orientation),
    c • Surface.orientation, d • Surface.orientation)

theorem coefficients_zero {a b c d : ℤ} (h : coefficients a b c d = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  rw [coefficients, map_eq_zero_iff _ (fourH (fun _ ↦ Surface) 2).injective] at h
  exact ⟨Surface.orientation_generator.cancel (congrArg (fun z ↦ z.1.1) h),
    Surface.orientation_generator.cancel (congrArg (fun z ↦ z.1.2) h),
    Surface.orientation_generator.cancel (congrArg (fun z ↦ z.2.1) h),
    Surface.orientation_generator.cancel (congrArg (fun z ↦ z.2.2) h)⟩

theorem connecting_assemble (x : Fin 3 → ℤ) :
    connecting Prod.fst 2 (assemble x) =
      coefficients (x 0 + x 2) (x 1) (-x 0) (-x 1 - x 2) := by
  simp only [assemble_apply, map_add, map_zsmul, connecting_cycle]
  change x 0 • (mark (false, false) - mark (true, false)) +
    (x 1 • (mark (false, true) - mark (true, true)) +
    x 2 • (mark (false, false) - mark (true, true))) = _
  simp only [coefficients, fourH_apply, map_zsmul, mark]
  simp only [zsmul_sub, add_zsmul, sub_zsmul, neg_zsmul]
  abel

theorem assemble_injective : Injective assemble := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have he := connecting_assemble x
  rw [hx, map_zero] at he
  obtain ⟨h, h', h'', -⟩ := coefficients_zero he.symm
  have hx₀ := neg_eq_zero.mp h''
  have hx₂ : x 2 = 0 := by rwa [hx₀, zero_add] at h
  funext i
  fin_cases i
  · exact hx₀
  · exact h'
  exact hx₂

theorem assemble_surjective : Surjective assemble := by
  intro z
  obtain ⟨⟨⟨x, y⟩, u, v⟩, he⟩ := (fourH (fun _ ↦ Surface) 2).surjective
    (connecting Prod.fst 2 z)
  obtain ⟨a, rfl⟩ := Surface.orientation_generator.2 x
  obtain ⟨b, rfl⟩ := Surface.orientation_generator.2 y
  obtain ⟨c, rfl⟩ := Surface.orientation_generator.2 u
  obtain ⟨d, rfl⟩ := Surface.orientation_generator.2 v
  have ht := (delta_zero (enter Side) (exitMap Prod.fst) 2 z).1
  rw [← he, enter, four_collect] at ht
  simp only [walls, hmap_id, ← add_zsmul] at ht
  have hsum := Surface.orientation_generator.cancel ht
  refine ⟨![-c, b, a + c], connecting_injective 1 ?_⟩
  rw [connecting_assemble]
  change coefficients (-c + (a + c)) b (- -c) (-b - (a + c)) = _
  rw [show -c + (a + c) = a by omega, neg_neg, show -b - (a + c) = d by omega]
  exact he

/-- The ordered basis given by the first three pairs of adjacent pages. -/
def basis : Module.Basis (Fin 3) ℤ (H Book 3) :=
  .ofEquivFun (LinearEquiv.ofBijective assemble ⟨assemble_injective, assemble_surjective⟩).symm

theorem basis_apply (i : Fin 3) : basis i = assemble (Pi.single i 1) := by
  rw [basis, Module.Basis.coe_ofEquivFun]
  rfl

theorem basis_zero : basis 0 = cycle (false, false) := by
  simp [basis_apply, assemble_apply]

theorem basis_one : basis 1 = cycle (false, true) := by
  simp [basis_apply, assemble_apply, show (2 : Fin 3) ≠ 1 by decide]

theorem basis_two : basis 2 = cycle (true, false) := by
  simp [basis_apply, assemble_apply, show (1 : Fin 3) ≠ 2 by decide]

theorem free (n : ℕ) : Module.Free ℤ (H Book n) := by
  match n with
  | 0 => exact free_zero _
  | 1 => have := vanish_one; infer_instance
  | 2 => exact free_two
  | 3 => exact Module.Free.of_basis basis
  | n + 4 => have := vanish n; infer_instance

end TopologyByExample.CWOctagon.Book
