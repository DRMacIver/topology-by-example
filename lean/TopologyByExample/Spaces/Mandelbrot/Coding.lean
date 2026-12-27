/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
import TopologyByExample.Theorems.ComplexDynamics.TuningCantor
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import Mathlib.Data.Nat.Prime.Defs

/-!
# Binary itineraries on the Mandelbrot boundary

Use letters of periods two and three. In every copy, their
infinite words give a Cantor set consisting entirely of infinitely
renormalisable parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function MLC

namespace TopologyByExample

/-- Every infinitely renormalisable parameter belongs to the frontier. -/
theorem mem_frontier_mandelbrotSet_of_infRen {c : M} (hc : mandelbrotTuning.InfRen c) :
    (c : ℂ) ∈ frontier mandelbrotSet :=
  Tuning.mem_frontier_of_infRen plane_schottky mapsTo_centres_mandelbrotTuning
    tendsto_diam_mandelbrot_copies hc

/-- Distinct prime periods give two distinct tuning letters. -/
theorem exists_ne_mandelbrotTuning : ∃ i j : mandelbrotTuning.P, i ≠ j := by
  obtain ⟨i, hi⟩ := exists_mandelbrot_letter_of_prime Nat.prime_two
  obtain ⟨j, hj⟩ := exists_mandelbrot_letter_of_prime Nat.prime_three
  refine ⟨i, j, fun he ↦ ?_⟩
  rw [he, hj] at hi
  contradiction

/-- There is a Cantor set of infinitely renormalisable parameters in
each neighbourhood of any infinitely renormalisable parameter. -/
theorem exists_cantor_of_infRen {c : M} (hc : mandelbrotTuning.InfRen c)
    {U : Set ℂ} (hu : U ∈ 𝓝 (c : ℂ)) :
    ∃ F : (ℕ → Bool) → MandelbrotBoundary, IsClosedEmbedding F ∧
      ∀ x, (F x : ℂ) ∈ U ∧ ∃ z : M, mandelbrotTuning.InfRen z ∧ (z : ℂ) = F x := by
  obtain ⟨i, j, hij⟩ := exists_ne_mandelbrotTuning
  exact Tuning.exists_embedding_in_nhds plane_schottky mapsTo_centres_mandelbrotTuning
    tendsto_diam_mandelbrot_copies hij hc hu

/-- A closed copy of Cantor space on the Mandelbrot boundary. -/
theorem MandelbrotBoundary.exists_cantor :
    ∃ F : (ℕ → Bool) → MandelbrotBoundary, IsClosedEmbedding F ∧
      ∀ x, ∃ z : M, mandelbrotTuning.InfRen z ∧ (z : ℂ) = F x := by
  obtain ⟨i, j, hij⟩ := exists_ne_mandelbrotTuning
  let ι : Bool → mandelbrotTuning.P := fun b ↦ if b then i else j
  have hi : Injective ι := Bool.injective_iff.mpr hij.symm
  obtain ⟨F, hF, he⟩ := Tuning.exists_embedding_in_copy plane_schottky
    mapsTo_centres_mandelbrotTuning tendsto_diam_mandelbrot_copies hi []
  refine ⟨F, hF, fun x ↦ ?_⟩
  obtain ⟨z, _, hz⟩ := he x
  exact ⟨z, hz⟩

end TopologyByExample
