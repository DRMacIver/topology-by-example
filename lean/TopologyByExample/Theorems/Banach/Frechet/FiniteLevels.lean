/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.Seminorms
public import TopologyByExample.Theorems.Banach.Frechet.Coordinates
public import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Fréchet spaces defined by finite-rank seminorms

Coordinates for the finite-dimensional completions give a closed linear
embedding into a countable product of lines. No separability assumption
on the original space is required here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Module

namespace TopologyByExample.Banach.Frechet

variable {X : Type*} [AddCommGroup X] [Module ℝ X]

/-- Flatten a countable family of finite-dimensional coordinates to
a single countable set of scalar coordinates. -/
theorem equiv_lines_of_finite_factors [TopologicalSpace X]
    {Y : ℕ → Type*} [∀ n, NormedAddCommGroup (Y n)] [∀ n, NormedSpace ℝ (Y n)]
    [∀ n, FiniteDimensional ℝ (Y n)] (hi : ¬ FiniteDimensional ℝ X)
    (p : ∀ n, X →ₗ[ℝ] Y n) (hp : IsClosedEmbedding (fun x n ↦ p n x)) :
    Nonempty (X ≃L[ℝ] (ℕ → ℝ)) := by
  let I (n : ℕ) := Fin (finrank ℝ (Y n))
  let b (n : ℕ) : Y n ≃L[ℝ] (I n → ℝ) := (Module.finBasis ℝ (Y n)).equivFunL
  let e : (∀ n, Y n) ≃ₜ ((Σ n, I n) → ℝ) :=
    (Homeomorph.piCongrRight (fun n ↦ (b n).toHomeomorph)).trans (sigmaCoordinates I ℝ).symm
  let f (i : Σ n, I n) :=
    ((LinearMap.proj i.2).comp (b i.1).toLinearMap).comp (p i.1)
  exact equiv_lines_of_closed_coordinates hi f (e.isClosedEmbedding.comp hp)

/-- If all the seminorm completions are finite-dimensional, the space
is a product of real lines even as a topological vector space. -/
theorem equiv_lines_of_finite_levels [UniformSpace X] [IsUniformAddGroup X] [T2Space X]
    [CompleteSpace X] (hi : ¬ FiniteDimensional ℝ X) {p : ℕ → Seminorm ℝ X}
    (hc : ∀ n, Continuous (p n)) (hb : CofinalBalls p)
    (hf : ∀ n, FiniteDimensional ℝ (Level (p n))) : Nonempty (X ≃L[ℝ] (ℕ → ℝ)) :=
  equiv_lines_of_finite_factors (Y := fun n ↦ Level (p n)) hi
    (fun n ↦ project (p n)) (closedEmbedding_project hc hb)

end TopologyByExample.Banach.Frechet
