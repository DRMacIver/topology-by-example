/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.LeastBit
public import TopologyByExample.Forcing.Logic.ForcingPrimitives

/-!
# The least-bit relation at a condition

The assertions that the given bit is set and that each earlier
one is absent use the same names. The selector must itself be
a name in the chosen domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_forcing LeastBit
derive_forcing SelectLeast

end TopologyByExample.Forcing.MembershipModel
