/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alpha
public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.Internal.Language.Alpha

/-!
# Uniformity of the α-properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

derive_zf ConvergingSet
derive_zf AlphaOne unfolding Amalgamates
derive_zf AlphaTwo unfolding Amalgamates

interpret_membership Al from MembershipModel.Topology.Al using Language.al_iff

end TopologyByExample.Forcing.Internal
