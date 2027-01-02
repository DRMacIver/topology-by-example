/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Laws
public import TopologyByExample.Forcing.Logic.Graphs

/-!
# Axiom costs of reasoning with functions

Extract a local value with no set-theoretic axioms. For
uniqueness at arbitrary arguments, the proof uses Extensionality
and Pairing to recognize coded ordered pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


derive_law Maps.total
derive_law Maps.bounds
derive_law Maps.unique
derive_law Injects.unique
derive_law BoundedBy.witness

end TopologyByExample.Forcing.MembershipModel
