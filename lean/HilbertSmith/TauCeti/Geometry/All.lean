/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
public import Mathlib.Geometry.Convex.ConvexSpace.Barycenter
public import Mathlib.Geometry.Convex.ConvexSpace.Topology
public import Mathlib.LinearAlgebra.AffineSpace.Centroid

/-!
# `TauCeti.Geometry.All`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.Geometry.Convex.ConvexSpace.Barycenter
section _Consolidated_001

/-!
# Barycenters of faces under maps of vertices

Mathlib's `Convexity.StdSimplex.subBarycenter S hS` is the barycenter of the face of a standard
simplex spanned by a nonempty finite set `S` of vertices. This file records that an injective map
of vertices, acting on the standard simplex by `Convexity.StdSimplex.map`, sends the barycenter of
the face spanned by `S` to the barycenter of the face spanned by the image of `S`. For instance,
the inclusion of a facet of the standard simplex sends barycenters of faces of the facet to
barycenters of the corresponding faces of the simplex, which is how barycentric subdivision
restricts to faces.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace Convexity.StdSimplex

variable {K M N : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Replacing the finite set in a face barycenter by an equal set does not change the
barycenter. -/
lemma subBarycenter_congr {S T : Finset M} (h : S = T) (hS : S.Nonempty) :
    subBarycenter (K := K) S hS = subBarycenter T (h ▸ hS) := by
  subst h
  rfl

/-- An injective map of vertices sends the barycenter of the face spanned by `S` to the
barycenter of the face spanned by the image of `S`. -/
@[simp]
lemma map_subBarycenter (f : M ↪ N) (S : Finset M) (hS : S.Nonempty) :
    (subBarycenter (K := K) S hS).map f = subBarycenter (S.map f) (hS.map) := by
  ext n
  simp [weights_subBarycenter, Finsupp.mapDomain_finsetSum]

end Convexity.StdSimplex

end

end _Consolidated_001

-- Source: TauCeti.Geometry.Convex.ConvexSpace.Topology
section _Consolidated_002

/-!
# Continuity of affine maps between standard simplices

An affine map `Convexity.StdSimplex.affineMapMk v` out of a standard simplex is determined by the
images `v m` of the vertices. When the target is a standard simplex on a finite type, its
weights are the bilinear expressions `∑ m, w.weights m * (v m).weights n`, so the map is
continuous; `Convexity.StdSimplex.continuousAffineMapMk` bundles it as a continuous map. This
makes affine simplices, such as the simplices of a barycentric subdivision,
available as continuous maps between topological standard simplices.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace Convexity.StdSimplex

variable {R : Type*} [PartialOrder R] {M N : Type*}

section Semiring

variable [Semiring R] [IsStrictOrderedRing R]

/-- The weights of the affine map with vertices `v`, evaluated at a point with finitely many
vertices, are the corresponding convex combinations of the weights of the vertices. -/
@[simp]
lemma weights_affineMapMk_apply [Fintype M] (v : M → StdSimplex R N) (w : StdSimplex R M)
    (n : N) :
    (affineMapMk v w).weights n = ∑ m, w.weights m * (v m).weights n := by
  simp [affineMapMk_apply, iConvexComb, Finsupp.sum_mapDomain_index, add_smul,
    Finsupp.sum_fintype]

end Semiring

variable [Ring R] [IsStrictOrderedRing R] [TopologicalSpace R] [IsTopologicalRing R]

/-- An affine map from a standard simplex to a standard simplex on a finite type is
continuous. -/
lemma continuous_affineMapMk [Finite N] (v : M → StdSimplex R N) :
    Continuous (affineMapMk (R := R) v) := by
  rw [continuous_iff]
  intro ι _ g
  have := Fintype.ofFinite ι
  have hcomp : ⇑(affineMapMk (R := R) v) ∘ map g = affineMapMk (v ∘ g) := by
    funext w
    simp [affineMapMk_apply]
  rw [hcomp, (isEmbedding_toFun_comp_weights R N).continuous_iff, continuous_pi_iff]
  intro n
  simp only [Function.comp_def, weights_affineMapMk_apply]
  fun_prop

/-- The affine map with vertices `v` from a standard simplex to a standard simplex on a finite
type, as a continuous map. -/
noncomputable def continuousAffineMapMk [Finite N] (v : M → StdSimplex R N) :
    C(StdSimplex R M, StdSimplex R N) :=
  ⟨affineMapMk v, continuous_affineMapMk v⟩

@[simp]
lemma continuousAffineMapMk_apply [Finite N] (v : M → StdSimplex R N) (w : StdSimplex R M) :
    continuousAffineMapMk v w = affineMapMk v w := (rfl)

end Convexity.StdSimplex

end

end _Consolidated_002

-- Source: TauCeti.Geometry.Convex.ConvexSpace.Dist
section _Consolidated_003

/-!
# Weights of affine simplices in a standard simplex

A point `w` of a standard simplex on a finite type `N` is determined by its weight vector
`⇑w.weights : N → ℝ`, and Mathlib's topology on `StdSimplex ℝ N` is the one induced by this
embedding (`Convexity.StdSimplex.isEmbedding_toFun_comp_weights`). This file computes the weight
vectors of the points of the affine simplex `Convexity.StdSimplex.affineMapMk v` with vertices
`v m`:

* `Convexity.StdSimplex.weights_affineMapMk_subBarycenter`: the image of the barycenter of the
  face spanned by `S` has as weight vector the centroid of the weight vectors of the vertices
  `v m`, `m ∈ S`;
* `Convexity.StdSimplex.dist_weights_affineMapMk_le`: every point of the affine simplex lies in
  each closed ball, for the sup metric on weight vectors, containing all of its vertices.

These are the metric facts about affine simplices used to show that iterated barycentric
subdivision produces arbitrarily small simplices.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace Convexity.StdSimplex

variable {M N : Type*} [Finite M]

/-- The image under the affine map with vertices `v` of the barycenter of the face spanned by
`S` has as weight vector the centroid of the weight vectors of the vertices `v m`, `m ∈ S`. -/
lemma weights_affineMapMk_subBarycenter (v : M → StdSimplex ℝ N) (S : Finset M)
    (hS : S.Nonempty) :
    ⇑(affineMapMk (R := ℝ) v (subBarycenter S hS)).weights =
      S.centroid ℝ fun m ↦ ⇑(v m).weights := by
  classical
  have := Fintype.ofFinite M
  rw [Finset.centroid_def, Finset.affineCombination_eq_linear_combination _ _ _
    (S.sum_centroidWeights_eq_one_of_nonempty ℝ hS)]
  ext n
  simp [weights_affineMapMk_apply, weights_subBarycenter, Finsupp.single_apply,
    Finset.sum_apply, Finset.centroidWeights_apply]

/-- Every point of an affine simplex lies in each closed ball, for the sup metric on weight
vectors, that contains all of its vertices. -/
lemma dist_weights_affineMapMk_le [Fintype N] (v : M → StdSimplex ℝ N) {q : N → ℝ} {r : ℝ}
    (h : ∀ m, dist ⇑(v m).weights q ≤ r) (w : StdSimplex ℝ M) :
    dist ⇑(affineMapMk (R := ℝ) v w).weights q ≤ r := by
  have := Fintype.ofFinite M
  have hw : ⇑(affineMapMk (R := ℝ) v w).weights = ∑ m, w.weights m • ⇑(v m).weights := by
    ext n
    simp [weights_affineMapMk_apply, Finset.sum_apply]
  rw [hw, ← Metric.mem_closedBall]
  exact (convex_closedBall q r).sum_mem (fun m _ ↦ w.weights_nonneg m) w.total_of_fintype
    fun m _ ↦ h m

end Convexity.StdSimplex

end

end _Consolidated_003
