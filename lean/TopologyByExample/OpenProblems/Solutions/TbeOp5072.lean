/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.TbeOp5666

/-!
# TBE-OP-5072: a T₁ non-Hausdorff, non-bihomogeneous space, non-abelian homeomorphisms

We prove the homeomorphism-groups frontier row
`FrontierMined.HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B`.
The witness is the modified Fort space on `ℝ`. Its homeomorphism group is not abelian
(`TbeOp5666.disproved`). It is $T_1$ and not Hausdorff: any two open sets containing the two new
points meet (library facts). It is not bihomogeneous: a bihomogeneous space is homogeneous, and a
homogeneous scattered space is discrete (library theorems), while the modified Fort space is
scattered and not extremally disconnected, hence not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5072

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5072 holds, witnessed by the modified Fort space on `ℝ`. -/
theorem proved :
    HomeomorphismGroupsRowMUA4x059NotAbelianHomeomorphismGroupAndNotBihomogenHBE116B := by
  refine ⟨ModifiedFort ℝ, inferInstance, TbeOp5666.disproved, fun _ ↦ ?_, inferInstance,
    inferInstance, fun _ ↦ ?_⟩
  · have : HomogeneousSpace (ModifiedFort ℝ) := PolishSpaces.bihomogeneous_homogeneous
    have : DiscreteTopology (ModifiedFort ℝ) := PolishSpaces.homogeneous_scattered_discrete
    exact ModifiedFort.not_extremallyDisconnected (X := ℝ) inferInstance
  · obtain ⟨U, V, hU, hV, h0, h1, hUV⟩ :=
      t2_separation (fun h ↦ Bool.false_ne_true
        ((ModifiedFort.infty_inj (X := ℝ) (b := false) (c := true)).1 h))
    exact Set.disjoint_iff.1 hUV (ModifiedFort.nonempty_inter_of_infty_mem hU hV h0 h1).some_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp5072
