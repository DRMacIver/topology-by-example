/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.GenLoop
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Retraction

/-!
# Extending a contraction over one more cell

First extend the boundary homotopy, then contract the resulting disk
relative to its boundary. On the old skeleton this just adds a pause
after the original contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open Metric

/-- Parameter disk of a classical CW cell. -/
abbrev Disk (n : ℕ) := ↥(closedBall (0 : Fin n → ℝ) 1)

/-- Boundary of the parameter disk. -/
abbrev Rim (n : ℕ) := ↥(sphere (0 : Fin n → ℝ) 1)

/-- The inclusion of the rim into the disk. -/
def rim {n : ℕ} : C(Rim n, Disk n) :=
  ⟨fun x ↦ ⟨x.val, sphere_subset_closedBall x.property⟩, continuous_subtypeVal.subtype_mk _⟩

variable {Y : Type*} [TopologicalSpace Y]

/-- Run at double speed, then wait at the endpoint. -/
def pause : C(C(I, Y), C(I, Y)) where
  toFun g := g.comp ⟨fun t ↦ ⟨min (2 * t.val) 1, by
    exact ⟨le_min (mul_nonneg (by norm_num) t.property.1) zero_le_one, min_le_right _ _⟩⟩,
    by fun_prop⟩
  continuous_toFun := by fun_prop

@[simp] theorem pause_zero (g : C(I, Y)) : pause g 0 = g 0 := by
  change g _ = g 0
  congr 1
  exact Subtype.ext (by simp)

@[simp] theorem pause_one (g : C(I, Y)) : pause g 1 = g 1 := by
  change g _ = g 1
  congr 1
  exact Subtype.ext (by norm_num)

/-- Extend a contraction on the rim, allowing the boundary homotopy to pause. -/
theorem step_cell [SimplyConnectedSpace Y] [AsphericalSpace Y] {n : ℕ}
    (f : C(Disk n, Y)) (y : Y) (H : C(Rim n, C(I, Y)))
    (h₀ : ∀ x, H x 0 = f (rim x)) (h₁ : ∀ x, H x 1 = y) :
    ∃ G : C(Disk n, C(I, Y)), (∀ x, G x 0 = f x) ∧ (∀ x, G x 1 = y) ∧
      ∀ x : Rim n, G (rim x) = pause (H x) := by
  obtain ⟨L, hl, he⟩ := extend_cell f H h₀
  change ∀ x : Rim n, L (rim x) = H x at he
  let g : C(Disk n, Y) := ⟨fun x ↦ L x 1, by fun_prop⟩
  have hg (x : Rim n) : g (rim x) = y := by
    change L (rim x) 1 = y
    rw [he, h₁]
  obtain ⟨R, hr, hr', he'⟩ := contract_cell g y hg
  change ∀ x : Rim n, R (rim x) = ContinuousMap.const I y at he'
  let A : f.Homotopy g := ⟨L.uncurry.comp (.prodSwap), hl, fun _ ↦ rfl⟩
  let B : g.Homotopy (.const _ y) := ⟨R.uncurry.comp (.prodSwap), hr, hr'⟩
  let T := A.trans B
  refine ⟨(T.toContinuousMap.comp (.prodSwap)).curry, T.map_zero_left,
    T.map_one_left, ?_⟩
  intro x
  ext t
  change A.trans B (t, rim x) = H x ⟨min (2 * t.val) 1,
    le_min (mul_nonneg (by norm_num) t.property.1) zero_le_one, min_le_right _ _⟩
  rw [ContinuousMap.Homotopy.trans_apply]
  split
  · rename_i ht
    change L (rim x) _ = _
    rw [he]
    congr 1
    exact Subtype.ext (min_eq_left (by linarith : 2 * t.val ≤ 1)).symm
  · rename_i ht
    change R (rim x) _ = _
    rw [he', ← h₁ x]
    change H x 1 = _
    congr 1
    exact Subtype.ext (min_eq_right (by linarith : 1 ≤ 2 * t.val)).symm

end TopologyByExample.AsphericalCW
