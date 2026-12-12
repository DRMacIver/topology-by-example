/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.Topology.Algebra.ConstMulAction

/-!
# Restricting an action to a finite cyclic subgroup

An element of finite order acts by its powers, with exponents taken modulo its order.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace TopologyByExample.AsphericalCW

/-- A nontrivial finite-order element of a free continuous action over `q` induces a free
continuous cyclic action over `q` of the same order. -/
public theorem with_cyclic_action {G E X : Type*} [Group G] [TopologicalSpace E] [MulAction G E]
    [IsCancelSMul G E] [ContinuousConstSMul G E] {q : E → X}
    (hq : ∀ (k : G) (e : E), q (k • e) = q e) (g : G) (hg : 1 < orderOf g)
    (h : ∀ (p : ℕ) [NeZero p] [AddAction (ZMod p) E] [IsCancelVAdd (ZMod p) E]
      [ContinuousConstVAdd (ZMod p) E], 1 < p →
      (∀ (k : ZMod p) (e : E), q (k +ᵥ e) = q e) → False) : False := by
  have : NeZero (orderOf g) := ⟨(Nat.zero_lt_of_lt hg).ne'⟩
  let : AddAction (ZMod (orderOf g)) E :=
    { vadd := fun k e ↦ g ^ k.val • e
      zero_vadd := fun e ↦ by
        change g ^ (0 : ZMod (orderOf g)).val • e = e
        simp
      add_vadd := fun a b e ↦ by
        change g ^ (a + b).val • e = g ^ a.val • (g ^ b.val • e)
        rw [ZMod.val_add, pow_mod_orderOf, pow_add, mul_smul] }
  have : IsCancelVAdd (ZMod (orderOf g)) E :=
    { left_cancel' := fun a b c hab ↦ IsCancelSMul.left_cancel (g ^ a.val) b c hab
      right_cancel' := fun a b e hab ↦ by
        have hp : g ^ a.val = g ^ b.val := IsCancelSMul.right_cancel _ _ e hab
        apply ZMod.val_injective (orderOf g)
        simpa only [Nat.mod_eq_of_lt (ZMod.val_lt a), Nat.mod_eq_of_lt (ZMod.val_lt b)] using
          (pow_inj_mod.mp hp) }
  have : ContinuousConstVAdd (ZMod (orderOf g)) E :=
    ⟨fun k ↦ continuous_const_smul (g ^ k.val)⟩
  exact h (orderOf g) hg (fun k e ↦ hq (g ^ k.val) e)

end TopologyByExample.AsphericalCW
