/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# TBE-OP-5161: completely normal, connected, not LPC, separable, not Lindelöf

We prove the row using `RightOrderOmegaOneTail BernsteinPlane.carrier`. The Bernstein plane
`BernsteinPlane.carrier` is a nonempty separable metrizable (hence completely normal) connected
space that is totally path disconnected and nontrivial, hence not locally path connected.
Attaching a right-order `ω₁` tail preserves complete normality, connectedness, separability, and
failure of local path connectedness, while destroying the Lindelöf property. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5161

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5161 holds: `RightOrderOmegaOneTail BernsteinPlane.carrier` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x014CompletelyNormalAndConnectedAndNotLocallyPathCoH5F00C1 := by
  have hne : Nonempty BernsteinPlane.carrier :=
    let ⟨p, hp⟩ := BernsteinPlane.isConnected_carrier.nonempty
    ⟨⟨p, hp⟩⟩
  have hnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have : PreconnectedSpace BernsteinPlane.carrier :=
      isPreconnected_iff_preconnectedSpace.1 BernsteinPlane.isPreconnected_carrier
    have hpc : PathPreconnectedSpace BernsteinPlane.carrier :=
      pathPreconnectedSpace_of_locallyPathConnectedSpace
    have htot : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
      BernsteinPlane.totally_path_disconnected
    obtain ⟨p, hp, hp1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | q.1 < 0} (isOpen_lt continuous_fst continuous_const) ⟨(-1, 0), by norm_num⟩
    obtain ⟨q, hq, hq1⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | 0 < q.1} (isOpen_lt continuous_const continuous_fst) ⟨(1, 0), by norm_num⟩
    have heq : (⟨p, hp1⟩ : BernsteinPlane.carrier) = ⟨q, hq1⟩ :=
      htot.eq_of_joined _ _ (hpc.joined _ _)
    have hpq : p.1 = q.1 := congrArg (fun x : BernsteinPlane.carrier ↦ x.val.1) heq
    have hp' : p.1 < 0 := hp
    have hq' : 0 < q.1 := hq
    linarith
  refine ⟨RightOrderOmegaOneTail BernsteinPlane.carrier, inferInstance,
    inferInstance, inferInstance,
    RightOrderOmegaOneTail.not_lindelofSpace,
    fun h ↦ hnotLPC (RightOrderOmegaOneTail.locallyPathConnectedSpace_iff.1 h),
    rot_separableSpace_of_nonempty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5161
