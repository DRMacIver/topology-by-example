/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5192: connected, not path conn, not loc conn, not sep, Lindelöf, not compact, WLC

We prove the row using `AlexandroffSquare × TopologistsSineCurveChain.Space`. Both factors are
connected and weakly locally compact; `AlexandroffSquare` is compact, not locally connected, and
fails the countable chain condition (hence is not separable); `TopologistsSineCurveChain.Space` is
Lindelöf (being second countable), not compact, and not path connected. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5192

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces

/-- TBE-OP-5192 holds: `AlexandroffSquare × TopologistsSineCurveChain.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x054ConnectedAndNotPathConnectedAndNotLocallyConnecHAA2E6C := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : CompactSpace AlexandroffSquare := AlexandroffSquare.compactSpace
  have : LindelofSpace (AlexandroffSquare × TopologistsSineCurveChain.Space) :=
    lindelofSpace_prod_of_compactSpace_left
  refine ⟨AlexandroffSquare × TopologistsSineCurveChain.Space, inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_compact (compactSpace_prod_iff.1 h).2,
    inferInstance,
    inferInstance,
    fun h ↦ AlexandroffSquare.not_locallyConnectedSpace (locallyConnectedSpace_prod_iff.1 h).1,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ by
      have : TopologicalSpace.SeparableSpace AlexandroffSquare :=
        separableSpace_of_prod_left (Y := TopologistsSineCurveChain.Space)
      exact AlexandroffSquare.not_countableChainCondition
        countableChainCondition_of_separableSpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5192
