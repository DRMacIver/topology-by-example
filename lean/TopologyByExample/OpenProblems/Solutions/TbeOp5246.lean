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
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5246: normal, not comp normal, connected, not path conn, sep, not cnt compact, WLC

We prove the row using `TopologistsSineCurveChain.Space × Prop`. The chain of topologist's sine
curves is metrizable (hence T₁ and normal), connected, nontrivial, not path connected, separable,
Lindelöf and noncompact (hence not countably compact), and locally compact; multiplying by `Prop`
destroys complete normality while preserving these properties. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5246

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1
open TopologyByExample.Spaces

/-- TBE-OP-5246 holds: `TopologistsSineCurveChain.Space × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x118NormalAndNotCompletelyNormalAndConnectedAndNotPH2CEE77 := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : Nontrivial TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : NormalSpace (TopologistsSineCurveChain.Space × Prop) := normalSpace_prod_prop
  have hnotCC : ¬CountablyCompactSpace TopologistsSineCurveChain.Space := fun _ ↦ by
    have : ParacompactSpace TopologistsSineCurveChain.Space :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨TopologistsSineCurveChain.Space × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun h ↦ hnotCC (countablyCompactSpace_of_prod_left (Y := Prop)),
    inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5246
