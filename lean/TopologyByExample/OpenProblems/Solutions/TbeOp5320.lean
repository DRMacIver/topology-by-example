/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.ContinuumCube

/-!
# TBE-OP-5320: Conn., count. cmp, not Lind., LC, not LPC, normal, sep., not seq. cmp, not T₀

Proves
`FrontierMined.OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058`
using `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5320

/-- `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay` realizes TBE-OP-5320. -/
theorem proved :
    OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058 := by
  have : Countable (CofiniteTopology ℕ) := CofiniteNat.countable
  have : LocallyConnectedSpace (CofiniteTopology ℕ) := CofiniteNat.locallyConnectedSpace
  have hNotLPC_cof : ¬LocallyPathConnectedSpace (CofiniteTopology ℕ) :=
    cofiniteNat_not_locallyPathConnectedSpace
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have := ContinuumCube.not_seqCompactSpace
  have : PreconnectedSpace (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) :=
    by sweep30WedgeTac
  have : CountablyCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : LocallyConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotLPC : ¬LocallyPathConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : NormalSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotSeq : ¬SeqCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  obtain ⟨x₀, hx₀⟩ := HasClosedPoint.exists_isClosed
    (X := ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let Y := PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
    x₀ LeftRay
  have : PreconnectedSpace Y := PointedTail.preconnectedSpace
  have : CountablyCompactSpace Y := PointedTail.countablyCompactSpace
  have hnotLindY : ¬LindelofSpace Y := PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  have : LocallyConnectedSpace Y := PointedTail.locallyConnectedSpace
  have hnotLPCY : ¬LocallyPathConnectedSpace Y := PointedTail.not_locallyPathConnectedSpace hnotLPC
  have : NormalSpace Y := PointedTail.normalSpace hx₀
  have : TopologicalSpace.SeparableSpace Y := PointedTail.separableSpace
  have hnotSeqY : ¬SeqCompactSpace Y := PointedTail.not_seqCompactSpace hnotSeq
  refine ⟨PointBlowUp Y (PointedTail.inl x₀), inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointBlowUp.preconnectedSpace_iff.2 inferInstance
  · exact PointBlowUp.countablyCompactSpace_iff.2 inferInstance
  · exact fun h ↦ hnotLindY (PointBlowUp.lindelofSpace_iff.1 h)
  · exact PointBlowUp.locallyConnectedSpace_iff.2 inferInstance
  · exact fun h ↦ hnotLPCY (PointBlowUp.locallyPathConnectedSpace_iff.1 h)
  · exact PointBlowUp.normalSpace_iff.2 inferInstance
  · exact PointBlowUp.separableSpace_iff.2 inferInstance
  · exact fun h ↦ hnotSeqY (PointBlowUp.seqCompactSpace_iff.1 h)
  · exact PointBlowUp.not_t0Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5320
