/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Theorems.Metacompactness

/-!
# The Khalimsky topology on `ω₁` is not paracompact

`TopologyByExample.KhalimskyOmegaOneOpen` is countably compact and not Lindelöf; a
paracompact space is metacompact, and a metacompact countably compact space is compact, so
the space is not paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.KhalimskyOmegaOneOpen

/-- The Khalimsky topology on `ω₁` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace KhalimskyOmegaOneOpen := by
  intro _
  have := KhalimskyOmegaOneOpen.countablyCompactSpace
  have := compactSpace_of_metacompactSpace_of_countablyCompactSpace (X := KhalimskyOmegaOneOpen)
  exact KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

end TopologyByExample.KhalimskyOmegaOneOpen
