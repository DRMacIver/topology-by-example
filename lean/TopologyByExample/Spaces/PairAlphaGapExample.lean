/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaGapFilter
public import TopologyByExample.Theorems.GapFilterScale

/-!
# An anticompact ω-Menger space without groupable ω-subcovers

Apply the countable-deletion construction to a Menger filter with prescribed gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GapFilter.FiniteChoice

open CoverGames SelectionPrinciples

/-- A countable-deletion space of filter members with finite selections. -/
abbrev Example := Space exists_menger_filter_zfc.choose

/-- Every compact subset is finite. -/
theorem anticompactSpace : AnticompactSpace Example :=
  anticompact _

/-- The finite selections provided by the filter give ω-Menger selections. -/
theorem menger : Wins .omega .fin .sequence Example :=
  omegaMenger exists_menger_filter_zfc.choose_spec.2.2

/-- Its coordinate cover cannot be grouped. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable Example :=
  not_groupable exists_menger_filter_zfc.choose_spec.1 exists_menger_filter_zfc.choose_spec.2.1

end TopologyByExample.GapFilter.FiniteChoice
