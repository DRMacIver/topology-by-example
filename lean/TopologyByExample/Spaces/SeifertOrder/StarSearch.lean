/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Search
public import TopologyByExample.Spaces.SeifertOrder.Codes

/-!
# Search in all lower intervals of a fixed vertex

Split the connectivity computation at the outer loop over upper vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.FinitePoset.Dual.LinkCheck TopologyByExample.FinitePoset.Dual.PairCheck

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

/-- Connectivity tests for all vertex and edge stars with upper endpoint j. -/
def searchAt (j : ℕ) : Bool :=
  (List.range (j + 1)).all fun i ↦
    !(sphere.row j).testBit i || match starList sphere i j with
      | [] => true
      | a :: rest => visit 60 [a] rest

end TopologyByExample.FinitePoset.SmallOrders.Seifert
