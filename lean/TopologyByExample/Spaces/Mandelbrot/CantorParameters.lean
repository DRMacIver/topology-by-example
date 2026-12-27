/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.CremerBoundaries
public import TopologyByExample.Spaces.Mandelbrot.CriticalOmegaLimit
public import TopologyByExample.Spaces.Mandelbrot.RepellingCycles
public import Mathlib.Algebra.AlgebraicCard
import TopologyByExample.Theorems.ResidualCantor

/-!
# Cantor sets of parameters with contrasting cycle behaviour

Every boundary patch contains a Cantor set of transcendental
parameters with repelling cycles and a dense recurrent critical orbit.
On a single component boundary one can instead find Cantor sets of
transcendental Cremer parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {V : Set ℂ}

/-- Each open set meeting the boundary contains a Cantor set of
transcendental parameters with all cycles repelling. The critical
orbit is injective and accumulates on the entire filled Julia set. -/
theorem MandelbrotBoundary.exists_cantor_repelling (hv : IsOpen V)
    (hn : (frontier mandelbrotSet ∩ V).Nonempty) :
    ∃ f : (ℕ → Bool) → ℂ, IsClosedEmbedding f ∧ ∀ x,
      f x ∈ frontier mandelbrotSet ∧ f x ∈ V ∧ Transcendental ℚ (f x) ∧
      f x ∈ quadraticRepellingSet ∧ juliaSet (f x) = filledJuliaSet (f x) ∧
      Injective (fun n : ℕ ↦ (quadraticMap (f x))^[n] 0) ∧
      omegaLimit atTop (fun n : ℕ ↦ (quadraticMap (f x))^[n]) {0} = filledJuliaSet (f x) := by
  let S := {c : ℂ | c ∈ quadraticRepellingSet ∧ juliaSet c = filledJuliaSet c ∧
    Injective (fun n : ℕ ↦ (quadraticMap c)^[n] 0) ∧
    omegaLimit atTop (fun n : ℕ ↦ (quadraticMap c)^[n]) {0} = filledJuliaSet c}
  have hs : {c : MandelbrotBoundary | c.val ∈ S} ∈ residual MandelbrotBoundary := by
    filter_upwards [residual_repelling, residual_juliaSet_eq_filledJuliaSet,
      residual_injective_orbit, residual_omegaLimit] with c hr hj hi ho
    exact ⟨hr, hj, hi, ho⟩
  obtain ⟨f, hf, h⟩ := exists_cantor_subset_of_residual_in isClosed_frontier
    isConnected_frontier_mandelbrotSet (nontrivial_coe_sort.mp nontrivial)
    hs (Algebraic.countable ℚ ℂ) hv hn
  refine ⟨f, hf, fun x ↦ ?_⟩
  obtain ⟨hb, hV, hS, ht⟩ := h x
  exact ⟨hb, hV, ht, hS⟩

/-- Every patch of an interior component boundary contains a
Cantor set of transcendental parameters with a Cremer cycle. -/
theorem MandelbrotInterior.exists_cantor_cremer {c : ℂ} (hc : c ∈ interior mandelbrotSet)
    (hv : IsOpen V)
    (hn : (frontier (connectedComponentIn (interior mandelbrotSet) c) ∩ V).Nonempty) :
    let U := connectedComponentIn (interior mandelbrotSet) c
    ∃ f : (ℕ → Bool) → ℂ, IsClosedEmbedding f ∧ ∀ x,
      f x ∈ frontier U ∧ f x ∈ V ∧ f x ∈ quadraticCremerSet ∧ Transcendental ℚ (f x) := by
  have h := (isJordanCurve_frontier_component hc).1
  exact exists_cantor_subset_of_residual_in isClosed_frontier h.isConnected
    (Set.not_subsingleton_iff.mp h.not_subsingleton) (residual_cremer_frontier_component hc)
    (Algebraic.countable ℚ ℂ) hv hn

end TopologyByExample
