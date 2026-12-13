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
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5237: normal, connected, not path conn, 1st cnt, separable, not Lindelöf, not cnt compact

We prove the row using `WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) ⊥ (origin, 0)`. Both
factors are connected, first countable, and separable, and gluing `LeftRay` at `⊥` to the
metrizable space `ClosedTopologistsSineCurve × ℝ` preserves complete normality (hence normality),
first countability, and separability. The left factor is not Lindelöf, while the right factor is
neither path connected nor countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5237

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5237 holds: `WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) ⊥ (origin, 0)` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA7x109NormalAndConnectedAndNotPathConnectedAndFirstCoH746E32 := by
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : CompletelyNormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have : CompletelyNormalSpace
      (WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) (⊥ : LeftRay) y₀) :=
    leftRayWedge_completelyNormalSpace
  have hnotCC : ¬CountablyCompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have : CountablyCompactSpace ℝ :=
      countablyCompactSpace_of_prod_right (X := ClosedTopologistsSineCurve)
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotPath : ¬PathPreconnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) (⊥ : LeftRay) y₀, inferInstance,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right
      (X := LeftRay) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := ⊥) (y₀ := y₀)),
    leftRayWedge_firstCountableTopology,
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left
      (X := LeftRay) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := ⊥) (y₀ := y₀)),
    inferInstance,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1 h).2,
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5237
