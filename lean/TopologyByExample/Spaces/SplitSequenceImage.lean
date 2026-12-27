/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceCofinite
public import TopologyByExample.Spaces.SplitSequenceLimit
public import TopologyByExample.Spaces.SplitSequenceSize
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Metric images collapse almost every tip

For a continuous map into a metrizable space, a single value
occurs at all but countably many tips. This obstructs every
coarser metrizable topology for uncountable alphabets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Filter Topology TopologicalSpace

variable {X F : Type} [TopologicalSpace F] (M : Data X F)
  {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]

theorem metric_image [Infinite X] {f : M.Space → Y} (hf : Continuous f) :
    ∃ y : Y, Tendsto (fun x ↦ f (tip x)) cofinite (𝓝 y) ∧
      {x | f (tip x) ≠ y}.Countable := by
  let := metrizableSpaceMetric Y
  obtain ⟨y, hy⟩ := cofinite_limit (f := fun x ↦ f (tip x)) (M.metric_limit hf)
  let U (n : ℕ) := Metric.ball y (1 / ((n : ℝ) + 1))
  have h (n : ℕ) : {x | f (tip x) ∉ U n}.Finite :=
    mem_cofinite.mp (hy (Metric.ball_mem_nhds y (by positivity)))
  refine ⟨y, hy, (countable_iUnion fun n ↦ (h n).countable).mono ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
  exact mem_iUnion.mpr ⟨n, fun ha ↦ hn.not_ge (Metric.mem_ball.mp ha).le⟩

variable [Uncountable X]

theorem no_injection {f : M.Space → Y} (hf : Continuous f) : ¬ Function.Injective f := by
  intro hi
  obtain ⟨y, _, hy⟩ := M.metric_image hf
  have hs : {x | f (tip x) = y}.Subsingleton :=
    fun _ ha _ hb ↦ M.tip_injective (hi (ha.trans hb.symm))
  refine not_countable_univ (α := X) ((hy.union hs.finite.countable).mono fun x _ ↦ ?_)
  exact or_iff_not_imp_right.mpr id

theorem not_submetrizable : ¬ SubmetrizableSpace M.Space := by
  intro h
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  exact M.no_injection (@continuous_id_of_le M.Space _ t ht) Function.injective_id

end TopologyByExample.SplitSequences.Data
