/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1
public import TopologyByExample.OpenProblems.Solutions.Sweep29AOrbits

/-!
# TBE-OP-5569: the compact T₁ grid space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits`. The point
`apex` is not isolated, while each of its neighbourhoods contains grid points, which are isolated.
Homeomorphisms preserve isolated points, so the orbit of `apex` is not open.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5569

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5569 fails: the homeomorphism orbit of `apex` is not open. -/
theorem disproved : ¬FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits := 
  Sweep29AOrbits.not_openOrbitsSpace_of_isolated_near apex not_isOpen_singleton_apex
    fun _ hU ha ↦ (exists_cell_mem hU ha).elim fun i ⟨j, hj⟩ ↦ ⟨_, hj, isOpen_singleton_cell i j⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5569
