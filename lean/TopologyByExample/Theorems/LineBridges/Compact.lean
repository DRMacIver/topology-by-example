/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Charts
public import TopologyByExample.Theorems.LineBridges.Remainder
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Local compactness and dense compact subspaces

A bridge has an open real neighbourhood. Compact neighbourhoods and
local metrizability pass to the enlarged space. A compact old part
witnesses compact boundedness of the whole extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

private theorem push_compact {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    [LocallyCompactSpace X] {f : X → Z} {x : X} {y : Z}
    (hc : Continuous f) (he : map f (𝓝 x) = 𝓝 y)
    {U : Set Z} (hu : U ∈ 𝓝 y) : ∃ K ∈ 𝓝 y, K ⊆ U ∧ IsCompact K := by
  rw [← he] at hu ⊢
  obtain ⟨K, hk, hs, hkc⟩ := local_compact_nhds (mem_map.mp hu)
  exact ⟨f '' K, image_mem_map hk, image_subset_iff.mpr hs, hkc.image hc⟩

theorem locally_compact [LocallyCompactSpace Y] : LocallyCompactSpace D.Space := by
  constructor
  rintro (y | b) U hu
  · exact push_compact D.open_base.continuous (D.open_base.map_nhds_eq y) hu
  have he := D.map_cross b 0
  rw [D.cross_zero] at he
  exact push_compact (D.cross_continuous b) he hu

theorem local_metric [MetrizableSpace Y] : LocallyMetrizableSpace D.Space := by
  constructor
  rintro (y | b)
  · exact ⟨_, D.open_base.isOpen_range.mem_nhds (mem_range_self y),
      D.open_base.isEmbedding.toHomeomorph.symm.isEmbedding.metrizableSpace⟩
  obtain ⟨U, ho, hu, V, _, ⟨e⟩⟩ := D.interval_at b
  exact ⟨U, ho.mem_nhds hu, e.symm.isEmbedding.metrizableSpace⟩

theorem compact_bounded [CompactSpace Y] : CompactBoundedSpace D.Space :=
  CompactBoundedSpace.of_compact_dense (isCompact_range D.open_base.continuous) D.dense

end Rows

end TopologyByExample.LineBridges
