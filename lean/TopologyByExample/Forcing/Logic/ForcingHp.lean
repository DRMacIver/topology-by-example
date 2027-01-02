/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.MultipleChoiceLaw
public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.ForcedLaws

/-!
# Multiple choice at a forcing condition

The graph of a multiple choice function is quantified over names.
The forcing law follows directly from the proof over weak models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


derive_forcing MembershipModel.TransitiveHulls
derive_forcing MembershipModel.IsTransitiveClosure
derive_forcing PointFinite
derive_forcing LocallyFinite
derive_forcing RefineCovers
derive_forcing ClopenFamily
derive_forcing Sample
derive_forcing Samples
derive_forcing MultipleAt
derive_forcing MultipleChoice

derive_forcing_law Hp.multipleChoice as Hp.forcing.multipleChoice

derive_forcing_law Hp.realChoice as Hp.forcing.realChoice
derive_forcing_law MultipleChoice.realChoice as MultipleChoice.forcing.realChoice
derive_forcing_law MultipleChoice.choice as MultipleChoice.forcing.choice
derive_forcing_law MultipleChoice.choice_of_hulls as MultipleChoice.forcing.choice_of_hulls
derive_forcing_law Hp.choice as Hp.forcing.choice

end TopologyByExample.Forcing.MembershipModel.Topology
