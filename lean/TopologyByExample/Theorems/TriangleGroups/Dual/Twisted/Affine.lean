/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Crossing
public import TopologyByExample.Theorems.TriangleGroups.Lift
import Mathlib.Tactic.Abel

/-!
# Extending three values to a crossed homomorphism

Make the proposed values translation parts of affine permutations
of the coefficient group. The rotation presentation gives an
action by those permutations, hence a crossed homomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Equiv

variable {G A : Type} [Group G] [AddCommGroup A] (a : Rep G A)

/-- Affine permutation with prescribed linear and translation parts. -/
def affine (g : G) (u : A) : Perm A where
  toFun x := u + a g x
  invFun x := a g⁻¹ (x - u)
  left_inv x := by simp only [add_sub_cancel_left, act_inv]
  right_inv x := by simp only [act_inv']; abel

theorem affine_apply (g : G) (u x : A) : affine a g u x = u + a g x := rfl

theorem affine_one : affine a 1 0 = 1 := by
  ext x
  rw [affine_apply, act_one, zero_add, Perm.one_apply]

theorem affine_mul (g h : G) (u v : A) :
    affine a g u * affine a h v = affine a (g * h) (u + a g v) := by
  ext x
  rw [Perm.mul_apply, affine_apply, affine_apply, affine_apply, map_add, act_mul, add_assoc]

theorem affine_pow (g : G) (u : A) (n : ℕ) :
    affine a g u ^ n = affine a (g ^ n) (norm a g n u) := by
  induction n with
  | zero => simp [norm_apply, affine_one]
  | succ n ih => rw [pow_succ', ih, affine_mul, pow_succ', norm_first]

theorem affine_power {g : G} {n : ℕ} (hg : g ^ n = 1) {u : A}
    (hu : norm a g n u = 0) : affine a g u ^ n = 1 := by
  rw [affine_pow, hg, hu, affine_one]

/-- Group elements with the prescribed linear part. -/
def affineElements (F : G →* Perm A) : Subgroup G where
  carrier := {g | ∃ u, F g = affine a g u}
  one_mem' := ⟨0, (map_one F).trans (affine_one a).symm⟩
  mul_mem' := by
    rintro g h ⟨u, hu⟩ ⟨v, hv⟩
    exact ⟨u + a g v, by rw [map_mul, hu, hv, affine_mul]⟩
  inv_mem' := by
    rintro g ⟨u, hu⟩
    refine ⟨-(a g⁻¹ u), ?_⟩
    rw [map_inv, hu]
    symm
    apply eq_inv_of_mul_eq_one_left
    rw [affine_mul, inv_mul_cancel, neg_add_cancel, affine_one]

variable {t : Signature}

theorem crossed_exists (a : Rep t.D A) (u v w : A)
    (hu : norm a (t.rot 0) (t.n 0) u = 0)
    (hv : norm a (t.rot 1) (t.n 1) v = 0)
    (hw : norm a (t.rot 2) (t.n 2) w = 0)
    (hp : u + a (t.rot 0) v + a (t.rot 0 * t.rot 1) w = 0) :
    ∃ f, Crossed a f ∧ f (t.rot 0) = u ∧ f (t.rot 1) = v := by
  have hc : (affine a (t.rot 0) u * affine a (t.rot 1) v) ^ t.n 2 = 1 := by
    have he : affine a (t.rot 0) u * affine a (t.rot 1) v = (affine a (t.rot 2) w)⁻¹ := by
      apply eq_inv_of_mul_eq_one_left
      rw [affine_mul, affine_mul, hp, show t.rot 0 * t.rot 1 * t.rot 2 = 1 from t.rot_product 0,
        affine_one]
    rw [he, inv_pow, affine_power a (t.rot_pow 2) hw, inv_one]
  obtain ⟨F, hx, hy⟩ := t.exists_hom _ _ (affine_power a (t.rot_pow 0) hu)
    (affine_power a (t.rot_pow 1) hv) hc
  have hall := t.generated (H := affineElements a F) ⟨_, hx⟩ ⟨_, hy⟩
  refine ⟨fun g ↦ F g 0, ?_, by simp [hx, affine_apply],
    by simp [hy, affine_apply]⟩
  intro g h
  obtain ⟨x, hg⟩ := (show g ∈ affineElements a F by rw [hall]; exact Subgroup.mem_top _)
  simp only [map_mul, Perm.mul_apply, hg, affine_apply, map_zero, add_zero]

end TopologyByExample.TriangleGroups.Dual.Twisted
