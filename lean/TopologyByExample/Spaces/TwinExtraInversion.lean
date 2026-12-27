/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSpread
public import TopologyByExample.Theorems.EscapingMoreBaire
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compact-open homeomorphism groups of paired Cantor patches

A large sample forces nondiscreteness, so the criterion for locally
countable sequential Baire spaces would force compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.TwinPatches.Carrier

theorem not_compact_open (D : Carrier) (h : D.LargeSample) :
    ¬CompactOpenHomeoGroup D.Space := by
  intro hc
  have hn : ¬DiscreteTopology D.Space := fun _ ↦ D.not_completely_normal h inferInstance
  have := D.locally_compact
  have := D.locally_countable
  have := IsolatedSequences.compact_baire hn
  exact D.not_lindelof inferInstance

end TopologyByExample.TwinPatches.Carrier
