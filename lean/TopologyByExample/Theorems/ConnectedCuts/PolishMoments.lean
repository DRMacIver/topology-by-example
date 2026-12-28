/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.SeriesMap
public import TopologyByExample.Theorems.ConnectedCuts.MomentNorm
public import TopologyByExample.Theorems.ConnectedCuts.NormObstruction

/-!
# The moment space is Polishable

The product of discrete coefficient rows is a Polish group. Transport
its topology along the continuous additive bijections. This gives the
inherited Borel structures and proves both inclusions of the corresponding
norm hulls are strict.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem series_polish : PolishSpace Series := by infer_instance

theorem series_group : IsTopologicalAddGroup Series := by infer_instance

theorem full_polishable : Polishable full := by
  have := series_polish
  have := series_group
  exact polishable_of_equiv fullEquiv continuous_fullEquiv

theorem space_polishable : Polishable space := by
  have := series_polish
  have := series_group
  exact polishable_of_equiv seriesEquiv continuous_seriesEquiv

theorem space_not_covered : ¬ (space : Set Bits) ⊆ covered :=
  fun h ↦ not_polishable_of_covered space subgroup_le h space_polishable

theorem hull_lt : hull < space :=
  lt_of_le_not_ge hull_le (fun h ↦ space_not_covered (fun _ hf ↦ hull_covered (h hf)))

theorem fullHull_lt : fullHull < full :=
  lt_of_le_not_ge fullHull_le (fun h ↦ hull_lt.not_ge (Submodule.map_mono h))

end Moment

end TopologyByExample.ConnectedCuts.Boolean
