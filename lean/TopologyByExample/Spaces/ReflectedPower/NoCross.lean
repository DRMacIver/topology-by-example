/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Odd
import Mathlib.Tactic.FinCases

/-!
# Incompatible labels at a pair of fixed points

An odd word in the second plane fixing a point has involutory
label with at most one fixed letter. On the first plane every
point stabilizer has odd order or fixes several letters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Reflected

open Signature Letters

private theorem wall_fixed {w : second.W} {i} (h : IsConj (second.s i) w) :
    full w ^ 2 = 1 ∧ ∀ j k, full w j = j → full w k = k → j = k := by
  obtain ⟨u, rfl⟩ := isConj_iff.mp h
  rw [map_mul, map_mul, map_inv, full_wall]
  constructor
  · rw [conj_pow, sq, wall_involutive, mul_one, mul_inv_cancel]
  intro j k hj hk
  apply (full u)⁻¹.injective
  rw [Perm.mul_apply, Perm.mul_apply, ← Perm.eq_inv_iff_eq] at hj hk
  exact wall_unique _ _ _ hj hk

theorem no_cross {x y : Coord} (hx : x ∈ first.sheet) (hy : y ∈ second.sheet)
    {u : first.D} {v : second.W} (hu : first.act u.val x = x)
    (hv : second.act v y = y) (ho : second.parity v = -1)
    (he : first_realizes.hom u = full v) : False := by
  obtain ⟨i, hi⟩ := atVertex_of_fixed hx hu u.property
  obtain ⟨j, hj⟩ := odd_fixed hy hv ho
  obtain ⟨hs, hf⟩ := wall_fixed hj
  by_cases hi' : i = 0
  · subst i
    obtain ⟨n, hn⟩ := hi.even
    obtain ⟨g, rfl⟩ := isConj_iff.mp hn
    rw [← he, map_mul, map_mul, map_zpow, map_inv, first_realizes.left] at hf
    let p := first_realizes.hom g
    have fix (k : Fin 17) (hk : a k = k) : (p * a ^ n * p⁻¹) (p k) = p k := by
      rw [Perm.mul_apply, Perm.mul_apply, show p⁻¹ (p k) = k from p.symm_apply_apply k]
      exact congrArg p (Perm.zpow_apply_eq_self_of_apply_eq_self hk n)
    have h := hf _ _ (fix 1 (by decide)) (fix 2 (by decide))
    exact (by decide : (1 : Fin 17) ≠ 2) (p.injective h)
  have hp : Nat.Coprime (first.n i) 2 := by
    exact (by decide : ∀ j : Fin 3, j ≠ 0 → (first.n j).Coprime 2) i hi'
  have hz := eq_one_of_orders (x := full v) (n := first.n i) (by
    rw [← he, ← map_pow, hi.pow, map_one]) hs hp
  rw [hz] at hf
  exact (by decide : (1 : Fin 17) ≠ 2) (hf 1 2 rfl rfl)

end TopologyByExample.TriangleGroups.Reflected
