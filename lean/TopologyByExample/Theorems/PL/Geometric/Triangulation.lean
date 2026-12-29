/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Geometric.Realization
public import TopologyByExample.Theorems.PL.Triangulation.Weak
public import Mathlib.Topology.Algebra.Module.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite geometric triangulations

The barycentric map for a finite geometric complex is a homeomorphism
onto its underlying space. A continuous bijection from that space to
a Hausdorff space therefore gives a finite abstract triangulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Geometry

namespace TopologyByExample.PL

variable {E V : Type*} [AddCommGroup E] [Module ℝ E] {K : SimplicialComplex ℝ E}

namespace Geometric

theorem finite_vertices (h : K.faces.Finite) : K.vertices.Finite := by
  rw [SimplicialComplex.vertices_eq]
  exact h.biUnion fun s _ ↦ s.finite_toSet

variable [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E]

theorem continuous_evaluate [Fintype V] (K : SimplicialComplex ℝ E) (e : V ↪ E) :
    Continuous (evaluate K e) := by
  refine Continuous.subtype_mk (continuous_finsetSum _ fun i _ ↦ ?_) _
  exact (Realization.continuous_coord _ i).smul continuous_const

variable [T2Space E]

/-- Barycentric coordinates on a finite geometric complex with a given labelling. -/
def homeomorph [Fintype V] {e : V ↪ E} (he : K.vertices ⊆ range e) :
    Realization (labelled K e) ≃ₜ K.space :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨injective K e, surjective he⟩) (continuous_evaluate K e)

/-- A finite Euclidean simplicial complex has a finite abstract triangulation. -/
theorem finitelyTriangulable (h : K.faces.Finite) : FinitelyTriangulable K.space := by
  let := (finite_vertices h).fintype
  let e := Function.Embedding.subtype (· ∈ K.vertices)
  have he : K.vertices ⊆ range e := fun a ha ↦ ⟨⟨a, ha⟩, rfl⟩
  exact (finitelyTriangulable_iff (homeomorph he)).mp (Realization.finitelyTriangulable _)

end Geometric

variable [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E] [T2Space E]

/-- A continuous parametrisation by a finite geometric complex which is bijective on
its underlying space provides a finite triangulation. -/
theorem finitelyTriangulable_of_geometric {X : Type*} [TopologicalSpace X] [T2Space X]
    (h : K.faces.Finite) {f : E → X} (hc : ContinuousOn f K.space)
    (hf : BijOn f K.space univ) : FinitelyTriangulable X := by
  have hK := Geometric.finitelyTriangulable h
  have := hK.compactSpace
  have hb : Bijective (K.space.domRestrict f) := by
    refine ⟨hf.injOn.injective, fun x ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := hf.surjOn (mem_univ x)
    exact ⟨⟨y, hy⟩, rfl⟩
  exact (finitelyTriangulable_iff (Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ hb) hc.domRestrict)).mp hK

assert_standard_axioms Geometric.homeomorph
assert_standard_axioms finitelyTriangulable_of_geometric

end TopologyByExample.PL
