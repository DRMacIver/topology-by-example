/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Angle
public import TopologyByExample.Spaces.MarkedTriangle.VertexMap

/-!
# Fixing the last rotation subgroup

Postcompose an automorphism with a conjugation so that it takes the
last turn to a power of itself. This twist preserves the intermediate
subgroup and acts on its rotation character by the same power.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup Equiv

namespace TopologyByExample.TriangleGroups.Marked

open Signature

private theorem restrict_angle (a : H ≃* H) (C : Perm (Fin 17) ≃* Perm (Fin 17)) (j : ℕ)
    (ha : ∀ x, markedLabels (a x) = C (markedLabels x)) (hc : C turn = turn ^ j) :
    ∃ b : P ≃* P, (∀ x, a (intoH x) = intoH (b x)) ∧
      ∀ x, angle (b x) = (j : ZMod 55) * angle x := by
  have m (x : H) : markedLabels x ∈ zpowers turn ↔ markedLabels (a x) ∈ zpowers turn := by
    rw [ha]
    exact cyclic_preserved C (by rw [turn_order]; decide)
      (hc.symm ▸ pow_mem (mem_zpowers turn) j) _
  let b : P ≃* P := {
    toFun x := ⟨(a (intoH x)).val, (a (intoH x)).property, (m _).mp x.property.2⟩
    invFun x := ⟨(a.symm (intoH x)).val, (a.symm (intoH x)).property,
      (m _).mpr (by rw [a.apply_symm_apply]; exact x.property.2)⟩
    left_inv x := intoH_injective (a.symm_apply_apply (intoH x))
    right_inv x := intoH_injective (a.apply_symm_apply (intoH x))
    map_mul' x y := intoH_injective ((a.toMonoidHom.comp intoH).map_mul x y) }
  refine ⟨b, fun _ ↦ rfl, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := power x
  rw [(angle_eq x n).mpr hn, ← Int.cast_natCast, ← Int.cast_mul, angle_eq]
  change _ = markedLabels (a (intoH x))
  rw [ha, show markedLabels (intoH x) = turn ^ n from hn.symm, map_zpow, hc, zpow_mul,
    zpow_natCast]

theorem normalized_turn (A : Symmetry) :
    ∃ (d : H) (j : ℕ) (a : H ≃* H) (b : P ≃* P),
      (∀ x, d * a x = A.aut x * d) ∧ a lastTurn = lastTurn ^ j ∧
      (∀ x, a (intoH x) = intoH (b x)) ∧
      (∀ x, angle (b x) = (j : ZMod 55) * angle x) ∧
      (markedLabels d)⁻¹ * turn * markedLabels d = turn ^ j := by
  obtain ⟨d, j, hd⟩ := on_last A.aut
  let a := A.aut.trans (MulAut.conj d⁻¹)
  let C := MulAut.conj (markedLabels d)⁻¹
  have he (x) : a x = d⁻¹ * A.aut x * d := by
    change d⁻¹ * A.aut x * (d⁻¹)⁻¹ = _
    rw [inv_inv]
  have ha (x) : markedLabels (a x) = C (markedLabels x) := by
    rw [he, map_mul, map_mul, map_inv, A.preserves]
    change _ = (markedLabels d)⁻¹ * markedLabels x * ((markedLabels d)⁻¹)⁻¹
    rw [inv_inv]
  have hc : a lastTurn = lastTurn ^ j := by
    rw [he, hd, mul_assoc, inv_mul_cancel_right, inv_mul_cancel_left]
  have hturn : C turn = turn ^ j := by
    change C (markedLabels lastTurn) = markedLabels lastTurn ^ j
    rw [← ha, hc, map_pow]
  obtain ⟨b, hb, hm⟩ := restrict_angle a C j ha hturn
  refine ⟨d, j, a, b, fun x ↦ ?_, hc, hb, hm, ?_⟩
  · rw [he, ← mul_assoc d, mul_inv_cancel_left]
  · rw [← hturn]
    change _ = (markedLabels d)⁻¹ * turn * ((markedLabels d)⁻¹)⁻¹
    rw [inv_inv]

end TopologyByExample.TriangleGroups.Marked
