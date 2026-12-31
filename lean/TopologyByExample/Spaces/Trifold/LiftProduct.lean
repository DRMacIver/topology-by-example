/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Join
import Mathlib.Tactic.Group

/-!
# The triangle relation forces a split extension

The two changes of letters give conjugate commutators whose
cubes are equal and central. Consequently their product has
order three. Multiplication by the two seven-cycles then gives
the joined pair, detecting the sign of the thirteenth power.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Trifold

open Letters Extension

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)} (h : Binary p)

include h

private theorem lift_product {x y : E} (hx : p x = A) (hy : p y = B)
    (hx' : x ^ 3 = 1) (hy' : y ^ 7 = 1) :
    ∃ v w, p v = t₁ * b₁ * t₁⁻¹ ∧ p w = t₂ * b₂ * t₂⁻¹ ∧
      v ^ 7 = 1 ∧ w ^ 7 = 1 ∧ x * y = v * w := by
  obtain ⟨g, hg⟩ := h.lift exchange_mem
  obtain ⟨v, hv, hv'⟩ := h.odd_lift (by decide) b₁_mem b₁_seven
  obtain ⟨d, hd⟩ := h.lift t₁_mem
  let w := g * v * g⁻¹
  let e := g * d * g⁻¹
  have hw : p w = b₂ := by unfold w; rw [map_mul, map_mul, map_inv, hv, hg, exchange_b]
  have he : p e = t₂ := by unfold e; rw [map_mul, map_mul, map_inv, hd, hg, exchange_t]
  have hw' : w ^ 7 = 1 := by unfold w; rw [conj_pow, hv', mul_one, mul_inv_cancel]
  have ha : p ⁅d, v⁆ = ⁅t₁, b₁⁆ := by rw [map_commutatorElement, hd, hv]
  have hb : p ⁅e, w⁆ = ⁅t₂, b₂⁆ := by rw [map_commutatorElement, he, hw]
  have hc : p ⁅d, v⁆ ^ 3 = 1 := by rw [ha, change_cube]
  have hk : p (⁅d, v⁆ ^ 3) = 1 := by rw [map_pow, hc]
  have hm : ⁅e, w⁆ ^ 3 = ⁅d, v⁆ ^ 3 := by
    have hi : ⁅e, w⁆ = g * ⁅d, v⁆ * g⁻¹ := (map_commutatorElement (MulAut.conj g) d v).symm
    rw [hi, conj_pow, (h.shift hk _).eq, mul_inv_cancel_right]
  have h₁ : Commute ⁅d, v⁆ ⁅e, w⁆ :=
    h.commute (by decide) hc (by rw [ha, hb]; exact changes_comm)
  have hx₀ : x = ⁅d, v⁆ * ⁅e, w⁆ := by
    apply h.odd_unique (show Odd 3 by decide)
    · rw [map_mul, ha, hb, changes, hx]
    rw [h₁.mul_pow, hx', hm, ← sq, h.square hk]
  have h₂ : p v ^ 7 = 1 := by rw [hv, b₁_seven]
  have h₃ : Commute v w := h.commute (by decide) h₂ (by rw [hv, hw]; exact cycle_comm)
  have hy₀ : y = v * w := by
    apply h.odd_unique (show Odd 7 by decide)
    · rw [map_mul, hv, hw, cycle_product, hy]
    rw [h₃.mul_pow, hy', hv', hw', one_mul]
  have h₄ : Commute v ⁅e, w⁆ :=
    h.commute (by decide) h₂ (by rw [hv, hb]; exact cycle_change_comm)
  refine ⟨d * v * d⁻¹, e * w * e⁻¹, ?_, ?_, ?_, ?_, ?_⟩
  · rw [map_mul, map_mul, map_inv, hd, hv]
  · rw [map_mul, map_mul, map_inv, he, hw]
  · rw [conj_pow, hv', mul_one, mul_inv_cancel]
  · rw [conj_pow, hw', mul_one, mul_inv_cancel]
  rw [hx₀, hy₀, mul_assoc, ← mul_assoc ⁅e, w⁆, ← h₄.eq, commutatorElement_def,
    commutatorElement_def]
  group

theorem killed_square {u x y : E} (hu : p u = a) (hx : p x = A) (hy : p y = B)
    (hx' : x ^ 3 = 1) (hy' : y ^ 7 = 1) (hxy : (x * y) ^ 13 = 1) : u ^ 2 = 1 := by
  obtain ⟨v, w, hv, hw, hv', hw', he⟩ := lift_product h hx hy hx' hy'
  rw [he, joined h hu hv hw hv' hw'] at hxy
  exact hxy

end TopologyByExample.TriangleGroups.Trifold
