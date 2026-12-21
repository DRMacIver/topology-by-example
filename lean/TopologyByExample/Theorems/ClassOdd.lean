/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClassSize
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Algebra.Ring.Parity

/-!
# Recovering odd inseparability class sizes in a product

When the first factor has only one- and two-element inseparability classes,
the parity of a product class determines whether the size of an odd class
in the second factor has been doubled.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ClassSize

/-- Every inseparability class has either one or two points. -/
def Few (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, Nat.card ↥{z : X | Inseparable z x} = 1 ∨ Nat.card ↥{z : X | Inseparable z x} = 2

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem card_product (p : X × Y) :
    Nat.card ↥{z : X × Y | Inseparable z p} =
      Nat.card ↥{z : X | Inseparable z p.1} * Nat.card ↥{z : Y | Inseparable z p.2} := by
  rw [← Nat.card_prod]
  apply Nat.card_congr
  exact {
    toFun := fun z ↦ (⟨z.val.1, (inseparable_prod.mp z.property).1⟩,
      ⟨z.val.2, (inseparable_prod.mp z.property).2⟩)
    invFun := fun z ↦ ⟨(z.1.val, z.2.val), inseparable_prod.mpr ⟨z.1.property, z.2.property⟩⟩
    left_inv := fun _ ↦ rfl
    right_inv := fun _ ↦ rfl }

/-- When the second factor has distinct odd class sizes, a homeomorphism
preserves the second coordinate up to inseparability. -/
theorem snd_odd [Finite Y] (hX : Few X) (hY : Distinct Y)
    (ho : ∀ y : Y, Odd (Nat.card ↥{z : Y | Inseparable z y}))
    (e : X × Y ≃ₜ X × Y) (p : X × Y) : Inseparable (e p).2 p.2 := by
  let d : ↥{z : X × Y | Inseparable z p} ≃ ↥{z : X × Y | Inseparable z (e p)} :=
    e.toEquiv.subtypeEquiv fun _ ↦ e.isInducing.inseparable_iff.symm
  have he := Nat.card_congr d
  rw [card_product, card_product] at he
  apply hY _ _ ∘ Finite.card_eq.mp
  obtain ⟨m, hm⟩ := ho p.2
  obtain ⟨n, hn⟩ := ho (e p).2
  rcases hX p.1 with hx | hx <;> rcases hX (e p).1 with hy | hy <;>
    rw [hx, hy] at he <;> omega

end TopologyByExample.ClassSize
