/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Labels
public import TopologyByExample.Spaces.MarkedTriangle.VertexWeight
public import TopologyByExample.Spaces.MarkedTriangle.ChainMap

/-!
# The contribution from the marked site

The last vertex orbit contributes its full weight to the trace.
After multiplication by 110 and removal of the common order of
the label group, the trace is two modulo fifty-five.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual OrbitLefschetz

attribute [local instance] act₀ act₁ act₂

variable {A : Symmetry} (F : SurfaceMap A.aut)

theorem twist_vertices : Twists A.aut (push F.vertices) := by
  apply twists_atoms
  intro g x
  rw [push_atom, push_atom, shift_atom, F.equiv₀]

theorem site_diagonal (h : ∃ k : K, F.vertices lastSite = k • lastSite) :
    coeff K (push F.vertices (atom (orbitOf H lastSite).out)) (orbitOf H lastSite).out = 1 := by
  obtain ⟨g, hg⟩ := (orbitOf_eq H _ lastSite).mp (Quotient.out_eq _)
  obtain ⟨k, hk⟩ := h
  rw [← hg, firstCover.diagonal (fun _ _ ↦ rfl) (first_labels A) (twist_vertices F),
    push_atom, coeff, descend, push_atom, (orbitOf_eq K _ lastSite).mpr ⟨k, hk.symm⟩]
  exact Finsupp.single_eq_same

theorem vertex_trace (h : ∃ k : K, F.vertices lastSite = k • lastSite) :
    ∃ u : ℤ, 110 * traceOrbit K (push F.vertices) =
      (Nat.card Letters.G : ℤ) * (2 + 55 * u) := by
  classical
  have := vertex_free K K_corner
  have := finite₀ K
  have := finite₀ H
  let _ := Fintype.ofFinite Sites
  let T (q : Sites) := coeff K (push F.vertices (atom q.out)) q.out
  refine ⟨∑ q : Sites, multiple q * T q, ?_⟩
  have hw := firstCover.weighted (Projection.canonical H (Vertex first))
    (fun _ _ ↦ rfl) (first_labels A) (twist_vertices F) 110 vertexWeight weight_count
  rw [hw]
  congr 1
  change ∑ q : Sites, vertexWeight q * T q = _
  have ht : T (orbitOf H lastSite) = 1 := site_diagonal F h
  simp only [vertexWeight, add_mul, mul_assoc, Finset.sum_add_distrib, ← Finset.mul_sum]
  simp [ite_mul, ht]

end TopologyByExample.TriangleGroups.Marked
