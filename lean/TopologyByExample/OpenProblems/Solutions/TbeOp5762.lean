/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.SwingleProfiles

/-!
# TBE-OP-5762: Global Swingle expansion with an Arens square summand is not countably compact

`SwingleArensGlobal` maps continuously and bijectively onto
`RadialGraph Swingle.basePoint (NaturalsContinuumPower ⊕ ArensSquare)` via
`DenseFilterExpansion.Data.continuous_forget`. If `SwingleArensGlobal` were countably compact,
then the `RadialGraph` space would be countably compact, hence its closed subspace
`NaturalsContinuumPower ⊕ ArensSquare` (`RadialGraph.isClosedEmbedding_fibre`), its closed
subspace `NaturalsContinuumPower`, and its continuous surjective projection onto the discrete
natural numbers `ℕ` would all be countably compact, a contradiction. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5762

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5762: `SwingleArensGlobal` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchSwingleArensGlobalHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace SwingleArensGlobal := h
  have : TopologicalSpace.SeparableSpace NaturalsContinuumPower :=
    NaturalsContinuumPower.separableSpace
  let D := NaturalsContinuumPower ⊕ ArensSquare
  let d := Swingle.graphData D
  have hcc_rg : CountablyCompactSpace (RadialGraph Swingle.basePoint D) := by
    refine ⟨?_⟩
    rw [← (d.forget univ).surjective.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (d.continuous_forget univ)
  have hcc_D : CountablyCompactSpace D :=
    countablyCompactSpace_of_isClosedEmbedding
      (RadialGraph.isClosedEmbedding_fibre (p := Swingle.basePoint) (D := D))
  have hcc_pow : CountablyCompactSpace NaturalsContinuumPower :=
    countablyCompactSpace_of_isClosedEmbedding
      (IsClosedEmbedding.inl (X := NaturalsContinuumPower) (Y := ArensSquare))
  have hcc_nat : CountablyCompactSpace ℕ := by
    refine ⟨?_⟩
    let ev : NaturalsContinuumPower → ℕ := fun f ↦ f 0
    have hev_cont : Continuous ev := continuous_apply 0
    have hev_surj : Function.Surjective ev := fun n ↦ ⟨fun _ ↦ n, rfl⟩
    rw [← hev_surj.range_eq, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image hev_cont
  have hfin : (univ : Set ℕ).Finite := finite_of_forall_isClosed fun _ _ ↦ isClosed_discrete _
  exact Set.infinite_univ hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5762
