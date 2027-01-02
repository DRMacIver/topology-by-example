/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.FunctionLaws
public import TopologyByExample.Forcing.Logic.ForcingPrimitives

/-!
# Functions at a condition

Use the same proofs of totality, bounds and uniqueness in
arbitrary models and in the presence of names. Outputs of a
total map need only exist after passing to a stronger condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_forcing Injects

derive_forcing_law Maps.total as Maps.forcing.total
derive_forcing_law Maps.bounds as Maps.forcing.bounds
derive_forcing_law Maps.unique as Maps.forcing.unique
derive_forcing_law Injects.unique as Injects.forcing.unique
derive_forcing_law BoundedBy.witness as BoundedBy.forcing.witness

end TopologyByExample.Forcing.MembershipModel
