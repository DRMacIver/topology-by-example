/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedTUVWXYZ

/-!
# TBE-OP-5786: the Tychonoff cube of weight $2^{\mathfrak c}$ is locally path connected

We prove `FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected`. The cube
`[0, 1]^{2^𝔠}` is a product of copies of the unit interval, each of which is path connected and
locally path connected (it is a convex subset of `ℝ`). A product of path connected, locally path
connected spaces is locally path connected: a basic open box restricts only finitely many
coordinates, and the path components of the restricted factors give a path connected box inside
it. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5786

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5786 holds: the Tychonoff cube `[0, 1]^{2^𝔠}` is locally path connected. -/
theorem proved : FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected := by
  unfold FrontierMined.PartialMatchTychonoffCubeTwoToCHasLocallyPathConnected
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  exact Pi.locallyPathConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5786
