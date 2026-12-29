/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.HopfDegreeHigher
public import TopologyByExample.Theorems.HopfDegreeRational
public import TopologyByExample.Theorems.HopfDegreeSphere

/-!
# The zero case of the Hopf degree theorem

A self-map of a positive-dimensional sphere is nullhomotopic if its
action on top rational homology vanishes. An equivalent extension
criterion for the boundary of a cube uses the max norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric CategoryTheory.Limits

namespace TopologyByExample.CWComplexes

/-- A positive-dimensional sphere map of degree zero is nullhomotopic. -/
theorem euclSphere_nullhomotopic_of_degree_zero {n : ℕ} (hn : 1 ≤ n)
    (f : C(EuclSphere n, EuclSphere n)) (h : singularHomologyMap ℚ f n = 0) :
    f.Nullhomotopic :=
  euclSphere_nullhomotopic_of_genLoopMap_null hn f
    (fun p ↦ genLoopMap_euclSphere_null_of_integral_degree_zero hn f
      (euclSphere_integral_degree_zero hn f h) p)

/-- A degree-zero map between two topological spheres of the same positive
dimension is nullhomotopic. -/
theorem nullhomotopic_of_degree_zero {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {n : ℕ} (hn : 1 ≤ n) (e : X ≃ₜ EuclSphere n) (d : Y ≃ₜ EuclSphere n)
    (f : C(X, Y)) (h : singularHomologyMap ℚ f n = 0) : f.Nullhomotopic := by
  let g := d.toContinuousMap.comp (f.comp e.symm.toContinuousMap)
  have hg : singularHomologyMap ℚ g n = 0 := by
    unfold g
    rw [singularHomologyMap_comp, singularHomologyMap_comp, h, comp_zero, zero_comp]
  have hh := ((euclSphere_nullhomotopic_of_degree_zero hn g hg).comp_left
    e.toContinuousMap).comp_right d.symm.toContinuousMap
  have he : d.symm.toContinuousMap.comp (g.comp e.toContinuousMap) = f := by
    ext z
    simp only [g, ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
      Homeomorph.symm_apply_apply]
  rwa [he] at hh

/-- The same degree criterion on the boundary of the unit max-norm ball. -/
theorem piSphere_nullhomotopic_of_degree_zero {n : ℕ} (hn : 1 ≤ n)
    (f : C(sphere (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1))
    (h : singularHomologyMap ℚ f n = 0) : f.Nullhomotopic :=
  nullhomotopic_of_degree_zero hn (piSphereHomeomorphEuclSphere n)
    (piSphereHomeomorphEuclSphere n) f h

/-- A map from the boundary of a cube into itself extends over the cube
with values in the boundary precisely when its rational degree vanishes. -/
theorem piSphere_extension_iff_degree_zero {n : ℕ} (hn : 1 ≤ n)
    (f : C(sphere (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1)) :
    (∃ F : C(closedBall (0 : Fin (n + 1) → ℝ) 1, sphere (0 : Fin (n + 1) → ℝ) 1),
      F.comp SphereExtension.inclusion = f) ↔ singularHomologyMap ℚ f n = 0 := by
  constructor
  · rintro ⟨F, rfl⟩
    have : ContractibleSpace (closedBall (0 : Fin (n + 1) → ℝ) 1) :=
      contractibleSpace_closedBall zero_le_one
    have : Subsingleton (SingularHomology ℚ (closedBall (0 : Fin (n + 1) → ℝ) 1) n) :=
      contractible_singularHomology_subsingleton ℚ hn
    have hz : singularHomologyMap ℚ (SphereExtension.inclusion (E := Fin (n + 1) → ℝ)) n = 0 :=
      ModuleCat.hom_ext (LinearMap.ext fun _ ↦ Subsingleton.elim _ _)
    rw [singularHomologyMap_comp, hz, zero_comp]
  intro h
  obtain ⟨y, hy⟩ := piSphere_nullhomotopic_of_degree_zero hn f h
  exact SphereExtension.exists_extension_of_nullhomotopic ⟨y⟩ f y hy

assert_standard_axioms euclSphere_nullhomotopic_of_degree_zero
assert_standard_axioms piSphere_extension_iff_degree_zero

end TopologyByExample.CWComplexes
