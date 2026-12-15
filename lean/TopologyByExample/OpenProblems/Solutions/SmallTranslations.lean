/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.SmallTranslations

/-!
# Metrizable group profiles with a torsion homeomorphism group

Disconnectedness and the action on pairs give total separation. The small translation
argument then forces a metrizable group with periodic homeomorphisms to be finite
(`HomeoGroups.finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SmallTranslations

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6273. The disconnected metrizable group profile without CDH is impossible. -/
theorem not_6273 : ¬ HomeomorphismProfile00001011101100011100100 := by
  rintro ⟨X, t, h2, ht, hc, _, hd, hm, _, _, _, _, _, hg⟩
  have := finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected hd
  exact hc Finite.compactSpace

/-- TBE-OP-6282. The disconnected metrizable group profile with CDH is impossible. -/
theorem not_6282 : ¬ HomeomorphismProfile00001011101100111100100 := by
  rintro ⟨X, t, h2, ht, hc, _, hd, hm, _, _, _, _, _, hg⟩
  have := finite_of_stronglyTwoHomogeneous_metrizable_torsion_not_connected hd
  exact hc Finite.compactSpace

end TopologyByExample.OpenProblems.Solutions.SmallTranslations
