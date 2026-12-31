/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Short
public import TopologyByExample.Theorems.TriangleGroups.Torsion
import Mathlib.Tactic.Group

/-!
# The two distinguished torsion classes

A torsion element in the marked subgroup is conjugate within the
subgroup to the first turn or to a power of the last one. Their
coprime orders distinguish the two cases under any automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature

theorem firstTurn_order : orderOf firstTurn = 2 := by
  rw [← orderOf_injective H.subtype Subtype.val_injective]
  exact ((MulAut.conj path).orderOf_eq (first.rot 0)).trans
    (Letters.first_realizes.exact_order 0)

theorem lastTurn_order : orderOf lastTurn = 55 := by
  rw [← orderOf_injective H.subtype Subtype.val_injective]
  exact Letters.first_realizes.exact_order 2

theorem turns {x : H} (h : 0 < orderOf x) (hx : orderOf x ≠ 1) :
    (∃ d : H, x = d * firstTurn * d⁻¹) ∨
      ∃ (d : H) (k : ℕ), x = d * lastTurn ^ k * d⁻¹ := by
  have hn : x.val ≠ 1 := fun he ↦ hx (by rw [show x = 1 from Subtype.ext he, orderOf_one])
  obtain ⟨i, hi⟩ := atVertex_of_pow x.val h (by
    rw [← Subgroup.coe_pow, pow_orderOf_eq_one, Subgroup.coe_one])
  obtain ⟨d, k, hp, hk, he⟩ := hi.rotation hn
  have hd : d * first.rot i ^ k * d⁻¹ ∈ H := he.symm ▸ x.property
  rcases short hk hp.ne' hd with ⟨rfl, rfl, hu⟩ | ⟨rfl, hu⟩
  · refine .inl ⟨⟨_, hu⟩, Subtype.ext ?_⟩
    change x.val = d * path⁻¹ * (path * first.rot 0 * path⁻¹) * (d * path⁻¹)⁻¹
    rw [← he, pow_one]
    group
  · exact .inr ⟨⟨d, hu⟩, k, Subtype.ext he.symm⟩

theorem on_first (B : H ≃* H) : ∃ d : H, B firstTurn = d * firstTurn * d⁻¹ := by
  have h := (B.orderOf_eq firstTurn).trans firstTurn_order
  rcases turns (x := B firstTurn) (by omega) (by omega) with he | ⟨d, k, he⟩
  · exact he
  have hd : orderOf (B firstTurn) ∣ 55 := by
    apply orderOf_dvd_of_pow_eq_one
    rw [he, conj_pow, ← pow_mul, mul_comm k, pow_mul, ← lastTurn_order,
      pow_orderOf_eq_one, one_pow, mul_one, mul_inv_cancel]
  rw [h] at hd
  exact (by decide : ¬2 ∣ 55) hd |>.elim

theorem on_last (B : H ≃* H) : ∃ (d : H) (k : ℕ), B lastTurn = d * lastTurn ^ k * d⁻¹ := by
  have h := (B.orderOf_eq lastTurn).trans lastTurn_order
  rcases turns (x := B lastTurn) (by omega) (by omega) with ⟨d, he⟩ | he
  · rw [he] at h
    have h := firstTurn_order.symm.trans (((MulAut.conj d).orderOf_eq firstTurn).symm.trans h)
    exact (by decide : 2 ≠ (55 : ℕ)) h |>.elim
  exact he

end TopologyByExample.TriangleGroups.Marked
