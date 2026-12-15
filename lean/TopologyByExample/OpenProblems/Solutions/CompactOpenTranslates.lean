/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.CompactOpenTranslates

/-!
# Two noncompact profiles with a compatible group structure

Strong local homogeneity and total separation give a clopen basis. The compact-open
group property then gives local compactness. A compact open neighbourhood of the
identity lets us apply the permutation argument to the group's translates
(`HomeoGroups.compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6332. The compatible group would be compact. -/
theorem op6332 : ¬ HomeomorphismProfile00001111101101011100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup hd)

/-- TBE-OP-6337. The same obstruction applies with countable dense homogeneity. -/
theorem op6337 : ¬ HomeomorphismProfile00001111101101111100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup hd)

end TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates
