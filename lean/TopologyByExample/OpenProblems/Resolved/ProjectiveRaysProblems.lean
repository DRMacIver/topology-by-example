/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.ProjectiveRays

/-!
# Torsion in spaces with a countable dispersion set

The rays of the finite sign quotient answer both questions affirmatively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveRays

open FrontierMined TopologyByExample.ProjectiveRays

/-- TBE-OP-11437. Compact Hausdorff tests and a countable dispersion set
are compatible with torsion in first homology. -/
theorem rankedTriple0733 : RankedTriple0733 :=
  ⟨TopologyByExample.ProjectiveRays, inferInstance, countableDispersion, kThree,
    not_torsionFreeHomology⟩

/-- TBE-OP-11480. Local arc connectedness and a countable dispersion set
are compatible with torsion in the fundamental group. -/
theorem rankedTriple0900 : RankedTriple0900 :=
  ⟨TopologyByExample.ProjectiveRays, inferInstance, countableDispersion, locallyArcConnected,
    not_torsionFreeFundamentalGroup⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveRays
