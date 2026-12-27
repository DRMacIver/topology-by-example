/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Consequences
public import TopologyByExample.Spaces.GateSpace.Contracts

/-!
# Contractible neighbourhoods inside the noncontractible puncture

The puncture over the rigid parameter space has contractible
neighbourhoods of every compact subset despite failing to contract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Gate

/-- The puncture is weakly locally contractible. -/
theorem puncture_weakLocalContractible : LocalHomotopy.WeakLocalContractible Puncture :=
  GateSpace.puncture_weakLocalContractible GateRigid.projection

/-- Every compact subset of the puncture has a contractible neighbourhood. -/
theorem puncture_compact {K : Set Puncture} (hk : IsCompact K) :
    ∃ V : Set Puncture, K ⊆ interior V ∧ ContractibleSpace V :=
  GateSpace.contractible_neighbourhood_of_compact hk

end TopologyByExample.Gate
