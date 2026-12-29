/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Properties
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Forcing.LabelCovers.Compact
import TopologyByExample.Forcing.LabelCovers.Perfect

/-!
# Free sets give perfect normality, while covering labels refute separability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

open Forcing.LabelCovers

/-- The free sets rule out right-separated sequences in compact hereditarily separable spaces. -/
theorem K_of_freeBlocks (h : FreeBlocksIn (Set.univ : Set ZFSet.{0})) : K :=
  fun _ _ _ _ _ ↦ h.perfect

/-- The covering algebra gives a perfectly normal compactum with a nonseparable closed subset. -/
theorem not_L_of_labels (h : LabelsIn (Set.univ : Set ZFSet.{0})) : ¬L :=
  h.not_forall_separable

end TopologyByExample.UniverseProperty
