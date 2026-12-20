/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PytkeevFan
public import TopologyByExample.Theorems.CompactProbePytkeev

/-!
# Countable fan tightness in compactly generated spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FanTightness

/-- Finite selections in a compactly generated space can be thinned to singletons. -/
theorem strong_of_compactlyGenerated {X : Type*} [TopologicalSpace X]
    [CompactlyGeneratedSpace X] (h : FanTightness .fin X) : FanTightness .one X := by
  have := h.countablyTight
  exact strong_of_families (fun _ _ hx hn ↦ PytkeevSpace.of_probe_closure hx hn) h

end TopologyByExample.FanTightness
