/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.RealTracks

/-!
# Two σ-connected examples on the same space of real tracks

A countable track suffices to test a closed fibre along any sequence
approaching a given real number. This reflects closed partitions to
the real line, though every point has a countable neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- TBE-OP-11322. Disjoint cozero sets on the two sides of zero cannot
be enlarged to disjoint zero sets. -/
theorem rankedTriple0279 : RankedTriple0279 :=
  ⟨RealTracks.Space, inferInstance, RealTracks.locallyCountable,
    RealTracks.sigmaConnected, RealTracks.not_zeroSetFSpace⟩

/-- TBE-OP-11378. The value map is an unbounded continuous real function. -/
theorem rankedTriple0554 : RankedTriple0554 :=
  ⟨RealTracks.Space, inferInstance, RealTracks.fSpace,
    RealTracks.not_pseudocompact, RealTracks.sigmaConnected⟩

end TopologyByExample.OpenProblems.Resolved
