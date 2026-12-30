/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Characterisation
public import TopologyByExample.Spaces.OstaszewskiSpace

/-!
# Two circles around Ostaszewski's space

Under diamond the space with real charts is countably compact, connected
and hereditarily separable, yet its closed copy of Ostaszewski's space
prevents it from being Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

/-- Choose compact open patches of decreasing rank. -/
def patches : Roots (OstaszewskiSpace h) :=
  have := Ostaszewski.locallyCountable h
  Roots.available.some

/-- The countable basis at each centre is obtained by peeling off earlier pieces. -/
def layout : Layout (OstaszewskiSpace h) := (patches h).layout

instance countable_leaves : Countable (layout h).leaf := by
  have : CountableSpread (OstaszewskiSpace h) := countableSpread_of_hereditarilySeparable
  exact (HalfLineBridges.countable_leaves
    (ccc_of_countableSpread (X := OstaszewskiSpace h))).to_subtype

/-- The space with Ostaszewski centres. -/
abbrev Space := HalfLineBridges.Space (layout h)

/-- Geometry of the closed copy. -/
theorem presentation : Representation (embed (layout h)) :=
  representation (layout h) (patches h).layout_basis

instance nontrivial : Nontrivial (Space h) :=
  (presentation h).closed.injective.nontrivial

theorem line : LocalModels.Charts (Space h) ℝ := (presentation h).charts

theorem connected : PreconnectedSpace (Space h) := (presentation h).connected inferInstance

theorem no_cut : ¬HasCutPoint (Space h) := (presentation h).no_cut inferInstance

theorem hereditary : HereditarilySeparableSpace (Space h) :=
  (presentation h).hereditary.mpr inferInstance

theorem countably_compact : CountablyCompactSpace (Space h) :=
  (presentation h).countably_compact.mpr inferInstance

theorem not_lindelof : ¬LindelofSpace (Space h) :=
  fun hl ↦ Ostaszewski.not_lindelof h ((presentation h).lindelof.mp hl)

theorem not_t2 : ¬T2Space (Space h) := (presentation h).not_t2 inferInstance

end Example

end TopologyByExample.HalfLineBridges
