/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerDensity
public import TopologyByExample.Spaces.SplitPowerStudy

/-!
# The density of a split Cantor power

The countable dense set in the factor suffices at every
infinite cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal Cardinals SplitPower OpenProblems.Solutions.TbeOp0149

theorem split_density (A : SplitSet) (I : Type) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    density (I → A.Point) ≤ κ ↔ #I ≤ 2 ^ κ := by
  have := A.nontrivial
  exact density_iff hk ((density_eq_aleph0_iff.mpr (separableSpace A.oscillates)).trans_le hk)

end TopologyByExample.MartinPower
