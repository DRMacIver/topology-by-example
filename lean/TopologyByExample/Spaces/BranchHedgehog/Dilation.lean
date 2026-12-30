/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Space
public import TopologyByExample.Theorems.BranchHedgehog.Actions
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Contracting every arm towards the root

Multiply each arm height by a common scalar. None of the
nonnegative coordinates can increase. This proves joint
continuity at the root without any uniform estimate on the
slopes of the branch functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- An arm containing the point. -/
def label (x : Space) : Word := Classical.choose (exists_arm x)

theorem representation (x : Space) : arm (label x) (height (label x) x) = x := by
  obtain ⟨t, ht⟩ := Classical.choose_spec (exists_arm x)
  have h : arm (label x) t = x := ht
  have hh : height (label x) x = t := by
    exact (congrArg (height (label x)) h.symm).trans (height_arm _ _)
  rw [hh, h]

/-- Multiply the height of a point by a scalar. -/
def shrink (s : I) (x : Space) := arm (label x) (s * height (label x) x)

@[simp] theorem shrink_root (s : I) : shrink s root = root := by
  have h : height (label root) root = 0 := Subtype.ext (coord_root _)
  simp [shrink, h]

@[simp] theorem shrink_arm (s : I) (w : Word) (t : I) :
    shrink s (arm w t) = arm w (s * t) := by
  by_cases ht : t = 0
  · simp [ht]
  have hw : label (arm w t) = w := by
    have h := congrArg (coord w) (representation (arm w t))
    by_contra hh
    simp [Ne.symm hh, unitInterval.coe_ne_zero.mpr ht |>.symm] at h
  simp [shrink, hw]

theorem shrink_zero (x : Space) : shrink 0 x = root := by simp [shrink]

theorem shrink_one (x : Space) : shrink 1 x = x := by simp [shrink, representation]

theorem shrink_mul (s t : I) (x : Space) : shrink s (shrink t x) = shrink (s * t) x := by
  obtain ⟨w, r, rfl⟩ := exists_arm x
  simp [mul_assoc]

theorem coordinate_bounds (s : I) (x : Space) (i : Index) :
    0 ≤ (shrink s x).val i ∧ (shrink s x).val i ≤ x.val i := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  rw [shrink_arm]
  rcases i with v | h
  · change 0 ≤ coord v _ ∧ coord v _ ≤ coord v _
    rw [coord_arm, coord_arm]
    split
    · exact ⟨(s * t).property.1, unitInterval.mul_le_right⟩
    exact ⟨le_rfl, le_rfl⟩
  change 0 ≤ along h w (s * t) ∧ along h w (s * t) ≤ along h w t
  exact ⟨(along_zero _ _).symm.le.trans (along_mono _ _ (bot_le : (0 : I) ≤ s * t)),
    along_mono _ _ unitInterval.mul_le_right⟩

theorem continuous_shrink : Continuous (uncurry shrink) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨s, x⟩
  by_cases hx : x = root
  · subst x
    change Tendsto (uncurry shrink) (𝓝 (s, root)) (𝓝 (shrink s root))
    rw [shrink_root, IsInducing.subtypeVal.tendsto_nhds_iff, root_value]
    apply tendsto_pi_nhds.mpr
    intro i
    have h : Tendsto (fun z : I × Space ↦ z.2.val i) (𝓝 (s, root)) (𝓝 0) := by
      have ht := ((continuous_apply i).comp
        (continuous_subtypeVal.comp continuous_snd)).tendsto (s, root)
      simpa [Function.comp_def] using ht
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
      (fun z ↦ (coordinate_bounds z.1 z.2 i).1)
      (fun z ↦ (coordinate_bounds z.1 z.2 i).2)
  obtain ⟨w, hw⟩ := away hx
  have h : Continuous (fun z : I × Space ↦ arm w (z.1 * height w z.2)) :=
    (continuous_arm _).comp (continuous_fst.mul ((continuous_height w).comp continuous_snd))
  refine h.continuousAt.congr ?_
  filter_upwards [((continuous_coord w).comp continuous_snd).continuousAt.eventually_ne hw]
    with z hz
  exact (shrink_arm z.1 w (height w z.2)).symm.trans (congrArg _ (on_arm hz))

theorem contractible : ContractibleSpace Space :=
  contraction continuous_shrink shrink_zero shrink_one

end TopologyByExample.BranchHedgehog
