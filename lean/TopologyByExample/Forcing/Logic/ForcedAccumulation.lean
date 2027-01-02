/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CantorAccumulation
public import TopologyByExample.Forcing.Logic.ForcingCubes
public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.ForcingLeastBit

/-!
# Reading the accumulation argument at a forcing condition

This proof uses the internal theorem on sequentiality directly.
In particular there is no need to unfold the forcing formula for
the open sets of Cantor space at this stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Topology

derive_forcing_law CantorSequential.injection as CantorSequential.forcing.injection


end Topology

end TopologyByExample.Forcing.MembershipModel
