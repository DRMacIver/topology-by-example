/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.StarSearch

/-!
# Dual connectivity tests at the first maximal orbit

Dual adjacency is tested for every incident pair in this range.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologyByExample.FinitePoset.Dual.PairCheck

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

set_option maxRecDepth 10000 in
theorem seventy_stars : (List.range' 70 5).all searchAt = true := by decide +kernel

end TopologyByExample.FinitePoset.SmallOrders.Seifert
