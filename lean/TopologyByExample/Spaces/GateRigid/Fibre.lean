/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Space
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Lines in the fibres of the rigid parameter projection

At any point some cell is unrestricted. Its complex entry can be
translated along the real axis, independently of all other entries
and without changing the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Function

open Gate
open scoped NNReal


private def move (b : B) (j : Index) (h : Inside j (projection b)) (t : ℝ) : B :=
  ⟨(projection b, update b.val.2 j ((coordinate j b).1, (coordinate j b).2 + t)), by
    intro i
    by_cases hi : i = j
    · subst i
      exact .inl h
    · simp only [update_of_ne hi]
      exact b.property i⟩

private theorem continuous_move (b : B) (j : Index) (h : Inside j (projection b)) :
    Continuous (move b j h) :=
  (continuous_const.prodMk (continuous_const.update j
    (continuous_const.prodMk (continuous_const.add Complex.continuous_ofReal)))).subtype_mk _

private theorem zero_move (b : B) (j : Index) (h : Inside j (projection b)) :
    move b j h 0 = b := by
  apply Subtype.ext
  refine Prod.ext rfl ?_
  change update b.val.2 j ((b.val.2 j).1, (b.val.2 j).2 + (0 : ℝ)) = _
  simp

private theorem inj_move (b : B) (j : Index) (h : Inside j (projection b)) :
    Injective (move b j h) := by
  intro s t he
  have hu := congrArg (fun c : B ↦ c.val.2 j) he
  simpa [move] using hu

/-- Every point lies on an injective line in its fibre. -/
theorem exists_line (b : B) :
    ∃ f : C(ℝ, B), f 0 = b ∧ Injective f ∧ ∀ t, projection (f t) = projection b := by
  obtain ⟨q, hq⟩ := exists_rat_gt (projection b 0 : ℝ)
  let j : Index := (0, 0, q, 0)
  have hj : Inside j (projection b) := ⟨by simp [j], hq.le⟩
  exact ⟨⟨_, continuous_move b j hj⟩, zero_move b j hj, inj_move b j hj, fun _ ↦ rfl⟩

end TopologyByExample.GateRigid
