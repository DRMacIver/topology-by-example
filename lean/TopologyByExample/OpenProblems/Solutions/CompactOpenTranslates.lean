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
identity lets us apply the permutation argument to the group's translates.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates

open HomeoGroups HomeomorphismProfiles

private theorem obstruction {X : Type} [TopologicalSpace X] [T2Space X]
    [StronglyTwoHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    [StronglyLocallyHomogeneousSpace X] [CompactOpenHomeoGroup X]
    (hd : ¬ PreconnectedSpace X) (hg : AdmitsTopologicalGroupStructure X) : CompactSpace X := by
  obtain ⟨g, hg⟩ := hg.out
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : ZeroDimensionalSpace X := slh_totallySeparated_zeroDimensional
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X := by
    by_contra hn
    have := PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact hn
    exact not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional (X := X) inferInstance
  obtain ⟨K, hK, hk, _⟩ := exists_compact_subset isOpen_univ (mem_univ (1 : X))
  have hb := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).mp ‹_›
  obtain ⟨U, hU, hu, hsub⟩ := hb.exists_subset_of_mem_open hk isOpen_interior
  exact compact_of_torsion_compact_open
    (hK.of_isClosed_subset hU.1 (hsub.trans interior_subset)) hU.2 hu

/-- TBE-OP-6332. The compatible group would be compact. -/
theorem op6332 : ¬ HomeomorphismProfile00001111101101011100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (obstruction hd hg)

/-- TBE-OP-6337. The same obstruction applies with countable dense homogeneity. -/
theorem op6337 : ¬ HomeomorphismProfile00001111101101111100000 := by
  rintro ⟨X, _, htwo, ht, hn, hT, hd, _, _, hc, _, hs, _, hg⟩
  exact hn (obstruction hd hg)

end TopologyByExample.OpenProblems.Solutions.CompactOpenTranslates
