/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Letters
import Mathlib.Tactic.NormNum.Prime

/-!
# Orders of the two permutation triples

Coprimality of the six orders will separate the two factors. The order
fifty-five comes from a five-cycle and an eleven-cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Equiv.Perm

namespace TopologyByExample.TriangleGroups

namespace Letters

private theorem moved {σ : Perm (Fin 17)} (i : Fin 17) (hi : σ i ≠ i) : σ ≠ 1 :=
  fun he ↦ hi (by rw [he]; rfl)

private theorem prime_order {σ : Perm (Fin 17)} {p : ℕ} (hp : p.Prime)
    (h : σ ^ p = 1) (h₀ : σ 0 ≠ 0) : orderOf σ = p := by
  have : Fact p.Prime := ⟨hp⟩
  exact orderOf_eq_prime h (moved 0 h₀)

theorem order_a : orderOf a = 2 :=
  prime_order (by decide) (by ext i; revert i; decide +kernel) (by decide +kernel)

theorem order_b : orderOf b = 17 :=
  prime_order (by decide) (by ext i; revert i; decide +kernel) (by decide +kernel)

theorem order_c : orderOf c = 3 :=
  prime_order (by decide) (by ext i; revert i; decide +kernel) (by decide +kernel)

theorem order_d : orderOf d = 7 :=
  prime_order (by decide) (by ext i; revert i; decide +kernel) (by decide +kernel)

theorem order_cd : orderOf (c * d) = 13 :=
  prime_order (by decide) (by apply Equiv.ext; decide +kernel) (by decide +kernel)

theorem order_ab : orderOf (a * b) = 55 := by
  apply orderOf_eq_of_pow_and_pow_div_prime
  · apply Equiv.ext
    decide +kernel
  intro p hp hd
  have ha := (hp.dvd_mul.mp (show p ∣ 5 * 11 from hd))
  rcases ha with h | h
  · rw [(Nat.prime_dvd_prime_iff_eq hp (by decide : Nat.Prime 5)).mp h]
    exact moved 3 (by decide +kernel)
  · rw [(Nat.prime_dvd_prime_iff_eq hp (by decide : Nat.Prime 11)).mp h]
    exact moved 0 (by decide +kernel)

private theorem even {σ : Perm (Fin 17)} {n : ℕ} (h : orderOf σ = 2 * n + 1) :
    σ ∈ G := by
  rw [mem_alternatingGroup]
  have hp := congrArg sign (pow_orderOf_eq_one σ)
  rwa [map_pow, h, pow_succ, pow_mul, sq, Int.units_mul_self, one_pow, one_mul, map_one] at hp

theorem a_mem : a ∈ G := by
  rw [mem_alternatingGroup, a, map_mul, sign_swap (by decide), sign_swap (by decide)]
  decide

theorem b_mem : b ∈ G := even (n := 8) order_b

theorem c_mem : c ∈ G := even (n := 1) order_c

theorem d_mem : d ∈ G := even (n := 3) order_d

end Letters

end TopologyByExample.TriangleGroups
