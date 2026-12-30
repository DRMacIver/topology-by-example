/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPiLift
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Countable tightness and π-character in spaces of pointwise countable type

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablePiCharacter

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Apply the compact π-character theorem in K and lift its local π-base
using the countably generated neighbourhood filter of K. -/
theorem of_pointwise [R1Space X] [CountablyTightSpace X] (h : PointwiseCountableType X) :
    CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨K, hx, hk, hc⟩ := h x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountablyTightSpace K := PointExtension.tightness IsEmbedding.subtypeVal
  have : CountablePiCharacter K := pi_of_compact_r1
  exact of_compact_subset hk hc hx

end

end TopologyByExample.CountablePiCharacter
