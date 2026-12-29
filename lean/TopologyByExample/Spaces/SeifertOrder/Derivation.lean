/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.DerivationWords
public import TopologyByExample.Spaces.SeifertOrder.DerivationFactors
public import TopologyByExample.Spaces.SeifertOrder.EdgeRelations
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Checking the derived relations

Each listed word is a product of conjugates of previous words.

The original tables and proofs were prepared by Codex (OpenAI's AI model)
working under the direction of David R. MacIver and reorganized by the same
system under his direction.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert Pi1Cert

set_option maxRecDepth 20000

/-- A derivation over the edge presentation. -/
def cellsDeriv : Derivation := ⟨cellsWords, cellsFactors⟩

theorem cellsDeriv_check : cellsDeriv.check cellsEdge = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
