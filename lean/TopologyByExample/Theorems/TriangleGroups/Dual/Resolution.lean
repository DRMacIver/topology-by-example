/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Homotopy

/-!
# The augmented product complex

Package the chain groups in all natural-number degrees and obtain
the lifting property for cycles from the contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable (t u : Signature)

/-- Bases of the product complex. -/
abbrev Cells : ℕ → Type
  | 0 => C₀ t u
  | 1 => C₁ t u
  | 2 => C₂ t u
  | 3 => C₃ t u
  | 4 => C₄ t u
  | _ + 5 => Empty

/-- The differential from degree `n + 1` to degree `n`. -/
def boundary : ∀ n, Ch (Cells t u (n + 1)) →ₗ[ℤ] Ch (Cells t u n)
  | 0 => D₁ t u
  | 1 => D₂ t u
  | 2 => D₃ t u
  | 3 => D₄ t u
  | _ + 4 => 0

theorem boundary_squared (n : ℕ) (z) :
    boundary t u n (boundary t u (n + 1) z) = 0 := by
  match n with
  | 0 => exact DFunLike.congr_fun (D₁_D₂ t u) z
  | 1 => exact DFunLike.congr_fun (D₂_D₃ t u) z
  | 2 => exact DFunLike.congr_fun (D₃_D₄ t u) z
  | 3 => exact map_zero (D₄ t u)
  | _ + 4 => rfl

private theorem filling {S T R : Type} (d : Ch T →ₗ[ℤ] Ch S) (b : Ch R →ₗ[ℤ] Ch T)
    {h : Ch S →ₗ[ℤ] Ch T} {k : Ch T →ₗ[ℤ] Ch R}
    (e : b.comp k + h.comp d = LinearMap.id) (z) (hz : d z = 0) :
    z ∈ LinearMap.range b := by
  have he := DFunLike.congr_fun e z
  rw [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply, hz, map_zero,
    add_zero, LinearMap.id_apply] at he
  exact ⟨_, he⟩

variable [Infinite t.W] [Infinite u.W]

theorem boundary_zero (z) :
    z ∈ LinearMap.range (boundary t u 0) ↔ aug _ z = 0 := by
  change z ∈ LinearMap.range (D₁ t u) ↔ aug _ z = 0
  constructor
  · rintro ⟨y, rfl⟩
    exact DFunLike.congr_fun (aug_D₁ t u) y
  · intro hz
    obtain ⟨A⟩ := contraction t
    obtain ⟨B⟩ := contraction u
    have he := DFunLike.congr_fun (homotopy₀ A B) z
    change D₁ t u (H₀ A B z) = z - aug _ z • atom (S := Cells t u 0) (origin t, origin u) at he
    rw [hz, zero_smul, sub_zero] at he
    exact ⟨_, he⟩

theorem boundary_exact (n : ℕ) (z) (hz : boundary t u n z = 0) :
    z ∈ LinearMap.range (boundary t u (n + 1)) := by
  obtain ⟨A⟩ := contraction t
  obtain ⟨B⟩ := contraction u
  match n with
  | 0 => exact filling _ _ (homotopy₁ A B) z hz
  | 1 => exact filling _ _ (homotopy₂ A B) z hz
  | 2 => exact filling _ _ (homotopy₃ A (u := u)) z hz
  | 3 =>
    have he := DFunLike.congr_fun (homotopy₄ A (u := u)) z
    change D₄ t u z = 0 at hz
    change H₃ A u (D₄ t u z) = z at he
    rw [hz, map_zero] at he
    exact ⟨0, he⟩
  | _ + 4 =>
    refine ⟨0, ?_⟩
    change (0 : Ch Empty) = _
    exact Subsingleton.elim _ _

end TopologyByExample.TriangleGroups.Dual.Product
