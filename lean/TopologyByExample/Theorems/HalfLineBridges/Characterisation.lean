/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Envelope
public import TopologyByExample.Theorems.HalfLineBridges.Rank
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Theorems.CountableSpreadGDelta

/-!
# Locally countable closed subspaces of spaces with real charts

A locally countable locally compact Hausdorff space with countably many
isolated points admits a representation by the two-circle construction.
In particular the countably compact examples of countable spread are
exactly the locally countable Hausdorff closed subspaces of countably
compact hereditarily separable spaces with real charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type} [TopologicalSpace X] [T2Space X] [LocallyCountableSpace X]

/-- The two-circle construction with arbitrarily many nonisolated centres. -/
theorem exists_representation [LocallyCompactSpace X] (h : (Roots.leaves X).Countable) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), Representation f :=
  represent Roots.available.some h

/-- Characterise the locally countable Hausdorff closed subspaces of
countably compact hereditarily separable spaces with real charts. -/
theorem embedding_iff :
    (LocallyCompactSpace X ∧ CountablyCompactSpace X ∧ CountableSpread X) ↔
      ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), IsClosedEmbedding f ∧
        LocalModels.Charts Y ℝ ∧ CountablyCompactSpace Y ∧ HereditarilySeparableSpace Y := by
  constructor
  · rintro ⟨hl, hc, hs⟩
    obtain ⟨Y, ty, f, hr⟩ := exists_representation
      (countable_leaves (ccc_of_countableSpread (X := X)))
    exact ⟨Y, ty, f, hr.closed, hr.charts, hr.countably_compact.mpr hc,
      hr.hereditary.mpr SatG.countableSpread_locallyCountable_hereditarilySeparable⟩
  rintro ⟨Y, ty, f, hf, hy, hc, hs⟩
  have : LocallyCompactSpace Y := hy.locally_compact
  have : CountableSpread Y := countableSpread_of_hereditarilySeparable
  refine ⟨hf.locallyCompactSpace, ?_, countableSpread_of_embedding hf.isEmbedding⟩
  rw [← isCountablyCompact_univ_iff, hf.isEmbedding.isCountablyCompact_iff, image_univ]
  exact hf.isClosed_range.isCountablyCompact

end TopologyByExample.HalfLineBridges
