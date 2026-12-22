/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionRecursion
public import TopologyByExample.Spaces.CompactSelectionGame
public import TopologyByExample.Spaces.CompactSelectionGaps

/-!
# A compactly coherent space with single selections and no groupable ω-subcovers

Under diamond the labelled ladder space has the single-selection property for
compact covers. It has an open ω-cover with no groupable subcover, so the second
player has no winning strategy in the ordinary Menger game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics CoverGames SelectionPrinciples

/-- The labelled ladder space supplied by diamond. -/
abbrev Space (h : Diamond) := Point (exists_system h).choose

variable (h : Diamond)

/-- Compact subspaces detect closedness. -/
theorem compactlyCoherentSpace : CompactlyCoherentSpace (Space h) := inferInstance

/-- One member can be selected from each compact cover. -/
theorem kRothberger_of_diamond : Wins .compact .one .sequence (Space h) :=
  kRothberger (exists_system h).choose_spec.2.2.1

/-- Finite selections from compact covers suffice. -/
theorem kMenger_of_diamond : Wins .compact .fin .sequence (Space h) :=
  (kRothberger_of_diamond h).finite

/-- The coordinate ω-cover has no groupable subcover. -/
theorem not_groupable_of_diamond : ¬OmegaChooseGroupable (Space h) :=
  not_groupable (exists_system h).choose_spec.1 (exists_system h).choose_spec.2.1

/-- The second player cannot win the ordinary Menger game by a strategy. -/
theorem not_strategic_of_diamond : ¬Wins .point .fin .history (Space h) :=
  not_strategic (exists_system h).choose_spec.1 (exists_system h).choose_spec.2.1

end TopologyByExample.LabelledLadders
