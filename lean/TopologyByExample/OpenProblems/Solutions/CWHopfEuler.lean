/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Theorems.CWHopf

/-!
# Euler characteristic of compact connected CW H-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CWHopfEuler

open FrontierMined CWComplexes

/-- Noncontractibility forces vanishing Euler characteristic. -/
theorem row4970 :
    ¬CompactConnectedCwComplexesRowMUA3x009NotContractibleAndHSpaceAndNotEulerH93CE36 := by
  rintro ⟨X, t, hc, hp, hn, hw, he, hs⟩
  exact he (cw_compact_connected_hSpace_not_contractible_eulerZero hn)

/-- Nontrivial reduced homology rules out contractibility. -/
theorem row4971 :
    ¬CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 := by
  rintro ⟨X, t, hn, hc, hp, hw, he, hs⟩
  exact he (cw_compact_connected_hSpace_not_contractible_eulerZero fun _ ↦ hn contractible_acyclic)

end TopologyByExample.OpenProblems.Solutions.CWHopfEuler
