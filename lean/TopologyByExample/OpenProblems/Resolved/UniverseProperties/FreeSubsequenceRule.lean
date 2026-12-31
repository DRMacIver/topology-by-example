/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.FreeSubsequence
import TopologyByExample.Theorems.TowerPerfectlyNormal

/-!
# Sequential compactness of completely normal compacta at large tower number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Under `C`, the countably tight case of sequential compactness suffices. -/
theorem C_and_SA_imp_B (hc : C) (hs : SA) : B := fun _ _ _ _ _ ↦
  seqCompactSpace_of_lt_pseudoIntersectionNumber_of_countablyTight
    (aleph_one_lt_pseudoIntersectionNumber_of_lt_towerNumber (C_iff.mp hc)) hs

end TopologyByExample.UniversePrinciple
