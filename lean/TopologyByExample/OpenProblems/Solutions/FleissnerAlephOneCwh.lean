/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

/-!
# Fleissner's theorem: normal first-countable spaces are `ℵ₁`-collectionwise Hausdorff under `♢`
for stationary systems

Under Fleissner's `♢` for stationary systems, in a normal, `T₁`, first-countable space every closed
discrete set of size at most `ℵ₁` is separated by pairwise disjoint open sets
(`CompactHausdorff.diamondStat_normal_t1_firstCountable_aleph_one_separated`). This proves the
statement of TBE-OP-3688 in a model of that principle, certified by
`TopologyByExample.Forcing.diamondForStationarySystemsIndependentOfZFC`. Together with the Niemytzki
plane over a `Q`-set of size `ℵ₁` (`NiemytzkiQSet.not_op3688`), the statement is independent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FleissnerAlephOneCwh

open TopologyByExample.OrdinalCombinatorics

/-- TBE-OP-3688: under `♢` for stationary systems, normal first-countable `T₁` spaces are
`ℵ₁`-collectionwise Hausdorff. -/
theorem op3688 (h : DiamondForStationarySystems) :
    Opit1SetTheoretic.WatsonDiamondAllStationaryNormalFcAlephOneCwh := by
  intro X _ _ _ _ D hDc hDd hD
  exact CompactHausdorff.diamondStat_normal_t1_firstCountable_aleph_one_separated h hDc hDd hD

end TopologyByExample.OpenProblems.Solutions.FleissnerAlephOneCwh
