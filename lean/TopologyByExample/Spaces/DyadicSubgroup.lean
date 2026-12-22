/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerInjection
public import TopologyByExample.Spaces.HigmanActing
public import TopologyByExample.Theorems.PromotedGroupTheoryHigman
import Mathlib.Algebra.Group.Torsion
import Mathlib.Tactic.Group

/-!
# A dyadic subgroup of Higman's group

Conjugating the first letter by the inverse of the second takes a square
root. Iterating gives compatible images for the generators of the levels
of the circle tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.DyadicDouble

open GroupTheory HigmanGroup

/-- The fundamental group of the Higman complex in its four-letter presentation. -/
def presentation : FundamentalGroup HigmanActing.X HigmanActing.x ≃* HigmanGroup :=
  (HigmanAsphericalRealization.fundamentalGroup HigmanActing.x).trans GroupCert.higmanPresEquiv

/-- Four letters generate the group. -/
theorem fg : Group.FG HigmanGroup := by
  have := HigmanActing.fg
  exact Group.fg_of_surjective (f := presentation.toMonoidHom) presentation.surjective

private def root (n : ℕ) : HigmanGroup := (x 1 ^ n)⁻¹ * x 0 * x 1 ^ n

private theorem root_sq (n : ℕ) : root (n + 1) ^ 2 = root n := by
  have h : x 1 * x 0 * (x 1)⁻¹ = x 0 ^ 2 := x_succ_mul_x_mul_inv 0
  unfold root
  rw [pow_succ' (x 1) n]
  calc
    _ = (x 1 * x 1 ^ n)⁻¹ * x 0 ^ 2 * (x 1 * x 1 ^ n) := by simp only [sq]; group
    _ = _ := by rw [← h]; group

private theorem root_inf (n : ℕ) (k : ℤ) (h : root n ^ k = 1) : k = 0 := by
  have hn : root n ≠ 1 := by
    intro he
    apply x_ne_one 0
    calc
      x 0 = x 1 ^ n * root n * (x 1 ^ n)⁻¹ := by unfold root; group
      _ = 1 := by rw [he]; group
  exact (IsMulTorsionFree.zpow_eq_one_iff_right hn).mp h

/-- The fundamental group of the two-sided tower. -/
abbrev B := FundamentalGroup CircleTower.Space (CircleTower.level 0 1)

/-- Embed the tower group by sending the level generators to successive roots. -/
def inclusion : B →* HigmanGroup :=
  (CircleTower.exists_injective root root_sq root_inf).choose

theorem injective : Function.Injective inclusion :=
  (CircleTower.exists_injective root root_sq root_inf).choose_spec

end TopologyByExample.DyadicDouble
