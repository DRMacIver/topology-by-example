/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces

/-!
# The countable dense homogeneous metrizable λ-set is not a Baire space

Every countable subset of the space is a `Gδ` set, and some countable dense set has a countable
dense complement in a countable set. This gives two disjoint dense `Gδ` sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemLiteratureSpaces

/-- `FitzpatrickZhouCdhNonPolishMetric` is not a Baire space. -/
theorem fitzpatrickZhou_not_baireSpace : ¬ BaireSpace FitzpatrickZhouCdhNonPolishMetric := by
  intro _
  have := TbeOp1778.uncountable_carrier
  obtain ⟨D, hd, hD⟩ := exists_countable_dense TbeOp1778.Carrier
  obtain ⟨H, hH, _, _, hdense⟩ := TbeOp1778.exists_saturated hd
  obtain ⟨x, hx, _, hnot⟩ := (hD.inter_of_Gδ (TbeOp1778.isGdelta_countable hd)
    (TbeOp1778.isGdelta_countable (hH.mono sdiff_subset)) hdense).nonempty
  exact hnot hx

end TopologyByExample.OpenProblemLiteratureSpaces
