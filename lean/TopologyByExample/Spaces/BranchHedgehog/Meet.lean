/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Dilation

/-!
# Moving towards the common part of two arms

Cut the first point's height down to a common threshold,
without going below the height shared with the second point.
At the last time both starting points give the same result.
This motion fixes every coincident pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- Lower the first point along its arm, but not below the height shared with the second. -/
def towards (s : I) (x y : Space) :=
  arm (label x) (min (height (label x) x)
    (max (unitInterval.symm s) (height (label x) y)))

theorem towards_arm (s : I) (w : Word) (t : I) (y : Space) :
    towards s (arm w t) y = arm w (min t (max (unitInterval.symm s) (height w y))) := by
  by_cases ht : t = 0
  · subst t
    have h : height (label root) root = 0 := Subtype.ext (coord_root _)
    simp only [arm_zero, towards, h, min_eq_left unitInterval.nonneg']
  have hw : label (arm w t) = w := by
    have h := congrArg (coord w) (representation (arm w t))
    by_contra hh
    simp [Ne.symm hh, unitInterval.coe_ne_zero.mpr ht |>.symm] at h
  simp [towards, hw]

theorem towards_first (x y : Space) : towards 0 x y = x := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  rw [towards_arm, unitInterval.symm_zero, max_eq_left unitInterval.le_one',
    min_eq_left unitInterval.le_one']

theorem towards_same (s : I) (x : Space) : towards s x x = x := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  rw [towards_arm, height_arm, min_eq_left (le_max_right _ _)]

theorem towards_last (x y : Space) : towards 1 x y = towards 1 y x := by
  obtain ⟨v, t, rfl⟩ := exists_arm x
  obtain ⟨w, u, rfl⟩ := exists_arm y
  rw [towards_arm, towards_arm, unitInterval.symm_one,
    max_eq_right unitInterval.nonneg', max_eq_right unitInterval.nonneg']
  by_cases he : v = w
  · subst v
    rw [height_arm, height_arm, min_comm]
  have h₁ : height v (arm w u) = 0 := Subtype.ext (by simp [height, he])
  have h₂ : height w (arm v t) = 0 := Subtype.ext (by simp [height, Ne.symm he])
  rw [h₁, h₂, min_eq_right unitInterval.nonneg', min_eq_right unitInterval.nonneg',
    arm_zero, arm_zero]

theorem towards_bounds (s : I) (x y : Space) (i : Index) :
    0 ≤ (towards s x y).val i ∧ (towards s x y).val i ≤ x.val i := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  rw [towards_arm]
  let k := min t (max (unitInterval.symm s) (height w y))
  have hk : k ≤ t := min_le_left _ _
  rcases i with v | h
  · change 0 ≤ coord v (arm w k) ∧ coord v (arm w k) ≤ coord v _
    rw [coord_arm, coord_arm]
    split
    · exact ⟨k.property.1, hk⟩
    exact ⟨le_rfl, le_rfl⟩
  exact ⟨(along_zero h w).symm.le.trans (along_mono _ _ (bot_le : (0 : I) ≤ k)),
    along_mono _ _ hk⟩

end TopologyByExample.BranchHedgehog
