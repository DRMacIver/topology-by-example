/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Component

/-!
# Restrictions of permuted power endomorphisms

Each endomorphism preserves the fibre subgroup. Its restriction there
intertwines permutations up to conjugation in each target factor.
The transitivity of the point stabilizer rules out every off-diagonal
component for maps over the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

variable (f : G →* G)

/-- The induced endomorphism of the base group. -/
@[expose] def base : Gamma →* Gamma := (rightHom.comp f).comp inr

theorem right (x) : (f x).right = base f x.right := component (rightHom.comp f) x

theorem normal (x : N) : (f (inl x)).right = 1 := kill (rightHom.comp f) x

/-- One target component of the restriction to the fibre. -/
@[expose] def entry (j : Fin 17) : N →* Gamma where
  toFun x := (f (inl x)).left j
  map_one' := by rw [map_one, map_one]; rfl
  map_mul' x y := by rw [map_mul, map_mul, mul_left, normal, map_one]; rfl

theorem entry_apply (j x) : entry f j x = (f (inl x)).left j := rfl

theorem skew_equivariance (j g x) :
    entry f j (φ g x) = (f (inr g)).left j *
      entry f ((ρ (base f g))⁻¹ j) x * ((f (inr g)).left j)⁻¹ := by
  have h : f (inl (φ g x)) * f (inr g) = f (inr g) * f (inl x) := by
    rw [inl_aut, map_mul, map_mul, map_inv, map_inv, inv_mul_cancel_right]
  have he := congrArg (fun z : G ↦ z.left j) h
  simp only [mul_left, normal, map_one, MulAut.one_apply, Pi.mul_apply, φ_apply] at he
  rw [entry_apply, entry_apply, eq_mul_inv_iff_mul_eq]
  exact he

theorem vanish (i j g) (hg : ρ g i ≠ i) (hj : ρ (base f g) j = j) :
    (entry f j).comp (slot i) = 1 := by
  apply slot_vanish _ i g hg ((f (inr g)).left j)
  intro x
  rw [skew_equivariance, Equiv.Perm.inv_eq_iff_eq.mpr hj.symm]

theorem off_diagonal (hb : base f = MonoidHom.id _) (i j) (h : i ≠ j) :
    (entry f j).comp (slot i) = 1 := by
  obtain ⟨g, hg, hj⟩ := move i j h
  apply vanish _ _ _ g hg
  rwa [hb, MonoidHom.id_apply]

theorem entry_ext (j : Fin 17) (u : N →* Gamma)
    (h : ∀ i, (entry f j).comp (slot i) = u.comp (slot i)) : entry f j = u := by
  apply MonoidHom.ext
  intro x
  refine slots (P := fun y ↦ entry f j y = u y) (by simp) ?_ ?_ x
  · exact fun i y ↦ DFunLike.congr_fun (h i) y
  · intro a b ha hb
    rw [map_mul, map_mul, ha, hb]

theorem component_right (h : ∀ j, entry f j = 1) (u v : G) (hu : u.right = v.right) :
    f u = f v := by
  have hk (x : G) : f x = f (inr x.right) := by
    have h₀ : f (inl x.left) = 1 :=
      SemidirectProduct.ext (funext fun j ↦ DFunLike.congr_fun (h j) x.left) (normal _ _)
    calc
      _ = f (inl x.left * inr x.right) := (congrArg f (inl_left_mul_inr_right x)).symm
      _ = _ := by rw [map_mul, h₀, one_mul]
  rw [hk u, hk v, hu]

theorem vanish_over_trivial (hb : base f = 1) (j) : entry f j = 1 := by
  apply entry_ext
  intro i
  obtain ⟨k, hk⟩ := exists_ne i
  obtain ⟨g, hg, _⟩ := move i k hk.symm
  exact vanish f _ _ _ hg (by simp [hb])

end PermutedPower

end TopologyByExample.TriangleGroups
