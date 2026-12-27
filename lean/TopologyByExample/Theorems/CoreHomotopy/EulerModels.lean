/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Finite
import TopologyByExample.Spaces.CWFreeCross
import TopologyByExample.Spaces.CWHigmanDouble

/-!
# Aspherical integral homology spheres for Euler adjustments

Take the finite orders underlying the geometric realizations of the
Higman double and the union of two strips. The weak comparisons with
the geometric realizations preserve homology. The orders contribute
respectively one and minus one to the reduced Euler characteristic of
a wedge, while preserving the six other properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open FinitePoset hiding Model
open IndependentProjection

open CWHigmanDouble in
/-- The aspherical homology two-sphere contributes one to reduced Euler characteristic. -/
theorem increase : Realized true true true true true true 2 := by
  have : T0Space Model := t0Space_of_isUpperSet
  have : PathConnectedSpace Model :=
    (comparison.pathConnectedSpace_iff.trans upper.pathConnectedSpace_iff).mp pathConnected
  have ht : TorsionFreeHomologySpace Model :=
    (comparison.torsionFreeHomologySpace_iff.trans upper.torsionFreeHomologySpace_iff).mp homology
  have he : HasEuler Model 2 := modelEuler ▸ finite_euler Model
  exact (finite_aspherical modelAspherical (iff_of_true ht rfl)
    (iff_of_true modelFirst rfl) he).realized

open HigmanAspherical.FreeRim in
/-- The aspherical homology three-sphere contributes minus one to reduced Euler characteristic. -/
theorem decrease : Realized true true true true true true 0 := by
  have : T0Space ↥unionSpace := t0Space_of_isUpperSet
  have := pathConnected
  let _ : Fintype ↥unionSpace := Fintype.ofFinite _
  let e : WeakComparison CWFreeCross.Space (WithUpperSet ↥unionSpace) :=
    McCord.Realization.weakComparison
  let d : WeakComparison (WithUpperSet ↥unionSpace) ↥unionSpace :=
    WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph
  have ht := (e.torsionFreeHomologySpace_iff.trans d.torsionFreeHomologySpace_iff).mp
    CWFreeCross.homology
  have hq := (e.trivialFirstHomologySpace_iff.trans d.trivialFirstHomologySpace_iff).mp
    CWFreeCross.trivialFirst
  have he := (e.eulerCharacteristicZeroSpace_iff.trans d.eulerCharacteristicZeroSpace_iff).mp
    CWFreeCross.euler
  exact (finite_aspherical asph (iff_of_true ht rfl)
    (iff_of_true hq rfl) (hasEuler_zero_iff.mpr he)).realized

end TopologyByExample.CoreHomotopy
