/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alternatives
public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.Internal.Language.Alternatives

/-!
# Uniformity of the three alternatives

The quantifiers on partitions and on the convergent sequence both range
over sets in the same transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

derive_zf AdherentImage
derive_zf BetaSequence
derive_zf CountablePiCharacter
derive_zf NontrivialSequence

interpret_membership I from MembershipModel.Topology.I using Language.i_iff

end TopologyByExample.Forcing.Internal
