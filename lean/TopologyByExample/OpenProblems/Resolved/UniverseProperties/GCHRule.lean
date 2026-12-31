/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ProfileInterpretation
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal

/-!
# Topological consequences of GCH

Apply the interpretation of CH to the first instance of GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

open Forcing

/-- Under GCH the characterisation of CH by `BN` applies. -/
theorem GCH_imp_BN (h : Cardinals.GCH.{0}) : BN :=
  ch_iff_BN.mp (gchIn_implies_chIn (Cardinals.gchIn_univ_iff.mpr h))

end TopologyByExample.UniverseProperty
