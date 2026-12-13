/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.OrderTopology

/-!
# TBE-OP-5228: regular, not normal, path connected, sequentially compact, weakly locally compact

We prove the row using `LongRay × OnePoint OpenLongRay`. Both factors are regular, path connected,
sequentially compact, and weakly locally compact, while the product contains
`OmegaOne × OnePoint OmegaOne` as a closed subspace and is therefore not normal. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5228

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5228 holds: `LongRay × OnePoint OpenLongRay` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x100RegularAndNotNormalAndPathConnectedAndSequentiaH9C8D38 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : SeqCompactSpace (OnePoint OpenLongRay) := seqCompactSpace_onePoint_openLongRay
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  refine ⟨LongRay × OnePoint OpenLongRay, inferInstance,
    not_normalSpace_longRay_prod_onePoint_openLongRay,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance,
    inferInstance,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5228
