/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClassSize
import TopologyByExample.Theorems.ClassLayer
import Mathlib.Dynamics.PeriodicPts.Lemmas

/-!
# Periodicity over finite factors with distinct class sizes

The projected maps on the first factor have a common period since there
are only finitely many layers. The remaining permutations of the finite
fibres also have a uniform period.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.ClassSize

variable {X Y : Type*}

/-- The factorial of the fibre size is a period for every injective map
which fixes the first coordinate. -/
theorem iterate_fibre [Finite Y] (f : X × Y → X × Y) (hi : Injective f)
    (h : ∀ p, (f p).1 = p.1) : f^[Nat.factorial (Nat.card Y)] = id := by
  let := Fintype.ofFinite Y
  rw [Nat.card_eq_fintype_card]
  funext ⟨x, y⟩
  let g (z : Y) := (f (x, z)).2
  have hg : Injective g := fun a b hab ↦
    congrArg Prod.snd (hi (Prod.ext ((h (x, a)).trans (h (x, b)).symm) hab))
  have hs : Semiconj (Prod.mk x) g f := fun z ↦ Prod.ext (h (x, z)).symm rfl
  rw [← hs.iterate_right, injective_iff_iterate_factorial_card_eq_id.mp hg]
  rfl

variable [TopologicalSpace X] [TopologicalSpace Y] [T0Space X]

/-- For a T₀ first factor with torsion homeomorphism group, a finite second
factor whose inseparability classes differ in size preserves periodicity. -/
theorem torsion_prod [TorsionHomeomorphismGroup X] [Finite Y] (h : Distinct Y) :
    TorsionHomeomorphismGroup (X × Y) := by
  classical
  let := Fintype.ofFinite Y
  refine ⟨fun e ↦ ?_⟩
  let f (y : Y) : X ≃ₜ X :=
    { toFun := fun x ↦ (e (x, y)).1
      invFun := fun x ↦ (e.symm (x, y)).1
      left_inv := fun x ↦ (layer_inverse (snd h) e x y).eq
      right_inv := fun x ↦ (layer_inverse (snd h) e.symm x y).eq
      continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
      continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst }
  have he (x : X) (y : Y) (k : ℕ) : Inseparable (e^[k] (x, y)) ((f y)^[k] x, y) := by
    induction k with
    | zero => exact Inseparable.refl _
    | succ k ih =>
      rw [iterate_succ_apply', iterate_succ_apply']
      exact (ih.map e.continuous).trans ((Inseparable.refl _).prod (snd h e _))
  choose n hn hid using fun y ↦ TorsionHomeomorphismGroup.out (f y)
  refine ⟨(∏ y, n y) * Nat.factorial (Nat.card Y),
    Nat.mul_pos (Finset.prod_pos fun y _ ↦ hn y) (Nat.factorial_pos _), ?_⟩
  rw [iterate_mul]
  refine iterate_fibre _ (e.injective.iterate _) ?_
  rintro ⟨x, y⟩
  refine ((he x y (∏ z, n z)).map continuous_fst).eq.trans ?_
  obtain ⟨m, hm⟩ := Finset.dvd_prod_of_mem n (Finset.mem_univ y)
  rw [hm, iterate_mul, hid y, iterate_id]
  rfl

end TopologyByExample.ClassSize
