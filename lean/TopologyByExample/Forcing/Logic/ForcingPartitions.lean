/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingOperations
public import TopologyByExample.Forcing.Logic.ForcingCubes
public import TopologyByExample.Forcing.Logic.CantorJ
public import TopologyByExample.Forcing.Logic.ForcedLaws

/-!
# The internal partition arguments at a condition

Includes the simultaneous description of Cantor space used in J.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


derive_forcing Cell
derive_forcing PartitionBase
derive_forcing PartitionBase.Meets
derive_forcing Cube.FinitePatch
derive_forcing CantorFacts

derive_forcing_law J.realChoice as J.forcing.realChoice

end TopologyByExample.Forcing.MembershipModel.Topology
