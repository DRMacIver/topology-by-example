/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Signs

/-!
# Odd powers in the central extension

Two lifts of the same element have equal squares. Equality of any
odd powers then forces equality of the lifts. In particular a lift
of an element of odd order commutes with lifts of its centralizer.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Extension

open Letters

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)}

/-- A central extension together with the exponent bound on its kernel. -/
structure Binary (p : E →* Perm (Fin 17)) : Prop where
  /-- The image consists of all even permutations. -/
  onto : p.range = G
  /-- The kernel is central. -/
  central : p.ker ≤ center E
  /-- The kernel has exponent dividing two. -/
  square : ∀ {g}, p g = 1 → g ^ 2 = 1

theorem binary [Group.IsPerfect E] (hp : p.range = G) (hc : p.ker ≤ center E) :
    Binary p := ⟨hp, hc, fun hg ↦ kernel_square hp hc hg⟩

namespace Binary

variable (h : Binary p)

include h

theorem shift {z : E} (hz : p z = 1) (x : E) : Commute x z :=
  mem_center_iff.mp (h.central (MonoidHom.mem_ker.mpr hz)) _

theorem lift {x} (hx : x ∈ G) : ∃ u, p u = x :=
  show x ∈ p.range by rw [h.onto]; exact hx

theorem same_square {x y} (he : p x = p y) : x ^ 2 = y ^ 2 := by
  have hg : p (y⁻¹ * x) = 1 := by rw [map_mul, map_inv, he, inv_mul_cancel]
  have hm := (h.shift hg y).mul_pow 2
  rwa [mul_inv_cancel_left, h.square hg, mul_one] at hm

theorem odd_unique {x y} {n : ℕ} (hn : Odd n) (he : p x = p y) (hh : x ^ n = y ^ n) :
    x = y := by
  obtain ⟨k, rfl⟩ := hn
  rw [pow_succ, pow_succ, pow_mul, pow_mul, h.same_square he] at hh
  exact mul_left_cancel hh

theorem commute {x y} {n : ℕ} (hn : Odd n) (hx : p x ^ n = 1) (hc : Commute (p x) (p y)) :
    Commute x y := by
  have hp : p (x ^ n) = 1 := by rw [map_pow, hx]
  suffices he : y * x * y⁻¹ = x from (mul_inv_eq_iff_eq_mul.mp he).symm
  refine h.odd_unique hn ?_ ?_
  · rw [map_mul, map_mul, map_inv, ← hc.eq, mul_inv_cancel_right]
  rw [conj_pow, (h.shift hp y).eq, mul_inv_cancel_right]

theorem odd_lift {x : Perm (Fin 17)} {n : ℕ} (hn : Odd n) (hx : x ∈ G) (he : x ^ n = 1) :
    ∃ u, p u = x ∧ u ^ n = 1 := by
  obtain ⟨u, hu⟩ := h.lift hx
  have hp : p (u ^ n) = 1 := by rw [map_pow, hu, he]
  refine ⟨u * u ^ n, by rw [map_mul, hu, hp, mul_one], ?_⟩
  rw [(h.shift hp u).mul_pow, ← pow_succ']
  obtain ⟨k, rfl⟩ := hn
  rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega, pow_mul, h.square hp, one_pow]

end Binary

end TopologyByExample.TriangleGroups.Extension
