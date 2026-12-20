/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Spaces.UnitPseudocircle

/-!
# A fixed-point H-space with nontrivial first homology

The unit does not belong to the path component carrying the homology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UnitPseudocircle

open FrontierMined TopologyByExample.UnitPseudocircle

/-- TBE-OP-11399. The pseudocircle with a unit witnesses all three requirements. -/
theorem triple617 : RankedTriple0617 :=
  ⟨Space, inferInstance, fixedPoint, hSpace, not_trivialFirst⟩

end TopologyByExample.OpenProblems.Resolved.UnitPseudocircle
