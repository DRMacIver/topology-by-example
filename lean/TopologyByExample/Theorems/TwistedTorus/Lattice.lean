/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Pi
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Algebra.Group.Equiv.TypeTags
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Permuting the augmentation lattice

The integer vectors of coordinate sum zero have the same permutation
action as the real hyperplane they span. Pairwise coordinate differences
play the role of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

/-- The kernel of the sum of coordinates. -/
def zeroSum (ι R : Type*) [Fintype ι] [CommRing R] : Submodule R (ι → R) where
  carrier := {v | ∑ i, v i = 0}
  zero_mem' := by simp
  add_mem' := by
    intro v w hv hw
    change ∑ i, v i = 0 at hv
    change ∑ i, w i = 0 at hw
    simp [Finset.sum_add_distrib, hv, hw]
  smul_mem' := by
    intro r v hv
    change ∑ i, v i = 0 at hv
    simp [← Finset.mul_sum, hv]

/-- The augmentation lattice. -/
abbrev Lattice (ι : Type*) [Fintype ι] := zeroSum ι ℤ

variable {ι R : Type*} [Fintype ι] [CommRing R]

theorem sum_zero (v : zeroSum ι R) : ∑ i, v.val i = 0 := v.property

/-- Permute coordinates on the zero-sum submodule. -/
def permute (σ : Equiv.Perm ι) : zeroSum ι R ≃ₗ[R] zeroSum ι R where
  toFun v := ⟨v.val ∘ σ.symm, (σ.symm.sum_comp _).trans (sum_zero v)⟩
  invFun v := ⟨v.val ∘ σ, (Equiv.sum_comp σ _).trans (sum_zero v)⟩
  left_inv v := by ext i; exact congrArg v.val (σ.symm_apply_apply i)
  right_inv v := by ext i; exact congrArg v.val (σ.apply_symm_apply i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem permute_apply (σ : Equiv.Perm ι) (v : zeroSum ι R) (i : ι) :
    (permute σ v).val i = v.val (σ.symm i) := rfl

theorem permute_one (v : zeroSum ι R) : permute 1 v = v := rfl

theorem permute_mul (σ τ : Equiv.Perm ι) (v : zeroSum ι R) :
    permute (σ * τ) v = permute σ (permute τ v) := rfl

/-- The permutation action, written multiplicatively to form a semidirect product. -/
def latticeAction (ι : Type*) [Fintype ι] :
    Equiv.Perm ι →* MulAut (Multiplicative (Lattice ι)) where
  toFun σ := AddEquiv.toMultiplicative (permute σ).toAddEquiv
  map_one' := MulEquiv.ext fun _ ↦ rfl
  map_mul' _ _ := MulEquiv.ext fun _ ↦ rfl

variable [DecidableEq ι]

/-- A coordinate difference in the lattice. -/
def root (i j : ι) : Lattice ι :=
  ⟨fun k ↦ (if k = i then 1 else 0) - (if k = j then 1 else 0), by
    change ∑ k, ((if k = i then (1 : ℤ) else 0) - (if k = j then 1 else 0)) = 0
    simp [Finset.sum_sub_distrib]⟩

theorem root_apply (i j k : ι) :
    (root i j).val k = (if k = i then 1 else 0) - (if k = j then 1 else 0) := rfl

theorem permute_root (σ : Equiv.Perm ι) (i j : ι) :
    permute σ (root i j) = root (σ i) (σ j) := by
  ext k
  simp [permute_apply, root_apply, Equiv.symm_apply_eq]

theorem root_add_root (i j k : ι) : root i j + root j k = root i k := by
  ext m
  exact sub_add_sub_cancel _ _ _

end TopologyByExample.TwistedTorus
