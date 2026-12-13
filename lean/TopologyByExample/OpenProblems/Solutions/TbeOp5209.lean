/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.OrderTopology

/-!
# TBE-OP-5209: regular, completely normal, connected, not LC, not 1st cnt, not compact, WLC

We prove the row using `WedgeAt (OnePoint LongRay) (ClosedTopologistsSineCurve × ℝ) ∞ (origin, 0)`.
Both factors are T1, regular, completely normal (linearly orderable and metrizable respectively),
connected, and weakly locally compact. The first factor is not sequential (hence not first
countable), and the second factor is neither compact nor locally connected. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5209

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5209 holds: the wedge of `OnePoint LongRay` and `ClosedTopologistsSineCurve × ℝ`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x076RegularAndCompletelyNormalAndConnectedAndNotLocH9B5D6F := by
  have : T2Space (OnePoint LongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : CompletelyNormalSpace (OnePoint LongRay) := by
    obtain ⟨o, ho⟩ := ClosedLongRay.linearlyOrderable
    let : LinearOrder (OnePoint LongRay) := o
    exact OrderTopology.completelyNormalSpace
  have : PreconnectedSpace (OnePoint LongRay) :=
    (OnePoint.denseRange_coe (X := LongRay)).preconnectedSpace OnePoint.continuous_coe
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : CompletelyNormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have hnotComp : ¬CompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have hK : IsCompact (Set.univ : Set ℝ) := by
      have h := isCompact_univ.image (continuous_snd (X := ClosedTopologistsSineCurve) (Y := ℝ))
      rwa [Set.image_univ, Prod.snd_surjective.range_eq] at h
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ ⟨hK⟩
  have hnotFC : ¬FirstCountableTopology (OnePoint LongRay) := fun _ ↦
    ClosedLongRay.not_sequentialSpace inferInstance
  have hnotLC : ¬LocallyConnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_locallyConnectedSpace (locallyConnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt (OnePoint LongRay) (ClosedTopologistsSineCurve × ℝ) OnePoint.infty y₀,
    inferInstance,
    fun _ ↦ hnotComp (wedgeAt_compactSpace_right (X := OnePoint LongRay)
      (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := OnePoint.infty) (y₀ := y₀)),
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotFC (wedgeAt_firstCountableTopology_left
      (X := OnePoint LongRay) (Y := ClosedTopologistsSineCurve × ℝ)
      (x₀ := OnePoint.infty) (y₀ := y₀) isClosed_singleton),
    fun h ↦ hnotLC
      ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).1 h).2,
    (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5209
