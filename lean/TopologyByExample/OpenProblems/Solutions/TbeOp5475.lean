/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
public import TopologyByExample.Spaces.RigidCompactCombAttachment

/-!
# TBE-OP-5475: rigid, countable-dimensional, not finite-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional`
using `RigidAttachment (BouquetOfCubes × unitInterval) d`, where `d` is a dense injection into
`BouquetOfCubes × I`. The base `BouquetOfCubes × I` is a compact connected countable-dimensional
Polish space that is not finite-dimensional and has no cut points; attaching a countable dense
family of dendrites yields a rigid, countable-dimensional, infinite-dimensional Polish space.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5475

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
open TopologyByExample.Spaces.RigidCompactCombAttachment
open TopologicalSpace

/-- TBE-OP-5475: a rigid attachment over `BouquetOfCubes × I` is a rigid, countable-dimensional,
infinite-dimensional Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x124RigidAndNotFiniteDimensionalAndCountableDimensional := by
  have _ : CompactSpace BouquetOfCubes := BouquetOfCubes.compactSpace
  have _ : PolishSpace BouquetOfCubes := BouquetOfCubes.polishSpace
  have _ : PreconnectedSpace BouquetOfCubes := BouquetOfCubes.preconnectedSpace
  have _ : CountableDimensionalSpace BouquetOfCubes := BouquetOfCubes.countableDimensionalSpace
  have _ : Nontrivial BouquetOfCubes := by
    let e := BouquetOfCubes.isClosedEmbedding_blockEmbed 0
    exact ⟨⟨BouquetOfCubes.blockEmbed 0 (fun _ ↦ 0), BouquetOfCubes.blockEmbed 0 (fun _ ↦ 1),
      fun h ↦ by
        have := congrFun (e.injective h) 0
        exact zero_ne_one this⟩⟩
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (BouquetOfCubes × unitInterval) := prod_countableDimensional
  have _ : Infinite (BouquetOfCubes × unitInterval) := by
    have _ : Infinite unitInterval := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
    exact Infinite.of_injective
      (fun t : unitInterval ↦ (BouquetOfCubes.blockEmbed 0 (fun _ ↦ 0), t))
      (fun _ _ h ↦ congrArg Prod.snd h)
  obtain ⟨d, hd_inj, hd_dense⟩ := exists_dense_injection (X := BouquetOfCubes × unitInterval)
  have _ : PolishSpace (RigidAttachment (BouquetOfCubes × unitInterval) d) :=
    RigidAttachment.polishSpace
  exact ⟨RigidAttachment (BouquetOfCubes × unitInterval) d, inferInstance, inferInstance,
    rigidAttachment_countableDimensional,
    rigidAttachment_not_finiteDimensional
      (prod_not_finiteDimensional_of_left BouquetOfCubes.not_finiteDimensionalSpace),
    RigidAttachment.rigidSpace preconnected_punctured_product hd_inj hd_dense,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5475
