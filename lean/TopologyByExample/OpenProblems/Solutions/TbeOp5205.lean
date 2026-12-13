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
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness

/-!
# TBE-OP-5205: not regular, normal, connected, not path conn, loc conn, not compact, σ-compact

We prove the row using `(OnePoint LongRay × ℝ) × Prop`. The closed long ray `OnePoint LongRay` is
compact Hausdorff, connected, locally connected, and not path connected; multiplying by `ℝ` gives a
noncompact σ-compact normal connected locally connected non-path-connected space; multiplying by
the Sierpiński space `Prop` destroys regularity while preserving the remaining properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5205

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5205 holds: `(OnePoint LongRay × ℝ) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x071NotRegularAndNormalAndConnectedAndNotPathConnecHC1238F := by
  have : LocallyConnectedSpace (OnePoint LongRay) :=
    locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable
  have : NormalSpace (OnePoint LongRay × ℝ) := normalSpace_prod_real_of_compact_t2
  have : NormalSpace ((OnePoint LongRay × ℝ) × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  refine ⟨(OnePoint LongRay × ℝ) × Prop, inferInstance,
    fun h ↦ by
      have : CompactSpace ℝ := (compactSpace_prod_iff.1 (compactSpace_prod_iff.1 h).1).2
      exact noncompact_univ ℝ isCompact_univ,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ ClosedLongRay.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 (pathPreconnectedSpace_prod_iff.1 h).1).1,
    not_regularSpace_prod_prop,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5205
