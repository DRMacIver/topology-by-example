/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Order.Hom.Set

/-!
# Relative algebras of a complete Boolean algebra

For an element `a` of a complete Boolean algebra `α`, the interval `Set.Iic a` is again a
complete Boolean algebra, with top `a` and relative complement `x ↦ a ⊓ xᶜ`
(`instCompleteBooleanAlgebraIic`). The map `x ↦ (x ⊓ a, x ⊓ aᶜ)` is an order isomorphism of `α`
onto `Set.Iic a × Set.Iic aᶜ` (`iicProdIicCompl`). Both facts are standard.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

variable {α : Type*} [CompleteBooleanAlgebra α]

/-- The interval below an element of a complete Boolean algebra is a complete Boolean algebra. -/
instance instCompleteBooleanAlgebraIic (a : α) : CompleteBooleanAlgebra (Iic a) where
  __ := (inferInstance : CompleteLattice (Iic a))
  __ := (inferInstance : DistribLattice (Iic a))
  compl x := ⟨a ⊓ (x : α)ᶜ, inf_le_left⟩
  inf_compl_le_bot x := by
    change (x : α) ⊓ (a ⊓ (x : α)ᶜ) ≤ ⊥
    rw [inf_left_comm, inf_compl_self, inf_bot_eq]
  top_le_sup_compl x := by
    change a ≤ (x : α) ⊔ a ⊓ (x : α)ᶜ
    rw [sup_inf_left, sup_compl_eq_top, inf_top_eq]
    exact le_sup_right

@[simp] theorem Iic.coe_compl {a : α} (x : Iic a) : ((xᶜ : Iic a) : α) = a ⊓ (x : α)ᶜ := rfl

/-- The Boolean decomposition `x ↦ (x ⊓ a, x ⊓ aᶜ)` of `α` along an element `a`. -/
def iicProdIicCompl (a : α) : α ≃o Iic a × Iic aᶜ where
  toFun x := (⟨x ⊓ a, inf_le_right⟩, ⟨x ⊓ aᶜ, inf_le_right⟩)
  invFun p := (p.1 : α) ⊔ (p.2 : α)
  left_inv x := by
    change x ⊓ a ⊔ x ⊓ aᶜ = x
    rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
  right_inv p := by
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := p
    have hu' : u ⊓ aᶜ = ⊥ := le_bot_iff.1 ((inf_le_inf_right aᶜ hu).trans (inf_compl_self a).le)
    have hv' : v ⊓ a = ⊥ := le_bot_iff.1 ((inf_le_inf_right a hv).trans (compl_inf_self a).le)
    ext
    · change (u ⊔ v) ⊓ a = u
      rw [inf_sup_right, inf_eq_left.2 hu, hv', sup_bot_eq]
    · change (u ⊔ v) ⊓ aᶜ = v
      rw [inf_sup_right, inf_eq_left.2 hv, hu', bot_sup_eq]
  map_rel_iff' {x y} := by
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : x ⊓ a ≤ y ⊓ a := h1
      have h2' : x ⊓ aᶜ ≤ y ⊓ aᶜ := h2
      calc x = x ⊓ a ⊔ x ⊓ aᶜ := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
        _ ≤ y ⊓ a ⊔ y ⊓ aᶜ := sup_le_sup h1' h2'
        _ = y := by rw [← inf_sup_left, sup_compl_eq_top, inf_top_eq]
    · intro h
      exact ⟨inf_le_inf_right a h, inf_le_inf_right aᶜ h⟩

end TopologyByExample.OpenProblems.Solutions.ScottBool
