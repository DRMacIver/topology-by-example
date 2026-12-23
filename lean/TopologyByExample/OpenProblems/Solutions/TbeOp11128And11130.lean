/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.KleinBottle
import TopologyByExample.Spaces.SierpinskiTailAttachment

/-!
# Solution wrapper for `TBE-OP-11128` and `TBE-OP-11130`

The Sierpiński tail attachment construction and property transfers live in
`TopologyByExample.Spaces.SierpinskiTailAttachment`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.SierpinskiTailAttachment
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130

/-- Resolution of `TBE-OP-11128`: attaching a 2-point Sierpiński tail to the Klein bottle yields a
path-connected, non-arc-connected space with non-abelian fundamental group. -/
theorem curated100Frontier11128 : Curated100Frontier11128 := by
  obtain ⟨y₀⟩ : Nonempty KleinBottle := inferInstance
  exact ⟨Tail KleinBottle y₀, inferInstance, pathPreconnectedSpace y₀,
    not_abelianFundamentalGroupSpace y₀ KleinBottle.not_abelianFundamentalGroupSpace,
    not_arcConnectedSpace y₀⟩

/-- Resolution of `TBE-OP-11130`: attaching a 2-point Sierpiński tail to `ℝP³` yields a
path-connected, non-arc-connected space whose fundamental group is not torsion-free. -/
theorem curated100Frontier11130 : Curated100Frontier11130 := by
  have _ : PathConnectedSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_pathConnectedSpace
  obtain ⟨y₀⟩ : Nonempty RealProjectiveThreeSpace := inferInstance
  exact ⟨Tail RealProjectiveThreeSpace y₀, inferInstance, pathPreconnectedSpace y₀,
    not_arcConnectedSpace y₀,
    not_torsionFreeFundamentalGroupSpace y₀
      CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130
