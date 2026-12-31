/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Three
public import TopologyByExample.Theorems.PL.Realization.SurfaceLinks
public import TopologyByExample.Theorems.PL.Motion.Matched
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Motions of closed combinatorial three-manifolds

Take a perfect matching of the face order by covers. A punctured vertex
link is a disk with its prescribed boundary, and likewise for the lower
dimensional links. Hence every matched cover has the transverse
coordinates needed to slide past both endpoints. Return to the original
complex by barycentric subdivision.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {X : Type*} [TopologicalSpace X]

/-- Transfer a motion with no fixed points after time zero to a
homeomorphic space. -/
theorem transport_motion {Y : Type*} [TopologicalSpace Y] (e : Y ≃ₜ X)
    (h : ∃ H : Isotopy Y, ∀ t : I, 0 < t → ∀ y, H.map t y ≠ y) :
    ∃ H : Isotopy X, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  obtain ⟨H, he⟩ := h
  refine ⟨H.conjugate e, fun t ht x hx ↦ he t ht (e.symm x) ?_⟩
  exact e.injective (hx.trans (e.apply_symm_apply x).symm)

/-- In a finite complex whose vertex links are connected closed
triangulated surfaces of Euler characteristic two, the identity admits
an isotopy moving every point at every positive time. -/
theorem motion_of_spherical_links
    (h : ∀ v, {v} ∈ K → SphericalSurface (link K {v})) :
    ∃ H : Isotopy (Realization K), ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  classical
  let := Fintype.ofFinite K.faces
  obtain ⟨m, hm, hc⟩ := exists_face_matching_of_spherical_links K h
  exact transport_motion (subdivisionHomeomorph K)
    (motion_of_matching m hm hc fun _ hp ↦ chart_of_spherical_links h hp)

/-- Spherical vertex links suffice to exclude the homeomorphism
fixed-point property, including for disconnected complexes. -/
theorem not_homeomorphismFixedPointProperty_of_spherical_links
    (h : ∀ v, {v} ∈ K → SphericalSurface (link K {v})) :
    ¬HomeomorphismFixedPointProperty (Realization K) := by
  obtain ⟨H, he⟩ := motion_of_spherical_links h
  intro hf
  obtain ⟨x, hx⟩ := hf.out (H.map 1)
  exact he 1 zero_lt_one x hx

assert_standard_axioms motion_of_spherical_links
assert_standard_axioms not_homeomorphismFixedPointProperty_of_spherical_links

end TopologyByExample.PL
