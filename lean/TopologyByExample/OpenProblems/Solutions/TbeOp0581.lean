/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Main
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# TBE-OP-0581: a countably compact homogeneous space with non-countably-compact square in ZFC

Comfort's Question 1B.4(a) asks whether there is, in ZFC, a countably compact homogeneous Tychonoff
space `X` such that `X × X` is not countably compact. The answer is yes: take `X` to be a
Hausdorff countably compact topological group whose square is not countably compact
(`TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq`; see
`TopologyByExample.OpenProblems.Solutions.TbeOp0051` for the sources). A Hausdorff topological
group is Tychonoff, since its topology comes from a uniformity, and it is homogeneous, since
translations are homeomorphisms. The ZFC existence of such a group is recorded by A. H. Tomita
(Topology Appl. 259 (2019) 347–364, arXiv:1909.03357, Example 22), from the group of Hrušák, van
Mill, Ramos-García and Shelah; the group used here is obtained by a different route, which depends
on a formalized construction from an unrefereed preprint (see `TbeOp0051`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0581

open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-- There is a countably compact homogeneous Tychonoff space whose square is not countably
compact. -/
theorem proved : ComfortCountablyCompactHomogeneousNonCCSquareZfc := by
  obtain ⟨G, _, _, _, _, hcc, hsq⟩ :=
    TopologyByExample.Tomita.exists_countablyCompact_group_not_countablyCompact_sq
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace
      ⟨IsTopologicalAddGroup.rightUniformSpace G, TopologicalSpace.ext rfl⟩
  refine ⟨G, inferInstance, ⟨⟩, fun x y => ⟨Homeomorph.addRight (y - x), by simp⟩, hcc, hsq⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0581
