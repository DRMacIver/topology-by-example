/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.BaseMap
public import TopologyByExample.Spaces.ReflectedPower.Diagonal
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Group

/-!
# Rigidity of the reflected-base extension

After conjugating on the base and then on the fibre, the
automorphism fixes the fibre pointwise and induces the identity
on the quotient. The trivial centre of the fibre forces equality
on every coset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (N slot slot_apply)

private theorem centralizer {g : TotalGroup} (hr : g.right = 1)
    (h : ∀ x : N, g * inl x = inl x * g) : g = 1 := by
  refine SemidirectProduct.ext (funext fun i ↦ ?_) hr
  apply PermutedPower.central
  intro z
  have hh := congrArg (fun u : TotalGroup ↦ u.left i) (h (slot i z))
  simp only [mul_left, left_inl, right_inl, hr, map_one, MulAut.one_apply, Pi.mul_apply,
    slot_apply, ↓reduceIte] at hh
  exact hh

private theorem unique (F : TotalGroup ≃* TotalGroup) (hb : ∀ z, (F z).right = z.right)
    (hf : ∀ x : N, F (inl x) = inl x) (z : TotalGroup) : F z = z := by
  suffices h : z⁻¹ * F z = 1 from (inv_mul_eq_one.mp h).symm
  apply centralizer
  · rw [mul_right, inv_right, hb, inv_mul_cancel]
  intro x
  have hh : F (z * inl x * z⁻¹) = z * inl x * z⁻¹ := by
    have he : (z * inl x * z⁻¹).right = 1 := by simp
    have hm : z * inl x * z⁻¹ = inl (φ := φ) (z * inl x * z⁻¹).left :=
      SemidirectProduct.ext rfl he
    rw [hm, hf]
  rw [map_mul, map_mul, map_inv, hf] at hh
  calc
    _ = z⁻¹ * (F z * inl x * (F z)⁻¹) * F z := by group
    _ = _ := by rw [hh]; group

theorem automorphism_inner (F : TotalGroup ≃* TotalGroup) :
    ∃ t, ∀ z, F z = t * z * t⁻¹ := by
  obtain ⟨u, hu⟩ := base_inner _ (base_onto F) (preserves F)
  let v : TotalGroup := inr u
  let G := F.trans (MulAut.conj v⁻¹)
  have hg (z) : G z = v⁻¹ * F z * v := by simp [G]
  have hb (z) : (G z).right = z.right := by
    have hr : (F z).right = u * z.right * u⁻¹ :=
      (right_eq F.toMonoidHom z).trans (hu _)
    rw [hg, mul_right, mul_right, inv_right, hr, show v.right = u from rfl]
    group
  obtain ⟨a, ha⟩ := inner_fibre G hb
  let w : TotalGroup := inl a
  let H := G.trans (MulAut.conj w⁻¹)
  have hh (z) : H z = w⁻¹ * G z * w := by simp [H]
  have h₀ (z) : (H z).right = z.right := by
    rw [hh, mul_right, mul_right, inv_right, hb, show w.right = 1 from rfl]
    simp
  have h₁ (x : N) : H (inl x) = inl x := by
    rw [hh, ha, map_mul, map_mul, map_inv]
    unfold w
    group
  refine ⟨v * w, fun z ↦ ?_⟩
  calc
    _ = (v * w) * H z * (v * w)⁻¹ := by rw [hh, hg]; group
    _ = _ := by rw [unique H h₀ h₁]

assert_standard_axioms automorphism_inner

end TopologyByExample.TriangleGroups.Reflected
