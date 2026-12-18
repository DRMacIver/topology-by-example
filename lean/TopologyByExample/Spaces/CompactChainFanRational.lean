/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactChainFanCofinite
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Theorems.SequentialOnePoint
public import TopologyByExample.Theorems.TinyBundle015

/-!
# A fan of chains of compactified rational spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.CompactChainFan

/-- The two rational endpoints of each block. -/
def rationalEnds : Ends (OnePoint ℚ) := ⟨↑(0 : ℚ), ↑(1 : ℚ), by simp⟩

instance rational_kc : KCSpace (Fan rationalEnds) := by
  have : KCSpace ℚ := kcSpace_of_t2Space
  have : KCSpace (OnePoint ℚ) := kcSpace_onePoint_of_compactlyGeneratedSpace
  infer_instance

instance rational_sequential : SequentialSpace (Fan rationalEnds) := by
  have : SequentialSpace (OnePoint ℚ) := sequential_onePoint_of_lindelof
  infer_instance

instance rational_connected : PreconnectedSpace (Fan rationalEnds) := by
  have := OpcRationals.stronglyConnectedSpace
  infer_instance

end TopologyByExample.CompactChainFan
