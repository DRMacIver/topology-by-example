/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Triple

/-!
# Two lifts with the same cube and distinct phases

The sixth power of a commutator has trivial reflected label.
In the original labelling it takes letter six to letter two.
Conjugation therefore changes the phase at the marked letter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open Signature Letters

/-- The second triangle coordinate of a stabilizer element. -/
@[expose] def secondCoord : Letter →* second.D := right.comp Letter.subtype

theorem over_two (x : Letter) (b : Fin 3) : (liftLabel (secondCoord x) (2, b)).1 = 2 :=
  (forget _ _).trans x.property

/-- The translation of the three points over the marked letter. -/
@[expose] def character : Letter →* Multiplicative (Fin 3) where
  toFun x := Multiplicative.ofAdd (liftLabel (secondCoord x) (2, 0)).2
  map_one' := by rw [map_one, map_one]; rfl
  map_mul' x y := by
    rw [map_mul, map_mul, Perm.mul_apply]
    have h : liftLabel (secondCoord y) (2, 0) =
        (2, (liftLabel (secondCoord y) (2, 0)).2) := Prod.ext (over_two y _) rfl
    conv_lhs => rw [h]
    exact congrArg Multiplicative.ofAdd (phase _ _ _)

private theorem shifted : ∃ z : second.D, σ z = σ (second.rot 0) ∧ z ^ 3 = 1 ∧
    second_realizes.hom z 2 = 2 ∧ liftLabel z (2, 0) = (2, 2) := by
  let x := second.rot 0
  let y := second.rot 1
  let w := (x⁻¹ * y⁻¹ * x * y) ^ 6
  have he : σ w = 1 := by
    simp only [w, x, y, map_mul, map_pow, map_inv, first_label, second_label]
    apply Equiv.ext
    decide +kernel
  refine ⟨w * x * w⁻¹, ?_, ?_, ?_, ?_⟩
  · simp only [map_mul, map_inv, he, inv_one, mul_one, one_mul, x]
  · rw [conj_pow, show x ^ 3 = 1 from second.rot_pow 0, mul_one, mul_inv_cancel]
  · simp only [w, x, y, map_mul, map_pow, map_inv, Realizes.left, Realizes.right]
    decide +kernel
  simp only [w, x, y, map_mul, map_pow, map_inv, lift_left, lift_right]
  decide +kernel

theorem detected : ∃ s t : Letter, character s ≠ character t ∧ s ^ 3 = t ^ 3 := by
  obtain ⟨z, hz, he, hf, hk⟩ := shifted
  obtain ⟨u, hu⟩ := right_onto (second.rot 0)
  have ha : first_realizes.hom (left u) = σ (second.rot 0) := by rw [agreement, hu]
  let s : Letter := ⟨⟨(left u, second.rot 0), ha⟩, by
    change second_realizes.hom (second.rot 0) 2 = 2
    rw [Realizes.left]
    decide +kernel⟩
  let t : Letter := ⟨⟨(left u, z), ha.trans hz.symm⟩, hf⟩
  refine ⟨s, t, ?_, ?_⟩
  · change Multiplicative.ofAdd (liftLabel (second.rot 0) (2, 0)).2 ≠
      Multiplicative.ofAdd (liftLabel z (2, 0)).2
    rw [lift_left, hk]
    exact fun h ↦ (by decide : (1 : Fin 3) ≠ 2) (congrArg Multiplicative.toAdd h)
  apply Subtype.ext
  rw [Subgroup.coe_pow, Subgroup.coe_pow]
  apply fibre.ext
  · rw [map_pow, map_pow]
    rfl
  rw [map_pow, map_pow]
  exact (show second.rot 0 ^ 3 = 1 from second.rot_pow 0).trans he.symm

end TopologyByExample.TriangleGroups.Reflected
