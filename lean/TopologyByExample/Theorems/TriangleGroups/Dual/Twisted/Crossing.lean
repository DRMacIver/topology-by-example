/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Norm
public import TopologyByExample.Theorems.TriangleGroups.Rotations

/-!
# Crossed homomorphisms and rotations

A crossed homomorphism on a triangle group is determined by its
values on the first two rotations. The three values satisfy three
norm equations and one linear equation for the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G H A B : Type} [Group G] [Group H] [AddCommGroup A] [AddCommGroup B]

/-- The additive crossed homomorphism identity. -/
def Crossed (a : Rep G A) (f : G → A) : Prop := ∀ g h, f (g * h) = f g + a g (f h)

variable {a : Rep G A} {b : Rep G B} {f : G → A}

theorem Crossed.one (h : Crossed a f) : f 1 = 0 := by
  have e := h 1 1
  rw [one_mul, act_one] at e
  exact (add_left_cancel ((add_zero (f 1)).trans e)).symm

theorem Crossed.pre (h : Crossed a f) (p : H →* G) : Crossed (a.comp p) (f ∘ p) := by
  intro x y
  rw [Function.comp_apply, map_mul, h]
  rfl

theorem Crossed.post (h : Crossed a f) {p : A →ₗ[ℤ] B} (hp : Equivariant a b p) :
    Crossed b (p ∘ f) := by
  intro x y
  rw [Function.comp_apply, h, map_add, hp]
  rfl

theorem Crossed.pow (h : Crossed a f) (g) (n : ℕ) : f (g ^ n) = norm a g n (f g) := by
  induction n with
  | zero => simp [h.one, norm_apply]
  | succ n ih => rw [pow_succ', h, ih, norm_first]

variable {t : Signature}

theorem Crossed.rotation {a : Rep t.D A} {f : t.D → A} (h : Crossed a f) (i : Fin 3) :
    norm a (t.rot i) (t.n i) (f (t.rot i)) = 0 := by
  rw [← h.pow, t.rot_pow, h.one]

theorem Crossed.product {a : Rep t.D A} {f : t.D → A} (h : Crossed a f) :
    f (t.rot 0) + a (t.rot 0) (f (t.rot 1)) +
      a (t.rot 0 * t.rot 1) (f (t.rot 2)) = 0 := by
  rw [← h, ← h, show t.rot 0 * t.rot 1 * t.rot 2 = 1 from t.rot_product 0, h.one]

theorem Crossed.ext {a : Rep t.D A} {f g : t.D → A} (h : Crossed a f) (k : Crossed a g)
    (hx : f (t.rot 0) = g (t.rot 0)) (hy : f (t.rot 1) = g (t.rot 1)) : f = g := by
  let U : Subgroup t.D := {
    carrier := {x | f x = g x}
    one_mem' := h.one.trans k.one.symm
    mul_mem' := by
      intro x y ex ey
      change f (x * y) = g (x * y)
      rw [h, k, show f x = g x from ex, show f y = g y from ey]
    inv_mem' := by
      intro x ex
      change f x⁻¹ = g x⁻¹
      apply act_injective a x
      apply add_left_cancel (a := f x)
      have he := h x x⁻¹
      rw [← he, show f x = g x from ex, ← k, mul_inv_cancel, h.one, k.one] }
  funext x
  exact (show x ∈ U by rw [t.generated (H := U) hx hy]; exact Subgroup.mem_top _)

end TopologyByExample.TriangleGroups.Dual.Twisted
