/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Theorems.Metacompactness

/-!
# The Khalimsky topology on `ω₁` is not metacompact

The Khalimsky topology on `ω₁` is locally relatively compact, strongly connected and countably
compact, but not Lindelöf. A metacompact countably compact space is compact, hence Lindelöf, so
this space is not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample


/-- The Khalimsky topology on `ω₁` is not metacompact: it is countably compact but not
Lindelöf. -/
theorem not_metacompactSpace_khalimskyOmegaOneOpen : ¬ MetacompactSpace KhalimskyOmegaOneOpen := by
  intro h
  have := KhalimskyOmegaOneOpen.countablyCompactSpace
  have : CompactSpace KhalimskyOmegaOneOpen :=
    compactSpace_of_metacompactSpace_of_countablyCompactSpace
  exact KhalimskyOmegaOneOpen.not_lindelofSpace inferInstance

end TopologyByExample
