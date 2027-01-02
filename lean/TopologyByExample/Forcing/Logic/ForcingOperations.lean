/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OperationGraphs
public import TopologyByExample.Forcing.Logic.ForcingPrimitives

/-!
# Forcing views of internal set operations

These are relational graphs. Statements about an operation apply
to any name with the required graph property at the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_forcing Triple
derive_forcing Inserts
derive_forcing Singleton
derive_forcing Unordered
derive_forcing IsJoin

end TopologyByExample.Forcing.MembershipModel
