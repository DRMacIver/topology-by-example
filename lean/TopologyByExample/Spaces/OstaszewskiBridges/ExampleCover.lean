/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.CoverProfile
public import TopologyByExample.Spaces.OstaszewskiBridges.Example

/-!
# Finite covers by closures and the set of centres

A finite subfamily with dense union always suffices for a cover, while
the neighbourhoods of the centres obstruct the hereditary version even
with countably many choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem quasiHClosed : QuasiHClosedSpace (Space h) :=
  dense_compact (presentation h).compact (presentation h).dense

theorem countableDimensional : CountableDimensionalSpace (Space h) :=
  (presentation h).countable_dimensional

theorem not_almost_hereditary : ¬AlmostHereditarilyLindelof (Space h) := by
  intro ha
  have hs : ∀ x : OstaszewskiSpace h, ∃ U ∈ 𝓝 x, (closure U).Countable := by
    intro x
    refine ⟨(patches h).patch x, ((patches h).open_patch x).mem_nhds ((patches h).mem x), ?_⟩
    rw [((patches h).compact x).isClosed.closure_eq]
    exact (patches h).countable x
  have := countable_of_almost (layout h) (patches h).layout_basis hs ha
  exact Ostaszewski.not_lindelof h inferInstance

end Example

end TopologyByExample.HalfLineBridges
