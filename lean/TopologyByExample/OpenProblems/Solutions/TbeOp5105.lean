/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.IndecomposableHomogeneity
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Theorems.Composants
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# TBE-OP-5105: a homogeneous $T_0$ space with HFPP that is not strongly locally homogeneous

We prove
`FrontierMined.HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42`.
The witness is the pseudo-arc `PseudoArcConstruction.Space`:

* It has the fixed-point property (`PolishSpaces.pseudoArc_fixedPointProperty`), hence the
  homeomorphism fixed-point property (`HomeoGroups.fixedPointProperty_hfpp`).
* It is homogeneous by Bing's theorem (`PolishSpaces.pseudoArc_homogeneous`).
* It is not strongly locally homogeneous: in any nondegenerate indecomposable continuum, every
  composant is dense yet proper, so any proper open neighbourhood `U` of `x` avoiding a point `y`
  outside `composant x` meets `composant y`; a homeomorphism supported in `U` fixes `y` and hence
  preserves `composant y`, so it cannot map a point of `U ∩ composant y` to `x`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5105

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5105 holds: the pseudo-arc is a homogeneous $T_0$ space with the homeomorphism
fixed-point property that is not strongly locally homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x092HomogeneousAndHomeomorphismFixedPointProperH24AD42 := by
  let P := PseudoArcConstruction.Space
  have : FixedPointProperty P := PolishSpaces.pseudoArc_fixedPointProperty
  have : HomogeneousSpace P := PolishSpaces.pseudoArc_homogeneous
  have : IndecomposableSpace P := PolishSpaces.pseudoArc_indecomposable
  exact ⟨P, inferInstance, HomeoGroups.fixedPointProperty_hfpp, inferInstance,
    not_slh_of_indecomposable this, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5105
