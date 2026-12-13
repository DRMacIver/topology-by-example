/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Boundaries of singular simplices

This file describes the boundary-extension property used to construct a
coherent cone on singular simplices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Convexity

namespace TopologyByExample

/-- The boundary of a standard simplex consists of the points with at least
one zero barycentric coordinate. -/
def simplexBoundary (n : ℕ) : Set (StdSimplex ℝ (Fin (n + 1))) :=
  { s | ∃ i, s.weights i = 0 }

/-- Continuous maps from the boundary extend over each positive-dimensional
standard simplex. -/
def SimplexBoundaryExtension (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (n : ℕ) (f : C((simplexBoundary (n + 1) : Set _), X)),
    ∃ F : C(StdSimplex ℝ (Fin (n + 2)), X), F.restrict (simplexBoundary (n + 1)) = f

/-- A standard simplex has closed boundary. -/
theorem isClosed_simplexBoundary (n : ℕ) : IsClosed (simplexBoundary n) := by
  have heq : simplexBoundary n = ⋃ i : Fin (n + 1), {s : StdSimplex ℝ (Fin (n + 1)) |
      s.weights i = 0} := by ext s; simp [simplexBoundary]
  rw [heq]
  exact isClosed_iUnion_of_finite fun i ↦ isClosed_eq
    (StdSimplex.continuous_weights_apply ℝ i) continuous_const


private theorem single_mem_simplexBoundary_one (i : Fin 2) :
    (StdSimplex.single (R := ℝ) i) ∈ simplexBoundary 1 := by
  fin_cases i
  · exact ⟨1, Finsupp.single_eq_of_ne (by decide)⟩
  · exact ⟨0, Finsupp.single_eq_of_ne (by decide)⟩

private theorem eq_single_or_eq_single_of_mem_simplexBoundary_one
    {s : StdSimplex ℝ (Fin 2)} (hs : s ∈ simplexBoundary 1) :
    s = StdSimplex.single 0 ∨ s = StdSimplex.single 1 := by
  obtain ⟨i, hi⟩ := hs
  fin_cases i
  · right
    have h0 : s.weights 0 = 0 := hi
    have h1 : s.weights 1 = 1 := by simpa [h0] using s.total_fin_two
    ext1
    ext j
    fin_cases j
    · simpa [StdSimplex.single] using h0
    · simpa [StdSimplex.single] using h1
  · left
    have h1 : s.weights 1 = 0 := hi
    have h0 : s.weights 0 = 1 := by simpa [h1] using s.total_fin_two
    ext1
    ext j
    fin_cases j
    · simpa [StdSimplex.single] using h0
    · simpa [StdSimplex.single] using h1

/-- Every boundary map from the one-simplex to a path-connected space extends
over the simplex. -/
theorem exists_restrict_simplexBoundary_one {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    (f : C((simplexBoundary 1 : Set _), X)) :
    ∃ F : C(StdSimplex ℝ (Fin 2), X), F.restrict (simplexBoundary 1) = f := by
  let v (i : Fin 2) : (simplexBoundary 1 : Set _) :=
    ⟨StdSimplex.single i, single_mem_simplexBoundary_one i⟩
  obtain ⟨p⟩ := PathConnectedSpace.joined (f (v 0)) (f (v 1))
  refine ⟨p.toContinuousMap.comp StdSimplex.homeomorphI.toContinuousMap, ?_⟩
  ext t
  rcases eq_single_or_eq_single_of_mem_simplexBoundary_one t.property with h | h
  · have ht : t = v 0 := Subtype.ext h
    rw [ht]
    change p (StdSimplex.homeomorphI (.single 0)) = f (v 0)
    rw [StdSimplex.homeomorphI_single_zero]
    exact p.source
  · have ht : t = v 1 := Subtype.ext h
    rw [ht]
    change p (StdSimplex.homeomorphI (.single 1)) = f (v 1)
    rw [StdSimplex.homeomorphI_single_one]
    exact p.target

end TopologyByExample
