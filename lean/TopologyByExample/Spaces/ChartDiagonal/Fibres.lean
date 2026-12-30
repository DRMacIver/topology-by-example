/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartDiagonal.Construction
public import TopologyByExample.Theorems.FibreObstruction
import all TopologyByExample.Theorems.FibreRelations

/-!
# The late fibres of a twisted ray observation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChartDiagonal

noncomputable section

open NormalSurface SpecialAronszajn FibreHomotopy
open scoped Cardinal unitInterval

variable (h : (𝔠 : Cardinal.{0}) = ℵ₁)

namespace Ray

/-- The value of a projection on a fibre that has yet to appear. -/
def edgeValue (i : Stage) : ((ℝ × ℝ) × ℝ) × ℝ :=
  ((((seed h).rank.symm i, 1), 1), 0)

theorem edgeValue_injective : Function.Injective (edgeValue h) :=
  fun _ _ he ↦ (seed h).rank.symm.injective (congrArg (fun z ↦ z.1.1.1) he)

/-- A stage admits only countably many whole rays. -/
theorem countable_ini (i : Stage) : (Iic i).Countable := by
  obtain ⟨j, hj⟩ := exists_gt i
  exact (CountableStages.countable_Iio j).mono fun _ hk ↦ lt_of_le_of_lt hk hj

/-- Outside the chart the observation depends only on the abscissa. -/
theorem late (k : Stage) (p : Space h) (hy : 0 ≤ (show Total Point from p).base.y)
    (hi : k < (seed h).rank (show Total Point from p).base.x) :
    observe h k p = edgeValue h ((seed h).rank (show Total Point from p).base.x) := by
  let q : Total Point := p
  have hn : q.base ∉ ((seed h).row k).domain := by
    rw [((seed h).entry k).domain]
    exact fun hq ↦ hq.elim hy.not_gt hi.not_ge
  let _ := (seed h).space
  change projection ((seed h).row k) ((family h).g k) q = _
  rw [projection_late hn, edge hy, edgeValue, Equiv.symm_apply_apply]

/-- At late indices the entire fibre of a fixed observation lies over a
single abscissa, at nonnegative height. -/
theorem fibre (k i : Stage) (p : Space h) (he : observe h k p = edgeValue h i) :
    0 ≤ (show Total Point from p).base.y ∧
    (seed h).rank (show Total Point from p).base.x = i := by
  let q : Total Point := p
  have hx : q.base.x = (seed h).rank.symm i := congrArg (fun z ↦ z.1.1.1) he
  have hy : NormalSurface.base.z q.base = 1 := congrArg (fun z ↦ z.1.1.2) he
  refine ⟨le_of_not_gt fun hn ↦ ?_, ?_⟩
  · exact (show NormalSurface.base.z q.base < 1 from base_mem.mpr hn).ne hy
  · exact (congrArg (seed h).rank hx).trans (Equiv.apply_symm_apply _ _)

/-- Every fibre beyond the chosen chart contains a whole line. -/
theorem nontrivial_fibre (k i : Stage) (hi : k < i) :
    (observe h k ⁻¹' {edgeValue h i}).Nontrivial := by
  let p (r : ℝ) : Space h := (⟨⟨(seed h).rank.symm i, 0⟩, r⟩ : Total Point)
  have hp (r : ℝ) : observe h k (p r) = edgeValue h i := by
    have hx : (seed h).rank (show Total Point from p r).base.x = i :=
      Equiv.apply_symm_apply _ _
    exact (late h k (p r) le_rfl (hx.symm ▸ hi)).trans (congrArg _ hx)
  exact ⟨p 0, hp 0, p 1, hp 1, fun he ↦
    zero_ne_one (congrArg (fun z : Space h ↦ (show Total Point from z).label) he)⟩

theorem large (k : Stage) :
    ∀ᶠ i in atTop, (observe h k ⁻¹' {edgeValue h i}).Nontrivial :=
  (eventually_gt_atTop k).mono fun i hi ↦ nontrivial_fibre h k i hi

theorem closed_test (k : Stage) :
    Saturated (fun i ↦ observe h k ⁻¹' {edgeValue h i}) atTop := by
  intro B hb
  obtain ⟨j, hj⟩ := (closure_test h).2 B
  filter_upwards [eventually_gt_atTop j] with i hi
  intro p hp q hq hpB
  have same (z : Space h) (hz : observe h k z = edgeValue h i) :
      observe h j z = edgeValue h i := by
    obtain ⟨hy, hx⟩ := fibre h k i z hz
    exact (late h j z hy (hx.symm ▸ hi)).trans (congrArg _ hx)
  rw [← hb.closure_eq, hj j le_rfl]
  exact subset_closure ⟨p, hpB, (same p hp).trans (same q hq).symm⟩

end Ray

end

end TopologyByExample.ChartDiagonal
