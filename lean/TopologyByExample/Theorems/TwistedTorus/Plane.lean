/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Lattice
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Algebra.Order.Floor.Ring

/-!
# The real augmentation hyperplane

Integral translations preserve the coordinate fractions, and permutations
reorder them. The subspace of variations along the nonintegral coordinates
gives a dimension invariant under these operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

/-- The real hyperplane containing the augmentation lattice. -/
abbrev Plane (ι : Type*) [Fintype ι] := zeroSum ι ℝ

variable {ι : Type*} [Fintype ι]

/-- Include the lattice in its real span. -/
def embed : Lattice ι →+ Plane ι where
  toFun n := ⟨fun i ↦ (n.val i : ℝ), by
    change ∑ i, (n.val i : ℝ) = 0
    rw [← Int.cast_sum, sum_zero, Int.cast_zero]⟩
  map_zero' := by ext; simp
  map_add' n m := by ext; simp

theorem embed_apply (n : Lattice ι) (i : ι) :
    (embed n).val i = (n.val i : ℝ) := rfl

theorem embed_injective : Function.Injective (embed (ι := ι)) := by
  intro n m h
  ext i
  exact Int.cast_injective (α := ℝ) (congrArg (fun v : Plane ι ↦ v.val i) h)

theorem embed_permute (σ : Equiv.Perm ι) (n : Lattice ι) :
    embed (permute σ n) = permute σ (embed n) := rfl

/-- Directions in which the integral coordinates of a point stay fixed. -/
def tangent (v : Plane ι) : Submodule ℝ (Plane ι) where
  carrier := {w | ∀ i, Int.fract (v.val i) = 0 → w.val i = 0}
  zero_mem' := by intro i _; rfl
  add_mem' := by
    intro y z hy hz i hi
    change y.val i + z.val i = 0
    rw [hy i hi, hz i hi, add_zero]
  smul_mem' := by
    intro a y hy i hi
    change a * y.val i = 0
    rw [hy i hi, mul_zero]

theorem tangent_zero (v : Plane ι) (w : tangent v) (i : ι)
    (hi : Int.fract (v.val i) = 0) : w.val.val i = 0 := w.property i hi

/-- Dimension of the fibre cell containing a point. -/
def height (v : Plane ι) : ℕ := Module.finrank ℝ (tangent v)

theorem tangent_embed_add (n : Lattice ι) (v : Plane ι) :
    tangent (embed n + v) = tangent v := by
  ext w
  change (∀ i, Int.fract ((n.val i : ℝ) + v.val i) = 0 → w.val i = 0) ↔ _
  simp_rw [add_comm (_ : ℝ) (v.val _), Int.fract_add_intCast]
  rfl

theorem height_permute (σ : Equiv.Perm ι) (v : Plane ι) :
    height (permute σ v) = height v := by
  let e : tangent v ≃ₗ[ℝ] tangent (permute σ v) :=
    { toFun := fun w ↦ ⟨permute σ w.val, fun i hi ↦ w.property (σ.symm i) hi⟩
      invFun := fun w ↦ ⟨permute σ.symm w.val, fun i hi ↦ w.property (σ i)
        (by simpa [permute_apply] using hi)⟩
      left_inv := fun w ↦ Subtype.ext ((permute σ).left_inv w.val)
      right_inv := fun w ↦ Subtype.ext ((permute σ).right_inv w.val)
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  exact e.finrank_eq.symm

theorem height_translate (n : Lattice ι) (σ : Equiv.Perm ι) (v : Plane ι) :
    height (embed n + permute σ v) = height v := by
  rw [height, tangent_embed_add]
  exact height_permute _ _

end TopologyByExample.TwistedTorus
