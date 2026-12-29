/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Directions
public import TopologyByExample.Theorems.PL.Manifold.Purity
public import TopologyByExample.Theorems.PL.Links.Surface
public import TopologyByExample.Theorems.PL.Euler.Local
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local combinatorics of triangulated three-manifolds

In the barycentric subdivision every vertex has a homotopy two-sphere
as link. The Euler counts at the original triangles and vertices give
the two incidence formulas. Connectivity at the original vertices and
edges gives dual connectivity of the vertex links.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}
  (h : ∀ x : Realization K, LocalModels.At x (Fin 3 → ℝ))

include h

private theorem card_le_four : ∀ s ∈ K, s.card ≤ 4 := by
  intro s hs
  obtain ⟨t, _, ht, hst⟩ := pure_of_manifold h s hs
  exact (Finset.card_le_card hst).trans_eq ht

/-- A triangle in a triangulated three-manifold without boundary
belongs to exactly two tetrahedra. -/
theorem paired_triangles_of_manifold (t : Finset V) (ht : t ∈ cells K 3) :
    (above (cells K 4) t).card = 2 := by
  classical
  let := Fintype.ofFinite K.faces
  apply triangle_paired_of_chainSum (card_le_four h) ht
  rw [chainSum_directions (n := 2) h]
  norm_num

/-- Every vertex link of a triangulated three-manifold without boundary
is a closed, dual-connected triangular surface of Euler characteristic two. -/
theorem spherical_links_of_manifold [DecidableEq V] (v : V) (hv : {v} ∈ K) :
    SphericalSurface (link K {v}) := by
  classical
  let := Fintype.ofFinite K.faces
  refine SphericalSurface.of_directions K (pure_of_manifold h)
    (paired_triangles_of_manifold h) (fun p _ ↦ simplyConnected_directions (n := 0) h p) v hv ?_
  apply vertex_link_euler_of_chainSum (card_le_four h) hv
  rw [chainSum_directions (n := 2) h]
  norm_num

assert_standard_axioms spherical_links_of_manifold

end TopologyByExample.PL
