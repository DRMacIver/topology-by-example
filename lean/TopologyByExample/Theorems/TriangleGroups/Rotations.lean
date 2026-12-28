/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Signature
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.FinCases

/-!
# Generators and perfectness of the triangle group

A third rotation is determined by the first two. The pairwise coprime
orders force every rotation to vanish in the abelianization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups

/-- A group element killed by two coprime exponents is trivial. -/
theorem eq_one_of_orders {G : Type*} [Group G] {x : G} {n m : ℕ}
    (hn : x ^ n = 1) (hm : x ^ m = 1) (h : n.Coprime m) : x = 1 :=
  orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_one (h.gcd_eq_one ▸
    Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one hn) (orderOf_dvd_of_pow_eq_one hm)))

namespace Signature

variable (t : Signature)

/-- The first two rotations generate the even subgroup. -/
theorem generated {H : Subgroup t.D} (h₀ : t.rot 0 ∈ H) (h₁ : t.rot 1 ∈ H) : H = ⊤ := by
  have pair (i) : ∃ x ∈ H, (x : t.W) = t.s 2 * t.s i := by
    fin_cases i
    · exact ⟨t.rot 1, h₁, rfl⟩
    · refine ⟨(t.rot 0)⁻¹, H.inv_mem h₀, ?_⟩
      change (t.s 1 * t.s 2)⁻¹ = t.s 2 * t.s 1
      rw [mul_inv_rev, inv, inv]
    · exact ⟨1, H.one_mem, (t.self 2).symm⟩
  have all (w : t.W) : ∃ x ∈ H, w = (x : t.W) ∨ w = (x : t.W) * t.s 2 := by
    induction w using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => exact ⟨1, H.one_mem, Or.inl rfl⟩
    | mul_simple_right w i ih =>
      obtain ⟨x, hx, h⟩ := ih
      obtain ⟨y, hy, he⟩ := pair i
      rcases h with rfl | rfl
      · refine ⟨x * y⁻¹, H.mul_mem hx (H.inv_mem hy), Or.inr ?_⟩
        rw [Subgroup.coe_mul, Subgroup.coe_inv, he, mul_inv_rev, inv, inv,
          mul_assoc, cancel']
        rfl
      · refine ⟨x * y, H.mul_mem hx hy, Or.inl ?_⟩
        rw [Subgroup.coe_mul, he, mul_assoc]
        rfl
  refine top_unique fun x _ ↦ ?_
  obtain ⟨y, hy, he | he⟩ := all x
  · rwa [show x = y from Subtype.ext he]
  · have h := MonoidHom.mem_ker.mp x.property
    rw [he, map_mul, MonoidHom.mem_ker.mp y.property, parity_s, one_mul] at h
    exact ((by decide : (-1 : ℤˣ) ≠ 1) h).elim

theorem hom_ext {G : Type*} [Group G] {f g : t.D →* G}
    (h₀ : f (t.rot 0) = g (t.rot 0)) (h₁ : f (t.rot 1) = g (t.rot 1)) : f = g := by
  have h := t.generated (H := f.eqLocus g) h₀ h₁
  exact MonoidHom.ext fun x ↦ (show x ∈ f.eqLocus g by rw [h]; exact mem_top _)


theorem abelian_trivial {G : Type*} [CommGroup G] (f : t.D →* G) (i : Fin 3) :
    f (t.rot i) = 1 := by
  have h : f (t.rot i) = (f (t.rot (i + 1)) * f (t.rot (i + 2)))⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    rw [← mul_assoc, ← map_mul, ← map_mul, rot_product, map_one]
  refine eq_one_of_orders (n := t.n i) (m := t.n (i + 1) * t.n (i + 2)) ?_ ?_
    ((t.coprime i _ ((by decide : ∀ j : Fin 3, j ≠ j + 1) i)).mul_right
      (t.coprime i _ ((by decide : ∀ j : Fin 3, j ≠ j + 2) i)))
  · rw [← map_pow, rot_pow, map_one]
  · rw [h, inv_pow, mul_pow, ← map_pow, pow_mul, rot_pow, one_pow, map_one,
      Nat.mul_comm, ← map_pow, pow_mul, rot_pow, one_pow, map_one, one_mul, inv_one]

instance : Group.IsPerfect t.D := by
  rw [Group.isPerfect_def, ← Group.Abelianization.ker_of]
  exact t.generated (t.abelian_trivial _ _) (t.abelian_trivial _ _)

/-- If one of the three rotations is in the kernel, so is the next. -/
theorem next_dead {G : Type*} [Group G] (f : t.D →* G) (i : Fin 3)
    (h : f (t.rot i) = 1) : f (t.rot (i + 1)) = 1 := by
  have he := congrArg f (t.rot_product i)
  rw [map_mul, map_mul, h, one_mul, map_one, ← eq_inv_iff_mul_eq_one] at he
  refine eq_one_of_orders ?_ ?_
    (t.coprime (i + 1) (i + 2) ((by decide : ∀ j : Fin 3, j + 1 ≠ j + 2) i))
  · rw [← map_pow, rot_pow, map_one]
  · rw [he, inv_pow, ← map_pow, rot_pow, map_one, inv_one]

theorem nontrivial_at {G : Type*} [Group G] {f : t.D →* G} (h : f ≠ 1) (i : Fin 3) :
    f (t.rot i) ≠ 1 := by
  intro he
  have h₁ := t.next_dead f i he
  have h₂ := t.next_dead f (i + 1) h₁
  apply h
  apply t.hom_ext <;> fin_cases i <;> first | exact he | exact h₁ | exact h₂

end Signature

end TopologyByExample.TriangleGroups
