/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Tree
public import TopologyByExample.Spaces.SeifertOrder.EdgeRelations
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Checking the edge-path presentation

Each triangle gives a relation and the spanning tree gives the remaining relations.

The original tables and proofs were prepared by Codex (OpenAI's AI model)
working under the direction of David R. MacIver and reorganized by the same
system under his direction.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert Pi1Cert

set_option maxRecDepth 20000

theorem cellsEdge_eq : edgePres cellsCode cellsTree = cellsEdge := by
  rw [edgePres_eq_edgePresT cellsPairs_eq cellsIndex_check cellsTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

end TopologyByExample.FinitePoset.SmallOrders.Seifert
