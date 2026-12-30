/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SectionSumCantor
public import TopologyByExample.Theorems.SectionSum.Dimension
public import TopologyByExample.Theorems.SectionSum.Fan
public import TopologyByExample.Theorems.CompactAlpha
import all TopologyByExample.Spaces.SectionSumCantor

/-!
# Tightness and dimension of the marked Cantor sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum.CantorRows

noncomputable section

theorem alpha : Alpha.Space .one X := by
  have : Alpha.Space .one (ℕ × Row) := Alpha.firstCountable
  exact Alpha.one_of_compact_tests equiv
    (fun _ hk ↦ continuousOn_val hyperfilter_le_cofinite hk.isCountablyCompact)
    (fun _ _ ↦ continuous_put.continuousOn)

theorem dimension : CountableDimensionalSpace X := by
  have : ZeroDimensionalSpace Row :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact countable_dimension hyperfilter_le_cofinite

theorem no_fan : ¬FanTightness .fin X :=
  not_fan hyperfilter_le_cofinite (fun i ↦ crowded (point i))

end

end TopologyByExample.SectionSum.CantorRows
