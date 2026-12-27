/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Finite
import TopologyByExample.Theorems.CoreHomotopy.Acyclic
import TopologyByExample.Slices.FiniteT0.BundlePart12
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Isolating asphericity and the first homology group

The six-point sphere is simply connected and has Euler characteristic
two. If it were aspherical it would be acyclic and its Euler characteristic
would be one. The four-point circle is aspherical and has infinite cyclic
first homology. Both have torsion-free homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open FinitePoset FinitePoset.Pi1Cert.Examples IndependentProjection
open CWComplexes (prod_torsionFreeHomology_reflect subsingleton_torsionFreeHomology
  acyclic_rationallyAcyclic)

/-- The six-point sphere fails just asphericity. -/
theorem sphere : Realized false true true true true true 2 := by
  have := sphere_pathConnectedSpace
  have := sphere_pi1Values.simplyConnected.mpr rfl
  have he : HasEuler sphereCode.Space 2 := by
    have h := finite_euler sphereCode.Space
    rw [Code.eulerNumber_space, show sphereCode.euler = 2 by decide +kernel] at h
    exact h
  have hn : ¬AsphericalSpace sphereCode.Space := by
    intro ha
    have := acyclic_of_simplyConnected_aspherical ha
    have h := he.unique (euler_acyclic acyclic_rationallyAcyclic)
    exact (by decide : (2 : ℤ) ≠ 1) h
  have ht : TorsionFreeHomologySpace sphereCode.Space :=
    (prod_torsionFreeHomology_reflect (Y := Unit)).1
      (SphereProduct.torsionFree.mpr subsingleton_torsionFreeHomology)
  exact (finite_signs (iff_of_false hn Bool.false_ne_true)
    sphere_pi1Values.torsionFreeFundamentalGroup (iff_of_true ht rfl)
    (iff_of_true simplyConnected_trivialFirstHomology rfl) he).realized

/-- The four-point circle fails just vanishing of first integral homology. -/
theorem circle : Realized true true true true true false 0 := by
  have := circle4_pathConnectedSpace
  have ha : AsphericalSpace circle4Code.Space :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have he : HasEuler circle4Code.Space 0 := by
    have h := finite_euler circle4Code.Space
    rw [Code.eulerNumber_space, show circle4Code.euler = 0 by decide +kernel] at h
    exact h
  have ht : TorsionFreeHomologySpace circle4Code.Space :=
    HomologyCert.Examples.circle_torsionFreeHomology
  have hn : ¬TrivialFirstHomologySpace circle4Code.Space :=
    fun h ↦ HomologyCert.Examples.circle_not_subsingleton_H₁ h.out
  exact (finite_aspherical ha (iff_of_true ht rfl) (iff_of_false hn Bool.false_ne_true) he).realized

end TopologyByExample.CoreHomotopy
