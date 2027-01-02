/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SpaceRules

/-!
# Using L, N, K, B and J on a space

Specializations and counterexample tests for arbitrary membership
models and for names at a forcing condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


derive_space_rules L
derive_space_rules N
derive_space_rules K
derive_space_rules B
derive_space_rules J

end TopologyByExample.Forcing.MembershipModel.Topology
