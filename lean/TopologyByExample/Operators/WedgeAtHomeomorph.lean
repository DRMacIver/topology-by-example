/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Extending homeomorphisms of a summand to a wedge

A homeomorphism `φ` of `X` that fixes the basepoint `x₀` extends to the wedge `X ∨ Y` by the
identity on `Y` (`WedgeAt.extendLeft`). The extension is not the identity when `φ` is not, so
the wedge is not rigid as soon as `X` has a homeomorphism other than the identity fixing `x₀`
(`WedgeAt.not_rigidSpace_of_fix_left`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

universe u v

namespace TopologyByExample

namespace WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Every point of the wedge comes from one of the two summands. -/
theorem exists_inl_or_inr (z : WedgeAt X Y x₀ y₀) : (∃ x, z = inl x) ∨ ∃ y, z = inr y := by
  rcases z with _ | ⟨x, hx⟩ | ⟨y, hy⟩
  · exact Or.inl ⟨x₀, (inl_base).symm⟩
  · exact Or.inl ⟨x, (inl_of_ne hx).symm⟩
  · exact Or.inr ⟨y, (inr_of_ne hy).symm⟩

/-- A homeomorphism of `X` fixing `x₀`, extended to the wedge by the identity on `Y`. -/
def extendLeft (φ : X ≃ₜ X) (hφ : φ x₀ = x₀) : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ :=
  have hφ' : φ.symm x₀ = x₀ := by rw [φ.symm_apply_eq, hφ]
  have hb : ∀ ψ : X ≃ₜ X, ψ x₀ = x₀ →
      (inl ∘ ψ) x₀ = (inr : Y → WedgeAt X Y x₀ y₀) y₀ := fun ψ hψ ↦ by
    simp [hψ]
  have key : ∀ ψ χ : X ≃ₜ X, ψ x₀ = x₀ → χ x₀ = x₀ → (∀ x, χ (ψ x) = x) →
      ∀ z : WedgeAt X Y x₀ y₀, paste (inl ∘ χ) inr (paste (inl ∘ ψ) inr z) = z := by
    intro ψ χ hψ hχ hχψ z
    rcases exists_inl_or_inr z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · simp [hχψ]
    · rw [paste_inr _ _ (hb ψ hψ), paste_inr _ _ (hb χ hχ)]
  { toFun := paste (inl ∘ φ) inr
    invFun := paste (inl ∘ φ.symm) inr
    left_inv := key φ φ.symm hφ hφ' (by simp)
    right_inv := key φ.symm φ hφ' hφ (by simp)
    continuous_toFun := continuous_paste (continuous_inl.comp φ.continuous) continuous_inr
      (hb φ hφ)
    continuous_invFun := continuous_paste (continuous_inl.comp φ.symm.continuous)
      continuous_inr (hb φ.symm hφ') }

/-- The extension acts as `φ` on the left summand. -/
theorem extendLeft_inl (φ : X ≃ₜ X) (hφ : φ x₀ = x₀) (x : X) :
    extendLeft (Y := Y) (y₀ := y₀) φ hφ (inl x) = inl (φ x) :=
  paste_inl _ _ x

/-- If `X` has a homeomorphism other than the identity fixing `x₀`, the wedge is not rigid. -/
theorem not_rigidSpace_of_fix_left (φ : X ≃ₜ X) (hφ : φ x₀ = x₀)
    (hne : φ ≠ Homeomorph.refl X) : ¬RigidSpace (WedgeAt X Y x₀ y₀) := fun h ↦ hne <| by
  have hΦ := h.out (extendLeft φ hφ)
  ext x
  have := congrArg (fun f : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ ↦ f (inl x)) hΦ
  simp only [extendLeft_inl, Homeomorph.refl_apply] at this
  exact inl_injective this

end WedgeAt

end TopologyByExample
