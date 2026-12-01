/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Spaces.LambdaPseudocompact

/-!
# The countable paracompactness obstruction for Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- Λ is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_countablyCompactSpace
    countablyCompactSpace_of_pseudocompact_of_countablyParacompact

end TopologyByExample.GillmanJerisonLambda
