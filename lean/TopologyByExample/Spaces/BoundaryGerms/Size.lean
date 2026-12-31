/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Spread
public import TopologyByExample.Theorems.BoundaryGerms.Extent
import TopologyByExample.Theorems.SparseTwin013

/-!
# Countable extent and uncountable spread in a local half-space

The old square is compact. The closed layer of extra points
has countable extent and an uncountable discrete subspace.
The enlargement therefore has countable extent and fails
hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped Filter

theorem extent : ∀ s : Set Square, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  square.countable_extent.mpr ⟨countableExtent_of_lindelofSpace, chosen.extent⟩

theorem not_spread : ¬ CountableSpread Square := by
  intro h
  have := (square.spread.mp h).2
  exact chosen.not_ccc ccc_of_countableSpread

theorem not_hereditarily_separable : ¬ HereditarilySeparableSpace Square :=
  fun _ ↦ not_spread countableSpread_of_hereditarilySeparable

end TopologyByExample.BoundaryGerms
