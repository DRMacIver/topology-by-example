/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5214: connected, not path conn, 1st cnt, not 2nd cnt, sep, Lindelöf, not compact, WLC

We prove the row using `Helly.Space × TopologistsSineCurveChain.Space`. Both factors are connected,
first countable, separable, and weakly locally compact; `Helly.Space` is compact and not
hereditarily separable (hence not second countable), while `TopologistsSineCurveChain.Space` is
Lindelöf, not compact, and not path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5214

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces

/-- TBE-OP-5214 holds: `Helly.Space × TopologistsSineCurveChain.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x083ConnectedAndNotPathConnectedAndFirstCountableAnHFDF924 := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LindelofSpace (Helly.Space × TopologistsSineCurveChain.Space) :=
    lindelofSpace_prod_of_compactSpace_left
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  refine ⟨Helly.Space × TopologistsSineCurveChain.Space, inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_compact (compactSpace_prod_iff.1 h).2,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_left (Y := TopologistsSineCurveChain.Space)),
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5214
