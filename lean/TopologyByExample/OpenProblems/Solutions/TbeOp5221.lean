/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5221: T₀, completely normal, not path conn, loc conn, not LPC, not 2nd cnt, sep, σ-compact

We prove the row using `OpenExtension BernsteinPlane.carrier ⊕ Butterfly`. Both summands are T₀,
completely normal, locally connected, separable, and σ-compact; the sum is not path connected,
`OpenExtension BernsteinPlane.carrier` is not locally path connected, and `Butterfly` is not second
countable. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5221

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5221 holds: `OpenExtension BernsteinPlane.carrier ⊕ Butterfly` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x092T0AndCompletelyNormalAndNotPathConnectedAndLocaHBE83CC := by
  have : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  have hBnotLPC : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : RegularSpace Butterfly := Butterfly.regularSpace
  have : HereditarilyLindelofSpace Butterfly := Butterfly.hereditarilyLindelofSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : TopologicalSpace.SeparableSpace Butterfly := Butterfly.separableSpace
  have : SigmaCompactSpace Butterfly := Butterfly.sigmaCompactSpace
  have : T0Space (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.t0Space_iff.2 inferInstance
  have : CompletelyNormalSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.completelyNormalSpace_iff.2 inferInstance
  have : LocallyConnectedSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.locallyConnectedSpace_iff.2 inferInstance
  have : TopologicalSpace.SeparableSpace (OpenExtension BernsteinPlane.carrier) :=
    OpenExtension.separableSpace_iff.2 inferInstance
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ Butterfly, inferInstance,
    completelyNormalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hBnotLPC (OpenExtension.locallyPathConnectedSpace_iff.1
      (locallyPathConnectedSpace_sum_iff.1 h).1),
    not_pathPreconnectedSpace_sum,
    fun h ↦ Butterfly.not_secondCountableTopology (secondCountableTopology_sum_iff.1 h).2,
    inferInstance,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5221
