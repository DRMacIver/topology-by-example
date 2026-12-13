/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# TBE-OP-5491: non-compact, finite-dimensional, path-connected, not locally connected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C`
using `ClosedPointWedge ℝ CombSpace`. Both summands are path-connected, finite-dimensional Polish
spaces; `ℝ` is non-compact and `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5491

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem wedge_not_compact_left {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y] (h : ¬CompactSpace X) :
    ¬CompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have _ : CompactSpace (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint hX)
      (ClosedPointWedge.canonicalBasepoint hY)) := e.compactSpace
  have hemb := WedgeAt.isClosedEmbedding_inl (X := X) (Y := Y)
    (x₀ := ClosedPointWedge.canonicalBasepoint hX)
    (ClosedPointWedge.isClosed_canonicalBasepoint hY)
  have hkc : IsCompact (Set.univ : Set X) := by
    have := hemb.isCompact_preimage isCompact_univ
    simpa using this
  exact h (isCompact_univ_iff.1 hkc)

/-- TBE-OP-5491: `ClosedPointWedge ℝ CombSpace` is a non-compact, finite-dimensional,
path-connected, not locally connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C :=
  by
  have _ : HasClosedPoint ℝ := ⟨⟨0, isClosed_singleton⟩⟩
  have _ : HasClosedPoint CombSpace := ⟨⟨CombSpace.origin, isClosed_singleton⟩⟩
  have _ : FiniteDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    have _ : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
    dimAtMostOne_finiteDimensional
  have _ : FiniteDimensionalSpace (ℝ × ℝ) := plane_finiteDimensional
  have _ : FiniteDimensionalSpace CombSpace :=
    finiteDimensional_of_isClosedEmbedding CombSpace.isClosed_comb.isClosedEmbedding_subtypeVal
  have _ : PathPreconnectedSpace ℝ := ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  have _ : PathPreconnectedSpace CombSpace := ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  exact ⟨ClosedPointWedge ℝ CombSpace, inferInstance,
    wedge_not_compact_left not_compact_real,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_finiteDimensional_iff.2 ⟨inferInstance, inferInstance⟩,
    fun hl ↦ CombSpace.not_locallyConnectedSpace
      (ClosedPointWedge.locallyConnectedSpace_iff.1 hl).2,
    ClosedPointWedge.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5491
