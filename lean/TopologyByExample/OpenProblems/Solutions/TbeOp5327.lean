/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# TBE-OP-5327: a non-T₀, non-cmp, non-T₅, conn, 1st-ctbl, Lindelöf, LPC, normal, non-sep, WLC space

We prove the row using `PointBlowUp` of `ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
(OpenExtension (WithDiscreteTopology ℝ))`. The three wedge summands are normal, connected, locally
path connected, first countable, Lindelöf, and weakly locally compact; `ℝ` is not compact,
`Helly.Space` is not completely normal, `OpenExtension (WithDiscreteTopology ℝ)` is not separable,
and `PointBlowUp` destroys `T₀` while preserving and reflecting the other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5327

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5327 holds: a point blow-up of the wedge of `ℝ`, `Helly.Space`, and
`OpenExtension (WithDiscreteTopology ℝ)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA10x213NotT0AndNormalAndNotCompletelyNormalAndConnectHA6BC03 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have := RealLine.not_compactSpace
  have : HasClosedPoint Helly.Space := hasClosedPoint_of_t1Space
  have := Helly.injectivelyPathConnectedSpace
  have := Helly.locallyInjectivelyPathConnectedSpace
  have := Helly.not_completelyNormalSpace
  have hNotSep : ¬TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) := fun h ↦ by
    obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
    have hDu : D = Set.univ := by
      rw [← hDd.closure_eq, (isClosed_discrete (s := D)).closure_eq]
    exact DiscreteReals.not_countable (Set.countable_univ_iff.1 (hDu ▸ hDc))
  have : Nonempty (ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
      (OpenExtension (WithDiscreteTopology ℝ))) := nonempty_of_hasClosedPoint
  refine ⟨PointBlowUp (ClosedPointWedge (ClosedPointWedge ℝ Helly.Space)
      (OpenExtension (WithDiscreteTopology ℝ))) (Classical.arbitrary _), inferInstance, ?_⟩
  repeat' apply And.intro
  all_goals first | exact PointBlowUp.not_t0Space | sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5327
