/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Permutation
import Mathlib.Tactic.Group

/-!
# Which automorphisms can occur on the base

The first projection preserves its label kernel by the fibre
product condition. Preservation of the permutation kernel imposes
the original second label as well. The two word tests now give
inner transformations with compatible conjugators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup Function

namespace TopologyByExample.TriangleGroups.Reflected

open Signature Letters

private theorem compare (u : first.D) (v : second.D)
    (h : ∀ x : Deck, first_realizes.hom (u * left x * u⁻¹) =
      σ (v * right x * v⁻¹)) : first_realizes.hom u = σ v := by
  let a : G := ⟨first_realizes.hom u, by rw [← range_first]; exact ⟨_, rfl⟩⟩
  let b : G := ⟨σ v, by rw [← range_label]; exact ⟨_, rfl⟩⟩
  have e : b⁻¹ * a ∈ center G := by
    apply mem_center_iff.mpr
    intro g
    obtain ⟨x, hx⟩ := show g.val ∈ first_realizes.hom.range by rw [range_first]; exact g.property
    obtain ⟨t, rfl⟩ := left_onto x
    have z := h t
    rw [map_mul, map_mul, map_inv, map_mul, map_mul, map_inv, ← agreement, hx] at z
    have hz : a * g * a⁻¹ = b * g * b⁻¹ := Subtype.ext z
    calc
      _ = b⁻¹ * (b * g * b⁻¹) * a := by group
      _ = _ := by rw [← hz]; group
  rw [show center G = ⊥ from alternatingGroup.center_eq_bot (by simp), mem_bot,
    inv_mul_eq_one] at e
  exact congrArg Subtype.val e.symm

private theorem components (f : Deck →* Deck) :
    (∃ p : first.D →* first.D, ∀ x, left (f x) = p (left x)) ∧
    (∃ q : second.D →* second.D, ∀ x, right (f x) = q (right x)) := by
  constructor
  · rcases fibre.factor (left.comp f) first.no_commuting both with h | ⟨q, hq⟩
    · exact h
    rw [first.rigid.trivial (fun i j ↦ (Signature.disjoint j i).symm) q] at hq
    exact ⟨1, hq⟩
  rcases fibre.factor (right.comp f) second.no_commuting both with ⟨p, hp⟩ | h
  · rw [second.rigid.trivial Signature.disjoint p] at hp
    exact ⟨1, hp⟩
  exact h

theorem base_inner (f : Deck →* Deck) (hf : Surjective f) (hr : ∀ g, ρ g = 1 → ρ (f g) = 1) :
    ∃ u, ∀ x, f x = u * x * u⁻¹ := by
  obtain ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ := components f
  have h₁ (x) (hx : first_realizes.hom x = 1) : first_realizes.hom (p x) = 1 := by
    let g : Deck := ⟨(x, 1), hx.trans (map_one σ).symm⟩
    change first_realizes.hom (p (left g)) = _
    rw [← hp, agreement, hq, show right g = 1 from rfl, map_one, map_one]
  have h₂ (x) (hx : second_realizes.hom x = 1) : second_realizes.hom (q x) = 1 := by
    obtain ⟨g, rfl⟩ := right_onto x
    rw [← hq]
    exact hr g hx
  obtain ⟨g, hg⟩ := (left_onto.comp hf) (first.rot 0)
  have ne (i : first.D) (hi : first_realizes.hom i = a) : first_realizes.hom i ≠ 1 := by
    rw [hi]
    exact fun he ↦ (by decide : (1 : ℕ) ≠ 2) (by rw [← order_a, he, orderOf_one])
  have hn := ne (left (f g)) ((congrArg _ hg).trans first_realizes.left)
  rcases first_realizes.inner first.rigid first_aligned h₁ with e | ⟨u, hu⟩
  · exact (hn (by rw [hp, e, MonoidHom.one_apply, map_one])).elim
  rcases second_realizes.inner second.rigid second_aligned h₂ with e | ⟨v, hv⟩
  · exact (hn (by rw [agreement, hq, e, MonoidHom.one_apply, map_one])).elim
  have he := compare u v (fun x ↦ by rw [← hu, ← hv, ← hp, ← hq, agreement])
  refine ⟨⟨(u, v), he⟩, fun x ↦ fibre.ext ?_ ?_⟩
  · exact (hp x).trans (hu _)
  exact (hq x).trans (hv _)

end TopologyByExample.TriangleGroups.Reflected
