/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Theorems.ClosedExtensionOmega
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.LeafBundle013

/-!
# Local contractibility and the failure of ω-Lindelöfness

Adding a generic point gives local contractibility and preserves hereditary
Lindelöfness. The Sorgenfrey line still obstructs countable ω-subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ClosedExtensionOmega

open FrontierMined LocalHomotopy

private abbrev Space := ClosedExtension SorgenfreyLine

private theorem localContraction : LocalContractible Space := by
  have : HasGenericPoint Space := ClosedExtension.hasGenericPoint
  exact HasGenericPoint.localContractible

private theorem obstruction : ¬ CoverGames.CountableSubcover .omega Space :=
  fun h ↦ MengerMore.sorgenfrey_omega (ClosedExtension.omegaLindelof_iff.mp h)

/-- TBE-OP-11383. A Lindelöf LC¹ space without countable ω-subcovers. -/
theorem triple565 : RankedTriple0565 :=
  ⟨Space, inferInstance, one_of_simple (simple_of_local localContraction),
    ClosedExtension.lindelofSpace_iff.mpr inferInstance, obstruction⟩

/-- TBE-OP-11409. A hereditarily Lindelöf, semilocally contractible counterexample. -/
theorem triple640 : RankedTriple0640 :=
  ⟨Space, inferInstance, ClosedExtension.lindelof_transfer.mpr inferInstance, obstruction,
    semi_of_weak (weak_of_local localContraction)⟩

end TopologyByExample.OpenProblems.Resolved.ClosedExtensionOmega
