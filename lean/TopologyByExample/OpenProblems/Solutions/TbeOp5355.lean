/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Spaces.ButterflySpace

/-!
# TBE-OP-5355: a compact, disconnected space realising an open row, as a sum of open extensions

We prove that there is a space that is $T_0$, normal, not path connected, locally connected, not
locally path connected, first countable, not second countable, separable, compact. The witness is
the sum of the open extensions of Bernstein's connected set `BernsteinPlane.carrier` in the plane
and of the butterfly space `Butterfly`. The open extension $X^{\triangledown}$ of a space $X$
adjoins one point whose only neighbourhood is the whole space; it is always compact, normal and
weakly locally compact, and it is first countable, second countable, separable, $T_0$, completely
normal, locally connected or locally path connected exactly when $X$ is. Both base spaces are first
countable, separable, locally connected and $T_0$; Bernstein's connected set is not locally path
connected (it is totally path disconnected and not discrete), and the butterfly space is not second
countable. These properties pass to the open extensions and, as each passes to a finite sum exactly
when it holds for every summand, to the sum; and a sum of two nonempty spaces is not path connected.
A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5355

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5355 holds: the sum of the open extensions of Bernstein's connected set and of the
butterfly space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x245T0AndNormalAndNotPathConnectedAndLocallyConnectH4B3CEC := by
  have := BernsteinPlane.locallyConnectedSpace
  have hP : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have : ¬LocallyPathConnectedSpace (OpenExtension BernsteinPlane.carrier) := fun h ↦
    hP (OpenExtension.locallyPathConnectedSpace_iff.1 h)
  have : Nonempty (OpenExtension BernsteinPlane.carrier) := ⟨OpenExtension.point⟩
  have : ¬SecondCountableTopology (OpenExtension Butterfly) := fun h ↦
    Butterfly.not_secondCountableTopology (OpenExtension.secondCountableTopology_iff.1 h)
  have : Nonempty (OpenExtension Butterfly) := ⟨OpenExtension.point⟩
  refine ⟨OpenExtension BernsteinPlane.carrier ⊕ OpenExtension Butterfly, inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5355
