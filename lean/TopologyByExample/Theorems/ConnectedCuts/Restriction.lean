/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Norm

/-!
# Removing the value at zero

For a linear space without nonzero finitely supported vectors, puncturing
the domain is injective and preserves the same support condition. All the
spaces containing the infinite-subspace generators inherit the Hindman
obstruction to splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- The only element with finite support is zero. -/
def FinFree {X : Type*} (E : Submodule Scalar (X → Scalar)) : Prop :=
  ∀ ⦃f⦄, f ∈ E → (support f).Finite → f = 0

variable {E : Submodule Scalar Full}

theorem finite_support_of_restriction {f : Full}
    (h : (support (restriction f)).Finite) : (support f).Finite := by
  refine ((h.image Subtype.val).insert (0 : V)).subset ?_
  intro x hx
  by_cases he : x = 0
  · exact .inl he
  · exact .inr ⟨⟨x, he⟩, hx, rfl⟩

theorem FinFree.restrict (h : FinFree E) : FinFree (E.map restriction) := by
  rintro _ ⟨f, hf, rfl⟩ hfin
  rw [h hf (finite_support_of_restriction hfin), map_zero]

theorem FinFree.injective (h : FinFree E) : Set.InjOn restriction (E : Set Full) := by
  intro f hf g hg he
  apply sub_eq_zero.mp
  apply h (E.sub_mem hf hg)
  apply finite_support_of_restriction
  simp [map_sub, he]

/-- Restriction is a linear isomorphism onto its image. -/
def FinFree.equiv (h : FinFree E) : E ≃ₗ[Scalar] E.map restriction :=
  LinearEquiv.ofBijective (restriction.submoduleMap E)
    ⟨fun _ _ he ↦ Subtype.ext (h.injective (Subtype.property _) (Subtype.property _)
      (congrArg Subtype.val he)), by
      rintro ⟨_, f, hf, rfl⟩
      exact ⟨⟨f, hf⟩, rfl⟩⟩

theorem FinFree.equiv_apply (h : FinFree E) (x : E) :
    (h.equiv x).val = restriction x.val := rfl

/-- Unsplit supports survive enlargement of the subgroup. -/
theorem monochromatic_of_le {G : Submodule Scalar Bits} (h : subgroup ≤ G)
    (χ : Coordinate → Bool) :
    ∃ f ∈ G, f ≠ 0 ∧ ∃ b, ∀ v, f v ≠ 0 → χ v = b := by
  obtain ⟨f, hf, hg⟩ := exists_nonzero_monochromatic_support χ
  exact ⟨f, h hf, hg⟩

end TopologyByExample.ConnectedCuts.Boolean
