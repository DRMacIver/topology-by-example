/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.FunctionSets

/-!
# Canonical sets in a forcing extension

Supply a name for a set densely below a condition. Each rule lists
the fragment required by the construction. Uniqueness has a separate
proof with its own assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_law Naturals.unique
derive_law exists_naturals
derive_law exists_power
derive_law exists_two
derive_law exists_functions
derive_law Two.unique
derive_law FunctionSpace.unique
derive_law Topology.Power.unique

derive_forcing_law Naturals.unique as Naturals.forcing.unique
derive_forcing_law exists_naturals as force_naturals
derive_forcing_law exists_power as force_power
derive_forcing_law exists_two as force_two
derive_forcing_law exists_functions as force_functions
derive_forcing_law Two.unique as Two.forcing.unique
derive_forcing_law FunctionSpace.unique as FunctionSpace.forcing.unique
derive_forcing_law Topology.Power.unique as Topology.Power.forcing.unique

end TopologyByExample.Forcing.MembershipModel
