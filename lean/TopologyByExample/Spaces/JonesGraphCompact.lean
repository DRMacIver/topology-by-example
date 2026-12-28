/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSections
public import TopologyByExample.Spaces.CDHBernsteinMenger
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.Theorems.CompactlyAnalyticMeasure

/-!
# Compact subsets, K-analyticity and the Menger property

Each compact part is countable, by comparison with its translate.
The first-coordinate map therefore rules out K-analyticity, and a
closed horizontal section rules out Menger selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open MeasureTheory CoverGames

namespace Example

variable (A : Example)

theorem compact_countable (C : Set A.graph) (hc : IsCompact C) : C.Countable := by
  let f (x : A.graph) : Plane := (A.axis x, x.val.2 + 1)
  have hf : Continuous f :=
    A.continuous_axis.prodMk (continuous_subtypeVal.snd.add continuous_const)
  by_contra hn
  have ht : ¬(Prod.fst '' (f '' C)).Countable := by
    rw [image_image]
    intro h
    exact hn ((h.preimage A.axis.injective).mono (subset_preimage_image A.axis _))
  obtain ⟨_, hg, x, -, rfl⟩ := A.hits _ (hc.image hf).isClosed ht
  have he : x.val.2 + 1 = x.val.2 + 0 :=
    (congrArg Prod.snd (A.single hg x.property rfl)).trans (add_zero _).symm
  exact one_ne_zero (add_left_cancel he)

theorem not_kanalytic : ¬CompactlyAnalytic A.graph := by
  intro h
  have hv := h.volume_range_eq_zero A.compact_countable A.continuous_axis
  rw [A.axis.surjective.range_eq] at hv
  have ht := measure_mono_null (subset_univ (Icc (0 : ℝ) 1)) hv
  simp [Real.volume_Icc] at ht

theorem not_menger : ¬ Wins .point .fin .sequence A.graph := by
  intro h
  obtain ⟨e, he⟩ := A.level_embedding 0
  exact (A.level_bernstein 0).not_menger (h.of_closedEmbedding he)

end Example

end TopologyByExample.JonesGraph
