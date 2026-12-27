/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Transition
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# A continuous crossing forced by pushing the apex aside

The parametrisation starts far enough into the sequence of lower tips
to force a crossing and leaves room for an extra label at the beginning.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid UnstablePoint

/-- The data forced at the middle level. -/
structure ForcedCrossing where
  /-- A height function separating the ends of the cylinder. -/
  z : Parameters × I → ℝ
  /-- The weight of a given label. -/
  p : ℕ → Parameters × I → ℝ
  /-- The height is continuous. -/
  cont : Continuous z
  /-- Initial height. -/
  start : ∀ x, z (x, 0) = 0
  /-- Final height. -/
  finish : ∀ x, z (x, 1) = 1
  /-- Each weight is continuous at every crossing. -/
  localCont : ∀ w, z w = 1 / 2 → ∀ i, ContinuousAt (p i) w
  /-- Some label has full weight at each crossing. -/
  cover : ∀ w, z w = 1 / 2 → ∃ i, p i w = 1
  /-- The supports are locally finite there. -/
  finite : ∀ w, z w = 1 / 2 → ∃ N : ℕ, ∀ᶠ v in 𝓝 w, ∀ i ≥ N, p i v = 0
  /-- Positive labels clear the first two parameters. -/
  initial : ∀ w, z w = 1 / 2 → ∀ i, 0 < p i w → 1 < i ∧ w.1 0 < i ∧ w.1 1 < i
  /-- Each later positive label also clears the earlier label's parameter. -/
  pair : ∀ w, z w = 1 / 2 → ∀ i j, i < j → 0 < p i w → 0 < p j w → w.1 i < j

private def offset (R : ℝ≥0) (x : Parameters) : Parameters :=
  fun i ↦ if i = 0 then R + x 0 + x 1 else x i

private theorem continuous_offset (R : ℝ≥0) : Continuous (offset R) := by
  apply continuous_pi
  intro i
  by_cases hi : i = 0
  · simp only [offset, hi, ite_true]
    exact (continuous_const.add (continuous_apply 0)).add (continuous_apply 1)
  simpa [offset, hi] using (continuous_apply i (A := fun _ ↦ ℝ≥0))

/-- Every instantaneous push would give a crossing with compatible weights. -/
theorem forcedCrossing (h : InstantPush (apex projection)) : Nonempty ForcedCrossing := by
  obtain ⟨R, hr, P, z, hp, h₀, h₁, hmid⟩ := transition h
  let T (w : Parameters × I) := (offset R w.1, w.2)
  have ht : Continuous T := ((continuous_offset R).comp continuous_fst).prodMk continuous_snd
  let Y := P ∘ T
  have hy : Continuous Y := P.continuous.comp ht
  have hn w : Y w ≠ apex projection := hp _
  have ha w (hw : z (T w) = 1 / 2) i (hi : 0 < weight i (Y w)) :
      1 < i ∧ w.1 0 < (i : ℝ≥0) ∧ w.1 1 < (i : ℝ≥0) := by
    have hu : (offset R w.1 0 : ℝ) < i := by
      change ((T w).1 0 : ℝ) < i
      rw [← (hmid _ hw).2]
      exact active_large _ (hn w) hi
    have hv : R + w.1 0 + w.1 1 < (i : ℝ≥0) := by
      rw [← NNReal.coe_lt_coe, NNReal.coe_natCast]
      simpa only [offset, ite_true] using hu
    have hl : (1 : ℝ≥0) < (i : ℝ≥0) :=
      (hr.trans_le ((le_add_of_nonneg_right zero_le).trans
        (le_add_of_nonneg_right zero_le))).trans hv
    refine ⟨by exact_mod_cast hl, ?_, ?_⟩
    · exact ((le_add_of_nonneg_left zero_le).trans
        (le_add_of_nonneg_right zero_le)).trans_lt hv
    exact (le_add_of_nonneg_left zero_le).trans_lt hv
  refine ⟨⟨z ∘ T, fun i w ↦ weight i (Y w), z.continuous.comp ht, fun x ↦ h₀ _,
    fun x ↦ h₁ (offset R x) ?_, fun w _ i ↦ ?_, fun w hw ↦ ?_, fun w _ ↦ ?_,
    ha, fun w hw i j hij hi hj ↦ ?_⟩⟩
  · simp only [offset, ite_true]
    exact (le_add_of_nonneg_right zero_le).trans (le_add_of_nonneg_right zero_le)
  · exact (continuousAt_weight i (hn w)).comp hy.continuousAt
  · exact exists_weight _ (hn w) (hmid _ hw).1
  · obtain ⟨n, hf⟩ := locally_finite _ (hn w)
    exact ⟨n, hy.continuousAt.eventually hf⟩
  · have hi' : i ≠ 0 := (zero_lt_one.trans (ha w hw i hi).1).ne'
    have hu : (offset R w.1 i : ℝ) < j := by
      change ((T w).1 i : ℝ) < j
      rw [← (hmid _ hw).2]
      exact active_pair _ (hn w) hij hi hj
    rw [← NNReal.coe_lt_coe, NNReal.coe_natCast]
    simpa only [offset, hi', ite_false] using hu

end TopologyByExample.Gate
