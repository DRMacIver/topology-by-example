/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DoubleOriginPlaneArcs

/-!
# TBE-OP-5271: a non-1st-ctbl, Lindelöf, LPC, non-σ-compact, T₂, non-Urysohn space

We prove the row using `(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane`. All three summands are
Hausdorff, Lindelöf, and locally path connected; `ℕ → ℝ` is not σ-compact, `ContinuumCube` is not
first countable (being compact and not sequentially compact), and `DoubleOriginPlane` is not
Urysohn (`T₂.₅`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5271

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5271 holds: `(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x149T2AndNotUrysohnAndLocallyPathConnectedAndNotFirH2894D5 := by
  have hLPCReal : LocallyPathConnectedSpace (ℕ → ℝ) :=
    locallyPathConnectedSpace_pi_nat_iff.2 ⟨inferInstance, inferInstance⟩
  have hNotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun h ↦
    RealLine.not_compactSpace (sigmaCompactSpace_pi_nat_iff.1 h)
  have := ContinuumCube.compactSpace
  have := ContinuumCube.t2Space
  have := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have hNotFC : ¬FirstCountableTopology ContinuumCube := fun _ ↦
    ContinuumCube.not_seqCompactSpace inferInstance
  have := DoubleOriginPlane.t2Space
  have := DoubleOriginPlane.secondCountableTopology
  have := DoubleOriginPlane.locallyInjectivelyPathConnectedSpace
  have := DoubleOriginPlane.not_t25Space
  refine ⟨(ℕ → ℝ) ⊕ ContinuumCube ⊕ DoubleOriginPlane, inferInstance, ?_⟩
  sweep30SumTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5271
