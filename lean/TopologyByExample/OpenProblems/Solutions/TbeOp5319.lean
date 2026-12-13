/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5319: a separable, countably compact normal $T_1$ space with a nontrivial component

We prove that there is a $T_1$, normal, separable, countably compact space that is disconnected but
not totally disconnected, and neither Lindelöf nor sequentially compact. The witness is the sum `C ⊕
F` of the continuum cube `C = [0, 1]^[0, 1]` (`ContinuumCube`) and the Franklin–Rajagopalan space
`F` (`FranklinRajagopalan`). The cube is compact, Hausdorff, separable, connected with more than one
point and not sequentially compact; the Franklin–Rajagopalan space is Hausdorff, normal, separable
and sequentially compact but not compact, so, being countably compact, not Lindelöf. Each property
passes to the sum or back to a summand, and a sum of two nonempty spaces is not connected. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5319

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- The continuum cube `[0, 1]^[0, 1]` has two distinct points. -/
private theorem continuumCube_nontrivial : Nontrivial ContinuumCube :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ by simpa using congrFun h 0⟩⟩

/-- The continuum cube is not totally disconnected: it is connected with two points. -/
private theorem continuumCube_not_totallyDisconnected : ¬TotallyDisconnectedSpace ContinuumCube :=
  fun _ ↦ not_subsingleton_iff_nontrivial.2 continuumCube_nontrivial
    subsingleton_of_preconnected_totallyDisconnected

/-- TBE-OP-5319 holds: the sum of the continuum cube and the Franklin–Rajagopalan space is $T_1$,
normal, separable and countably compact, disconnected but not totally disconnected, and neither
Lindelöf nor sequentially compact. -/
theorem proved :
    OtherPropertiesRowMUA8x205T1AndNormalAndNotConnectedAndNotTotallyDisconneH993ED7 := by
  refine ⟨ContinuumCube ⊕ FranklinRajagopalan, inferInstance, not_preconnectedSpace_sum,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ ?_, normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    TopologicalSpace.separableSpace_sum_iff.2 ⟨ContinuumCube.separableSpace, inferInstance⟩,
    fun h ↦ ContinuumCube.not_seqCompactSpace (seqCompactSpace_sum_iff.1 h).1, inferInstance,
    fun h ↦ continuumCube_not_totallyDisconnected (totallyDisconnectedSpace_sum_iff.1 h).1⟩
  have := (lindelofSpace_sum_iff.1 h).2
  exact FranklinRajagopalan.not_compactSpace LindelofSpace.compactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5319
