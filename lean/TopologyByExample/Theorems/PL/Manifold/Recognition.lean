/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Links
public import TopologyByExample.Theorems.PL.Sphere.Classification
public import TopologyByExample.Theorems.PL.Star.Charts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Recognition of triangulated three-manifolds

For a finite simplicial complex, being locally Euclidean of dimension
three is equivalent to a finite list of incidence, connectivity and
counting conditions on the vertex links. Each such link is in fact
homeomorphic to a two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.PL

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}

/-- The combinatorial recognition criterion in dimension three. -/
theorem three_iff_spherical_links :
    (∀ x : Realization K, LocalModels.At x (Fin 3 → ℝ)) ↔
      ∀ v, {v} ∈ K → SphericalSurface (link K {v}) :=
  ⟨fun h ↦ spherical_links_of_manifold h,
    fun h ↦ manifold_of_sphere_links fun v hv ↦ (h v hv).sphere⟩

/-- A finite complex is locally Euclidean of dimension three exactly
when all vertex links are topological two-spheres. -/
theorem three_iff_sphere_links :
    (∀ x : Realization K, LocalModels.At x (Fin 3 → ℝ)) ↔
      ∀ v, {v} ∈ K → Nonempty
        (Realization (link K {v}) ≃ₜ Metric.sphere (0 : Fin 3 → ℝ) 1) :=
  ⟨fun h v hv ↦ (spherical_links_of_manifold h v hv).sphere, manifold_of_sphere_links⟩

assert_standard_axioms three_iff_spherical_links
assert_standard_axioms three_iff_sphere_links

end TopologyByExample.PL
