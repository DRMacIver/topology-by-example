/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Links
public import TopologyByExample.Theorems.PL.CombinatorialMotion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point-free homeomorphisms of triangulated three-manifolds

For the realization of a finite simplicial complex which is locally
Euclidean of dimension three, the identity deforms through homeomorphisms
moving every point at every positive time. The charts need have no
compatibility with the triangulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}

/-- An isotopy of a triangulated three-manifold without boundary moving
every point at every positive time. No orientability or connectedness
hypothesis is needed. -/
theorem motion_of_three (h : ∀ x : Realization K, LocalModels.At x (Fin 3 → ℝ)) :
    ∃ H : Isotopy (Realization K), ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  classical
  exact motion_of_spherical_links (spherical_links_of_manifold h)

/-- A finite simplicial complex locally Euclidean of dimension three
admits a fixed-point-free self-homeomorphism. -/
theorem not_homeomorphismFixedPointProperty_of_three
    (h : ∀ x : Realization K, LocalModels.At x (Fin 3 → ℝ)) :
    ¬HomeomorphismFixedPointProperty (Realization K) := by
  classical
  exact not_homeomorphismFixedPointProperty_of_spherical_links (spherical_links_of_manifold h)

assert_standard_axioms motion_of_three
assert_standard_axioms not_homeomorphismFixedPointProperty_of_three

end TopologyByExample.PL
