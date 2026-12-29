/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Deck
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Coinvariants of the augmentation lattice

The full cycle makes all consecutive differences equal in the coinvariants.
A permutation interchanging 1 and 2 while fixing 0 identifies a single
step with two successive steps, so the differences vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open SemidirectProduct

/-- The coordinate differences from any chosen point generate the lattice. -/
theorem root_decomposition {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p : ι) (v : Lattice ι) : ∑ i, v.val i • root i p = v := by
  ext j
  rw [Submodule.coe_sum, Finset.sum_apply]
  simp only [Submodule.coe_smul_of_tower, Pi.smul_apply, smul_eq_mul, root_apply, mul_sub,
    Finset.sum_sub_distrib, ← Finset.sum_mul, sum_zero, zero_mul, sub_zero]
  simp

variable {Γ A : Type*} [Group Γ] (ρ : Γ →* Equiv.Perm (Fin 7))

private theorem lattice_vanish [AddCommGroup A] (f : Lattice (Fin 7) →+ A)
    (hf : ∀ (g : Γ) i j, f (root (ρ g i) (ρ g j)) = f (root i j))
    (a t : Γ) (ha : ∀ i, ρ a i = i + 1) (ht : ρ t 0 = 0 ∧ ρ t 1 = 2) :
    ∀ v, f v = 0 := by
  have step (i j) : f (root (i + 1) (j + 1)) = f (root i j) := by
    rw [← ha, ← ha, hf]
  have h : f (root 1 0) = 0 := by
    have d := hf t 1 0
    rw [ht.1, ht.2, ← root_add_root 2 1 0, map_add, add_eq_right] at d
    exact (step 1 0).symm.trans d
  have next (i) (hi : f (root i 0) = 0) : f (root (i + 1) 0) = 0 := by
    rw [← root_add_root _ 1 0, map_add, h, add_zero]
    exact (step i 0).trans hi
  have hz (i) : f (root i 0) = 0 := by
    induction i using Fin.induction with
    | zero =>
      have h₀ : root (0 : Fin 7) 0 = 0 := add_eq_left.mp (root_add_root 0 0 0)
      rw [h₀, map_zero]
    | succ i ih =>
      have hs : ∀ k : Fin 6, k.succ = k.castSucc + 1 := by decide
      rw [hs]
      exact next i.castSucc ih
  intro v
  rw [← root_decomposition 0 v, map_sum]
  simp [map_zsmul, hz]

/-- Every homomorphism to an abelian group kills all translations if
the action includes the cycle and an element fixing zero and sending 1 to 2. -/
theorem shift_vanish [CommGroup A] (F : Deck ρ →* A) (a t : Γ)
    (ha : ∀ i, ρ a i = i + 1) (ht : ρ t 0 = 0 ∧ ρ t 1 = 2) (v : Lattice (Fin 7)) :
    F (shift ρ v) = 1 := by
  let f : Lattice (Fin 7) →+ Additive A := (F.comp inl).toAdditiveRight
  have hf (g : Γ) (i j) : f (root (ρ g i) (ρ g j)) = f (root i j) := by
    have h := congrArg F (lift_shift_root ρ g i j)
    rw [map_mul, map_mul, mul_comm (F (inr g)), mul_right_cancel_iff] at h
    exact congrArg Additive.ofMul h.symm
  exact congrArg Additive.toMul (lattice_vanish ρ f hf a t ha ht v)

end TopologyByExample.TwistedTorus
