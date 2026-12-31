/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Sphere.Boundary
public import TopologyByExample.Theorems.PL.Realization.SurfaceLinks

/-!
# Realizations of spherical curves and surfaces

The vertex links of a cycle are boundaries of edges. Their realized
spheres give the circle after adjoining a coordinate. Likewise, a
spherical surface is a two-sphere because its vertex links are cycles.
At both steps the conical deletion fixes the equator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open Matching

variable {V : Type*} {K : PreAbstractSimplicialComplex V}

/-- The link at any vertex of a cycle is the boundary of the edge on its
two neighbours. -/
theorem SphericalCurve.link_eq_boundary_neighbors [Finite V] [DecidableEq V]
    (h : SphericalCurve K) {v : V} (hv : {v} ∈ K) :
    link K {v} = simplexBoundary (neighbors K v) := by
  have hd := h.degree v hv
  refine SetLike.ext fun s ↦ ?_
  constructor
  · intro hs
    obtain ⟨hne, hn, hf⟩ := mem_link_singleton.mp hs
    have hr := h.rank _ hf
    rw [card_insert_of_notMem hn] at hr
    refine ⟨hne, fun x hx ↦ mem_neighbors_iff_link.mpr
      (face_of_subset hs (singleton_subset_iff.mpr hx) (singleton_nonempty _)), fun hle ↦ ?_⟩
    have := card_le_card hle
    omega
  · intro hs
    have := card_pos.mpr hs.1
    have := card_lt_card hs.2
    obtain ⟨x, rfl⟩ := card_eq_one.mp (show s.card = 1 by omega)
    exact mem_neighbors_iff_link.mp (singleton_subset_iff.mp hs.2.1)

/-- The realization of a finite cycle is a circle. -/
theorem SphericalCurve.sphere [Fintype V] [DecidableEq V] (h : SphericalCurve K) :
    Nonempty (Realization K ≃ₜ Metric.sphere (0 : Fin 2 → ℝ) 1) := by
  obtain ⟨v, hv⟩ := h.nonempty
  apply sphere_of_link hv (h.isCone_deletion hv)
  rw [h.link_eq_boundary_neighbors hv]
  exact simplexBoundary_sphere (h.degree _ hv)

/-- The Euler formula ensures that a spherical surface has a vertex. -/
theorem SphericalSurface.nonempty [Finite V] (h : SphericalSurface K) :
    ∃ v : V, {v} ∈ K := by
  by_contra hn
  have he (n : ℕ) : cells K n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro s hs
    have hf := (mem_cells.mp hs).1
    obtain ⟨v, hv⟩ := face_nonempty hf
    exact hn ⟨v, face_of_subset hf (singleton_subset_iff.mpr hv) (singleton_nonempty _)⟩
  have hχ := h.euler
  simp only [he, card_empty, zero_add] at hχ
  contradiction

/-- A pure triangular surface with paired edges, connected dual graph and
Euler characteristic two realizes as the two-sphere. -/
theorem SphericalSurface.sphere [Fintype V] (h : SphericalSurface K) :
    Nonempty (Realization K ≃ₜ Metric.sphere (0 : Fin 3 → ℝ) 1) := by
  classical
  obtain ⟨v, hv⟩ := h.nonempty
  exact sphere_of_link hv (h.hasConicalDeletions _ hv) (h.sphericalCurve_link hv).sphere

end TopologyByExample.PL
