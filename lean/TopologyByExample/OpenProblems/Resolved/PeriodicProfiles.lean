/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Theorems.PeriodicObstruction

/-!
# Four periodic group profiles

The obstruction uses neither countable dense homogeneity nor continuity of
the compact-open group operations. All four assignments of these two bits
are therefore ruled out by the same implication.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.PeriodicProfiles

private theorem compact {X : Type} [TopologicalSpace X] [PreconnectedSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    [AdmitsTopologicalGroupStructure X] : CompactSpace X := by
  have : Subsingleton X := HomeoGroups.PeriodicGroup.subsingleton
  infer_instance

/-- TBE-OP-6289. The prescribed group structure would force compactness. -/
public theorem op6289 : ¬ HomeomorphismProfile00001011101101011101000 := by
  rintro ⟨X, t, -, ht, hnc, h2, hc, -, -, -, -, hs, -, hg⟩
  exact hnc compact

/-- TBE-OP-6294. The prescribed group structure would force compactness. -/
public theorem op6294 : ¬ HomeomorphismProfile00001011101101111101000 := by
  rintro ⟨X, t, -, ht, hnc, h2, hc, -, -, -, -, hs, -, hg⟩
  exact hnc compact

/-- TBE-OP-6333. The prescribed group structure would force compactness. -/
public theorem op6333 : ¬ HomeomorphismProfile00001111101101011101000 := by
  rintro ⟨X, t, -, ht, hnc, h2, hc, -, -, -, -, hs, -, hg⟩
  exact hnc compact

/-- TBE-OP-6338. The prescribed group structure would force compactness. -/
public theorem op6338 : ¬ HomeomorphismProfile00001111101101111101000 := by
  rintro ⟨X, t, -, ht, hnc, h2, hc, -, -, -, -, hs, -, hg⟩
  exact hnc compact

end TopologyByExample.OpenProblems.Resolved.PeriodicProfiles
