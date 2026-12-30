/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Meet
import Mathlib.Tactic.TypeStar

/-!
# Paths depending continuously on both endpoints

Move each endpoint to the common part of its arm and the
other endpoint's arm. Joining the two motions gives a path
between the endpoints, constant when they coincide. Thus any
two continuous maps into the space are homotopic relative to
every set where they agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem continuous_towards :
    Continuous (fun z : I × Space × Space ↦ towards z.1 z.2.1 z.2.2) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨s, x, y⟩
  by_cases hx : x = root
  · subst x
    have he : towards s root y = root := by
      rw [← arm_zero [], towards_arm, min_eq_left unitInterval.nonneg']
    change Tendsto (fun z : I × Space × Space ↦ towards z.1 z.2.1 z.2.2)
      (𝓝 (s, root, y)) (𝓝 (towards s root y))
    rw [he, IsInducing.subtypeVal.tendsto_nhds_iff, root_value]
    apply tendsto_pi_nhds.mpr
    intro i
    have h : Tendsto (fun z : I × Space × Space ↦ z.2.1.val i) (𝓝 (s, root, y)) (𝓝 0) := by
      have ht := ((continuous_apply i).comp (continuous_subtypeVal.comp
        (continuous_fst.comp continuous_snd))).tendsto (s, root, y)
      simpa [Function.comp_def] using ht
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
      (fun z ↦ (towards_bounds z.1 z.2.1 z.2.2 i).1)
      (fun z ↦ (towards_bounds z.1 z.2.1 z.2.2 i).2)
  obtain ⟨w, hw⟩ := away hx
  have h : Continuous (fun z : I × Space × Space ↦ arm w (min (height w z.2.1)
      (max (unitInterval.symm z.1) (height w z.2.2)))) :=
    (continuous_arm _).comp (((continuous_height w).comp (continuous_fst.comp continuous_snd)).min
      ((unitInterval.continuous_symm.comp continuous_fst).max
        ((continuous_height w).comp (continuous_snd.comp continuous_snd))))
  refine h.continuousAt.congr ?_
  filter_upwards [((continuous_coord w).comp
    (continuous_fst.comp continuous_snd)).continuousAt.eventually_ne hw] with z hz
  exact (towards_arm z.1 w (height w z.2.1) z.2.2).symm.trans
    (congrArg (fun a ↦ towards z.1 a z.2.2) (on_arm hz))

variable {Y : Type*} [TopologicalSpace Y]

/-- The end of the motion of the first map towards the second. -/
def common (f g : C(Y, Space)) : C(Y, Space) :=
  ⟨fun y ↦ towards 1 (f y) (g y), continuous_towards.comp
    (continuous_const.prodMk (f.continuous.prodMk g.continuous))⟩

theorem to_common (f g : C(Y, Space)) {S : Set Y} (h : EqOn f g S) :
    f.HomotopicRel (common f g) S := by
  refine ⟨⟨⟨⟨(fun z ↦ towards z.1 (f z.2) (g z.2)), ?_⟩, fun y ↦ towards_first _ _,
    fun _ ↦ rfl⟩, ?_⟩⟩
  · exact continuous_towards.comp
      (continuous_fst.prodMk ((f.continuous.prodMk g.continuous).comp continuous_snd))
  intro s y hy
  change towards s (f y) (g y) = f y
  rw [h hy, towards_same]

theorem relative (f g : C(Y, Space)) {S : Set Y} (h : EqOn f g S) :
    f.HomotopicRel g S := by
  have hc : common f g = common g f := ContinuousMap.ext (fun _ ↦ towards_last _ _)
  exact (to_common f g h).trans (hc.symm ▸ (to_common g f h.symm).symm)

theorem pointed (x : Space) :
    (ContinuousMap.id Space).HomotopicRel (ContinuousMap.const Space x) {x} :=
  relative _ _ (fun _ hx ↦ hx)

end TopologyByExample.BranchHedgehog
