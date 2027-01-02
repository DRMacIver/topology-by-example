/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Internal.SeparationFormula
public import TopologyByExample.Forcing.Internal.Language.Paracompact

/-!
# Uniformity of the Corson compactum assertion

Uniformity uses indexed covers and the topology of a subspace as a term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

derive_zf IndexedCover
derive_zf LocallyFiniteFamily
derive_zf Paracompact
derive_zf HereditarilyParacompact
derive_zf CorsonFamily
derive_zf HasCorsonFamily

interpret_membership Hp from MembershipModel.Topology.Hp using Language.hp_iff

end TopologyByExample.Forcing.Internal
