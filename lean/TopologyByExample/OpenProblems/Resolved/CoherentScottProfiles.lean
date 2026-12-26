/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Theorems.CoherentLocalScottSobriety

/-!
# Coherent Scott spaces with prescribed compactness and category

A coherent core-compact Scott dcpo is locally compact and sober.
This rules out both Baire alternatives for each of two proposed types
of noncompact space. The compact counterparts are already equivalent
to these four questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CoherentScottProfiles

open DomainProfiles

/-- TBE-OP-6118. Local compactness follows even without the Baire hypothesis. -/
theorem not_6118 : ¬ DomainProfile00001000100100010000000 := by
  rintro ⟨X, _, _, hd, hs, hc, _, hnl, hco, _⟩
  exact hnl CoherentScott.locallyCompactSpace

/-- TBE-OP-6119. The Baire alternative has the same obstruction. -/
theorem not_6119 : ¬ DomainProfile00001000100100010000001 := by
  rintro ⟨X, _, _, hd, hs, hc, _, hnl, hco, _⟩
  exact hnl CoherentScott.locallyCompactSpace

/-- TBE-OP-6166. The locally compact Scott dcpo must be sober. -/
theorem not_6166 : ¬ DomainProfile00001000100101010000000 := by
  rintro ⟨X, _, _, hs, hd, hl, hco, hns, _⟩
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact hns CoherentScott.soberSpace

/-- TBE-OP-6167. The Baire alternative has the same obstruction. -/
theorem not_6167 : ¬ DomainProfile00001000100101010000001 := by
  rintro ⟨X, _, _, hs, hd, hl, hco, hns, _⟩
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  exact hns CoherentScott.soberSpace

end TopologyByExample.OpenProblems.Resolved.CoherentScottProfiles
