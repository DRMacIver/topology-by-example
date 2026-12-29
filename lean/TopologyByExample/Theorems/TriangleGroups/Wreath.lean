/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Diagonal
import Mathlib.Tactic.Group

/-!
# Endomorphisms of the permuted power

After an inner change the map covers either the trivial endomorphism
or the identity on the base. Unless it kills the fibre group, another
conjugation makes it agree there with the identity. The trivial centre
of the fibre group removes the last freedom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

variable (f : G →* G)

private theorem centre_power {a : N} (h : ∀ x, a * x = x * a) : a = 1 := by
  funext i
  apply central
  intro z
  have he := congrFun (h (slot i z)) i
  simp only [Pi.mul_apply, slot_apply, ↓reduceIte] at he
  exact he

private theorem centralizer {g : G} (hr : g.right = 1)
    (h : ∀ x : N, g * inl x = inl x * g) : g = 1 := by
  refine SemidirectProduct.ext (centre_power ?_) hr
  intro x
  have hh := congrArg SemidirectProduct.left (h x)
  simpa only [mul_left, left_inl, right_inl, hr, map_one, MulAut.one_apply] using hh

private theorem unique (hb : base f = MonoidHom.id _)
    (hf : ∀ x : N, f (inl x) = inl x) (z) : f z = z := by
  suffices h : z⁻¹ * f z = 1 from (inv_mul_eq_one.mp h).symm
  have hh (x : N) : f (z * inl x * z⁻¹) = z * inl x * z⁻¹ := by
    have he : (z * inl x * z⁻¹).right = 1 := by simp
    have hm : z * inl x * z⁻¹ = inl (φ := φ) (z * inl x * z⁻¹).left :=
      SemidirectProduct.ext rfl he
    rw [hm, hf]
  apply centralizer
  · rw [mul_right, inv_right, right, hb, MonoidHom.id_apply, inv_mul_cancel]
  intro x
  have hc := hh x
  rw [map_mul, map_mul, map_inv, hf] at hc
  calc
    _ = z⁻¹ * (f z * inl x * (f z)⁻¹) * f z := by group
    _ = _ := by rw [hc]; group

private theorem covers_id (hb : base f = MonoidHom.id _) :
    (∃ u, ∀ z, f z = u * z * u⁻¹) ∨ ∀ u v : G, u.right = v.right → f u = f v := by
  by_cases h : entry f 1 = 1
  · exact .inr (component_right f (fun j ↦ (uniform f hb j).mpr h))
  obtain ⟨a, ha⟩ := all_inner f hb h
  let u : G := inl a
  let p := (MulAut.conj u⁻¹).toMonoidHom.comp f
  have hp (x) : p x = u⁻¹ * f x * u := by simp [p]
  have h₀ : base p = MonoidHom.id _ := by
    apply MonoidHom.ext
    intro x
    change (p (inr x)).right = x
    rw [hp, mul_right, mul_right, inv_right, right f, hb]
    simp [u]
  have h₁ (x : N) : p (inl x) = inl x := by
    rw [hp, ha, map_mul, map_mul, map_inv]
    unfold u
    group
  refine .inl ⟨u, fun z ↦ ?_⟩
  have he := unique p h₀ h₁ z
  calc
    _ = u * p z * u⁻¹ := by rw [hp]; group
    _ = _ := by rw [he]

theorem classify (f : G →* G) :
    (∃ u, ∀ z, f z = u * z * u⁻¹) ∨ ∀ u v : G, u.right = v.right → f u = f v := by
  rcases Letters.trivial_or_inner (base f) with he | ⟨a, ha⟩
  · exact .inr (component_right f (vanish_over_trivial f he))
  let u : G := inr a
  let p := (MulAut.conj u⁻¹).toMonoidHom.comp f
  have hp (x) : p x = u⁻¹ * f x * u := by simp [p]
  have h₀ : base p = MonoidHom.id _ := by
    apply MonoidHom.ext
    intro x
    change (p (inr x)).right = x
    rw [hp, mul_right, mul_right, inv_right, right f, ha, right_inr]
    change a⁻¹ * (a * x * a⁻¹) * a = x
    group
  rcases covers_id p h₀ with ⟨b, hb⟩ | h
  · refine .inl ⟨u * b, fun x ↦ ?_⟩
    calc
      _ = u * p x * u⁻¹ := by rw [hp]; group
      _ = _ := by rw [hb]; group
  · exact .inr fun x y hxy ↦ (MulAut.conj u⁻¹).injective (h x y hxy)

end PermutedPower

end TopologyByExample.TriangleGroups
