/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocalStar.Link
public import TopologyByExample.Theorems.PL.LocalStar.Orbit
public import TopologyByExample.Theorems.PL.Cycles.Segments
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Charts propagate from a vertex to its open star

A chart at a point gives charts at all points of the open simplices
whose closures contain it, since each can be moved into the chart
domain by reweighting. In particular a chart at one vertex suffices
to recognize a spherical surface as its link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open LocalModels

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {M : Type*}
  [TopologicalSpace M]

/-- A local model at a point extends to every incident open simplex. -/
theorem Realization.at_of_support_subset {x y : Realization K}
    (h : x.support ⊆ y.support) (hx : At x M) : At y M := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨f, hf, _⟩ := Realization.exists_homeomorph_of_support_subset h e.open_source he
  have hy : At (f y) M := ⟨e, hf⟩
  simpa only [f.symm_apply_apply] using hy.map f.symm

variable [DecidableEq V] {v : V}

/-- A chart at a vertex gives charts with the same model throughout its
open star. -/
theorem at_open_star_of_vertex (hv : {v} ∈ K) (h : At (vertexPoint hv) M)
    (x : Realization K) (hx : 0 < x.val v) : At x M := by
  apply Realization.at_of_support_subset _ h
  rw [support_vertexPoint, singleton_subset_iff, Realization.mem_support]
  exact hx

/-- A single three-dimensional chart at a vertex of a finite triangulation
forces the link of that vertex to be a spherical surface. -/
theorem spherical_link_of_at_vertex (hv : {v} ∈ K)
    (h : At (vertexPoint hv) (Fin 3 → ℝ)) : SphericalSurface (link K {v}) :=
  spherical_link_of_open_star hv (at_open_star_of_vertex hv h)

end TopologyByExample.PL
