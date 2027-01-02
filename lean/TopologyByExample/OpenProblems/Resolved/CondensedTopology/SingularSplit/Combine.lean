/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.System
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SeriesUpper
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CohenReal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalSystem
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Combining the bounds at the first singular aleph

The canonical supports imply the colour bound at each prefix. The resulting
history of open sets and the schedule for the lower bound use the same iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}


variable {M : CTM.{u}} {D : Memory M.carrier}

/-- Combine the two bounds without changing the ground model or the forcing. -/
def combine (J : MainSystem D)
    (hb : Scheduled J.vertical.final (alephOmegaIn M.carrier)) : Construction.{u} :=
  J.vertical.construction alephOmegaIn_mem alephSeqIn_mem (Cohen.alephOmega_cof M.carrier)
    (alephNatIn_subset_alephOmegaIn 1) hb (J.history (System.rightColors J))

assert_standard_axioms combine

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
