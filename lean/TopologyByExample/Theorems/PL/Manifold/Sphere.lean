/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin030
public import TopologyByExample.Theorems.CWCompactTheorems
import all TopologyByExample.Theorems.SparseTwin030
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Homotopy invariants of spherical links

A local model in dimension three supplies a homotopy two-sphere.
The two invariants needed to recognize the triangulation are the
Euler characteristic and simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open ContinuousMap

namespace TopologyByExample.PL

open CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Euler characteristic for a space of the homotopy type of a sphere.
The space itself can live in a larger universe than the sphere. -/
theorem hasEuler_of_sphere {k : ℕ} (e : X ≃ₕ Metric.sphere (0 : Fin (k + 1) → ℝ) 1) :
    HasEuler X (1 + (-1) ^ k) := by
  let b : ULift.{u} (EuclSphere k) ≃ₜ EuclSphere k := Homeomorph.ulift
  let f := e.trans ((piSphereHomeomorphEuclSphere k).trans b.symm).toHomotopyEquiv
  exact HasEulerOver.of_equiv (TopologyByExample.homotopyEquivSingularHomologyEquiv ℚ f)
    (HasEulerOver.of_homeomorph b (euler_sphere k))

/-- A homotopy sphere of dimension at least two is simply connected. -/
theorem simplyConnected_of_sphere {k : ℕ}
    (e : X ≃ₕ Metric.sphere (0 : Fin (k + 3) → ℝ) 1) : SimplyConnectedSpace X :=
  (e.trans (piSphereHomeomorphEuclSphere (k + 2)).toHomotopyEquiv).simplyConnectedSpace_iff.mpr
    (CWManifolds.euclSphere_simplyConnected k)

end TopologyByExample.PL
