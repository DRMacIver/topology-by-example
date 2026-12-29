/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Mirror
public import TopologyByExample.Theorems.TriangleGroups.Torsion
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-!
# Odd words fixing points in the second plane

The three vertex orders are odd. Thus every odd element fixing
a point is conjugate to one of the three wall reflections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Subgroup

namespace TopologyByExample.TriangleGroups.Reflected

open Signature

private theorem half (i : Fin 3) (k : ℤ) :
    ∃ u : ℤ, ((second.rot i).val ^ u) ^ 2 = (second.rot i).val ^ k := by
  have odd : ∀ a : Fin 3, ((second.n a : ℤ) + 1) % 2 = 0 := by decide
  let m := ((second.n i : ℤ) + 1) / 2
  have h : 2 * m = (second.n i : ℤ) + 1 := by
    dsimp [m]
    have := odd i
    omega
  refine ⟨m * k, ?_⟩
  rw [← zpow_natCast, ← zpow_mul, show m * k * ((2 : ℕ) : ℤ) =
      ((second.n i : ℤ) + 1) * k by rw [← h]; ring,
    zpow_mul, zpow_add, zpow_natCast, ← Subgroup.coe_pow, rot_pow, Subgroup.coe_one,
    one_mul, zpow_one]

private theorem odd_corner {w : second.W} {i} (h : w ∈ second.corner i)
    (hw : second.parity w = -1) : IsConj (second.s (i + 1)) w := by
  let v := second.s (i + 1)
  have hv : v ∈ second.corner i := second.corner_mem (by simp)
  obtain ⟨k, hk⟩ := second.corner_even ((second.corner i).mul_mem h hv)
    (by rw [map_mul, hw, parity_s]; decide)
  obtain ⟨u, hu⟩ := half i k
  let z := (second.rot i).val ^ u
  have ht : v * z⁻¹ * v⁻¹ = z := by
    unfold z v
    rw [← inv_zpow, ← conj_zpow, ← conj_inv, reflect_rot, inv_inv]
  have hq : z ^ 2 = w * v := hu.trans hk
  refine isConj_iff.mpr ⟨z, ?_⟩
  calc
    z * v * z⁻¹ = z * (v * z⁻¹ * v⁻¹) * v := by group
    _ = w := by rw [ht, ← sq, hq, show v = second.s (i + 1) from rfl, cancel']

theorem odd_fixed {x : Coord} {w : second.W} (hx : x ∈ second.sheet)
    (hf : second.act w x = x) (hw : second.parity w = -1) :
    ∃ i, IsConj (second.s i) w := by
  obtain ⟨u, hu⟩ := covers hx
  obtain ⟨i, hi⟩ := second.has_positive hu.1
  have hm : u * w * u⁻¹ ∈ second.corner i := by
    apply second.walls_le hi.ne'
    rw [← second.stabilizer hu, act_mul, act_cancel', act_mul, hf]
  have e := odd_corner hm (by simp [hw])
  exact ⟨i + 1, e.trans (isConj_iff.mpr ⟨u⁻¹, by group⟩)⟩

end TopologyByExample.TriangleGroups.Reflected
