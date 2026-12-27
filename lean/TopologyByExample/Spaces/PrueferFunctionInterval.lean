/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionBasic
public import TopologyByExample.Theorems.CpMeasureSupport
public import TopologyByExample.Theorems.CpTransfers
import all TopologyByExample.Spaces.PrueferHalfPlaneCovers

/-!
# The interval in the domain

The translated height projects continuously onto a unit interval.
A compact segment also witnesses the obstruction to the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open OpenProblems.Solutions.Sweep30E1 PruferHalf PointwiseFunctionSpace

theorem real_path : ¬ TotallyPathDisconnectedSpace ℝ := by
  intro h
  have hs : Subsingleton ℝ := TotallyPathDisconnectedSpace.subsingleton
  exact zero_ne_one (hs.elim 0 1)

variable (A : Set ℝ)

theorem projects : ∃ q : Domain A → unitInterval, Continuous q ∧ Function.Surjective q := by
  let q (x : Domain A) := max 0 (min 1 (height x.val - 1))
  have hq (x : Domain A) : q x ∈ unitInterval :=
    ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  refine ⟨fun x ↦ ⟨q x, hq x⟩, Continuous.subtype_mk ?_ _, fun y ↦ ?_⟩
  · exact continuous_const.max (continuous_const.min
      ((continuous_height.comp continuous_subtypeVal).sub continuous_const))
  have h : 0 < y.val + 1 := add_pos_of_nonneg_of_pos y.property.1 zero_lt_one
  refine ⟨Pruefer.sky A (0, ⟨y.val + 1, h⟩), Subtype.ext ?_⟩
  change max 0 (min 1 (y.val + 1 - 1)) = y.val
  rw [add_sub_cancel_right, min_eq_right y.property.2, max_eq_right y.property.1]

theorem not_sequential : ¬ SequentialSpace (Space A) := by
  obtain ⟨_, hq, hs⟩ := projects A
  exact not_sequential_of_surjective_interval hq hs real_path

theorem not_anticompact : ¬ AnticompactSpace (Domain A) := by
  let f (x : unitInterval) := Pruefer.sky A (x.val, ⟨1, zero_lt_one⟩)
  have hf : Continuous f :=
    (Pruefer.isOpenEmbedding_sky A).continuous.comp
      (continuous_subtypeVal.prodMk continuous_const)
  have hi : Function.Injective f :=
    fun _ _ h ↦ Subtype.ext (congrArg Prod.fst ((Pruefer.isOpenEmbedding_sky A).injective h))
  exact fun h ↦ infinite_range_of_injective hi (h.finite_of_isCompact _ (isCompact_range hf))

theorem meagre : IsMeagre (univ : Set (Space A)) := by
  by_contra h
  have hp := (anticompact_or_pseudocompact inferInstance inferInstance inferInstance h).resolve_left
    (not_anticompact A)
  obtain ⟨m, hm⟩ := (hp.bddAbove_and_bddBelow_range (ContinuousMap.id ℝ)).1
  exact (lt_add_one m).not_ge (hm (mem_range_self (m + 1)))

end TopologyByExample.PrueferFunction
