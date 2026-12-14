/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.LongCycles

/-!
# Disconnected metrizable strongly 2-homogeneous spaces with torsion homeomorphism groups

Failure of countable dense homogeneity supplies a countable dense set. Strong
2-homogeneity transports one clopen separation to any pair of distinct points.
The torsion assumption then forces strong local homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SeparableProfiles

open HomeoGroups HomeomorphismProfiles

private theorem obstruction {X : Type} [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X]
    [StronglyTwoHomogeneousSpace X] [TorsionHomeomorphismGroup X] (hd : ¬ PreconnectedSpace X)
    (hc : ¬ CountableDenseHomogeneousSpace X) : StronglyLocallyHomogeneousSpace X := by
  have : TopologicalSpace.SeparableSpace X := by
    by_contra hn
    apply hc
    exact ⟨fun D _ hD hdense _ _ ↦ (hn ⟨D, hD, hdense⟩).elim⟩
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact slh_of_separable_metrizable_totallySeparated_torsion

/-- TBE-OP-6269. The given space would be strongly locally homogeneous. -/
theorem op6269 : ¬ HomeomorphismProfile00001011101100001100100 := by
  rintro ⟨X, _, htwo, ht, _, _, hd, hm, _, _, _, hn, hc, _⟩
  exact hn (obstruction hd hc)

/-- TBE-OP-6297. The given space would be strongly locally homogeneous. -/
theorem op6297 : ¬ HomeomorphismProfile00001011101110001100100 := by
  rintro ⟨X, _, htwo, ht, _, _, hd, hm, _, _, _, hn, hc⟩
  exact hn (obstruction hd hc)

end TopologyByExample.OpenProblems.Solutions.SeparableProfiles
