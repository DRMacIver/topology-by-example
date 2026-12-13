/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5238: normal, connected, not path conn, not LC, not 1st cnt, not cnt compact, WLC

We prove the row using `WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ)`. Both factors
are T1, normal, connected, and weakly locally compact. The Alexandroff square is neither first
countable nor locally connected, while `ClosedTopologistsSineCurve × ℝ` is neither path connected
nor countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5238

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5238 holds: `WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ)` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x110NormalAndConnectedAndNotPathConnectedAndNotLocaH44DBC2 := by
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : NormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let x₀ : AlexandroffSquare := AlexandroffSquare.mk 0 0
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have hnotCC : ¬CountablyCompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have : CountablyCompactSpace ℝ :=
      countablyCompactSpace_of_prod_right (X := ClosedTopologistsSineCurve)
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotPath : ¬PathPreconnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ) x₀ y₀, inferInstance,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right
      (X := AlexandroffSquare) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := x₀) (y₀ := y₀)),
    fun _ ↦ AlexandroffSquare.not_firstCountableTopology
      (wedgeAt_firstCountableTopology_left (X := AlexandroffSquare)
        (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := x₀) (y₀ := y₀) isClosed_singleton),
    fun h ↦ AlexandroffSquare.not_locallyConnectedSpace
      ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).1 h).1,
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1 h).2,
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5238
