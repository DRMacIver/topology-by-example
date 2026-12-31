/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.LinkData

/-!
# Incidence checks at the thirty elements of rank one

The two elimination orders give local primitives at these vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologyByExample.FinitePoset.Dual.LinkCheck

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

set_option maxRecDepth 10000 in
theorem edge_links : (List.range' 10 30).all checkLink = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
