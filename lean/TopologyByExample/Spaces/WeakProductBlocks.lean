/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSwitch
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Logic.Equiv.Nat

/-!
# Countable blocks with infinitely many active places

Send one infinite half of every block into the active set, leaving
as many further active places as there are places still to assign.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I : Type}

/-- A partition into countably infinite blocks with infinitely many
active entries of the centre in each. -/
structure Blocks (L : Set I) where
  /-- The selected indices in each block. -/
  index : I × ℕ ≃ I
  /-- Infinitely many of those indices are active at the centre. -/
  ample : ∀ i : I, {n | index (i, n) ∈ L}.Infinite

variable {L : Set I}

theorem blocks [Infinite I] (h : #L = #I) : Nonempty (Blocks L) := by
  classical
  have hk : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  obtain ⟨e⟩ : Nonempty ((I × ℕ) ⊕ (I × ℕ) ≃ L) := by
    rw [← Cardinal.eq, mk_sum, lift_id, hk, add_eq_self (aleph0_le_mk I), h]
  let u (p : I × ℕ) := (e (Sum.inl p)).val
  have hu : Function.Injective u :=
    Subtype.val_injective.comp (e.injective.comp Sum.inl_injective)
  let v (p : I × ℕ) : ↥(range u)ᶜ := ⟨(e (Sum.inr p)).val, by
    rintro ⟨q, hq⟩
    exact Sum.inl_ne_inr (e.injective (Subtype.ext hq))⟩
  have hv : Function.Injective v := fun _ _ he ↦
    Sum.inr_injective (e.injective (Subtype.ext (congrArg (fun x : ↥(range u)ᶜ ↦ x.val) he)))
  obtain ⟨g⟩ := Cardinal.eq.mp ((mk_le_of_injective hv).antisymm
    ((mk_set_le _).trans_eq hk.symm))
  let f := ((Equiv.prodCongr (Equiv.refl I) Equiv.natSumNatEquivNat.symm).trans
    (Equiv.prodSumDistrib I ℕ ℕ)).trans
      ((Equiv.sumCongr (Equiv.ofInjective u hu) g).trans (Equiv.sumCompl (· ∈ range u)))
  refine ⟨f, fun i ↦ ?_⟩
  let r (n : ℕ) := Equiv.natSumNatEquivNat (Sum.inl n)
  have hr : Function.Injective r := Equiv.natSumNatEquivNat.injective.comp Sum.inl_injective
  refine (Set.infinite_range_of_injective hr).mono ?_
  rintro _ ⟨n, rfl⟩
  change f (i, r n) ∈ L
  simp only [r, f, Equiv.trans_apply, Equiv.prodCongr_apply, Prod.map_apply,
    Equiv.symm_apply_apply]
  exact (e (Sum.inl (i, n))).property

end Switch

end TopologyByExample.WeakProduct
