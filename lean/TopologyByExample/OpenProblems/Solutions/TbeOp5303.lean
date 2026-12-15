/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness

/-!
# TBE-OP-5303: a conn, Lindelöf, LC, non-PC, non-sep, non-σ-compact, T₂, non-Urysohn space

We prove the row using `ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace)
CompactUncountableStar`. All three summands are Hausdorff, connected, locally connected, and
Lindelöf; `ℕ → ℝ` is not σ-compact, `KirchSpace` is neither path connected nor Urysohn (`T₂.₅`),
and `CompactUncountableStar` fails CCC (hence is not separable). A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5303

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5303 holds: the wedge of `ℕ → ℝ`, `KirchSpace`, and `CompactUncountableStar` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA8x185T2AndNotUrysohnAndConnectedAndNotPathConnectedAH472BC8 := by
  have : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space
  have hLCReal : LocallyConnectedSpace (ℕ → ℝ) :=
    locallyConnectedSpace_pi_nat_iff.2 ⟨inferInstance, inferInstance⟩
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have : HasClosedPoint KirchSpace := hasClosedPoint_of_t1Space
  have := KirchSpace.not_t25Space
  have hNotPC : ¬PathPreconnectedSpace KirchSpace := fun _ ↦ by
    have : TotallyPathDisconnectedSpace KirchSpace := TotallyPathDisconnectedSpace.of_countable
    have : Subsingleton KirchSpace := TotallyPathDisconnectedSpace.subsingleton
    exact KirchSpace.not_t25Space inferInstance
  have := CompactUncountableStar.compactSpace
  have := CompactUncountableStar.t2Space
  have := CompactUncountableStar.injectivelyPathConnectedSpace
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have : HasClosedPoint CompactUncountableStar := hasClosedPoint_of_t1Space
  refine ⟨ClosedPointWedge (ClosedPointWedge (ℕ → ℝ) KirchSpace) CompactUncountableStar,
    inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5303
