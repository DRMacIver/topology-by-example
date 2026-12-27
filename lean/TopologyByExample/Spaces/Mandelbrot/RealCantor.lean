/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity
public import TopologyByExample.Spaces.Mandelbrot.TuningAccess
public import Mathlib.Algebra.AlgebraicCard
import Mathlib.Data.Nat.Prime.Defs

/-!
# Cantor sets of real boundary parameters with two external rays

Real tunings of periods two and three give the two symbols. Removing
a countable set of parameters still permits a closed Cantor subset.
In particular one may remove every algebraic number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MLC

namespace TopologyByExample

/-- The real parameters with two accesses contain a Cantor set
disjoint from any prescribed countable set. Its points are infinitely
renormalisable and disconnect both the set and its boundary. -/
theorem exists_mandelbrot_cantor_two_rays {D : Set ℝ} (hd : D.Countable) :
    ∃ f : (ℕ → Bool) → ℝ, IsClosedEmbedding f ∧ ∀ x,
      f x ∉ D ∧ (f x : ℂ) ∈ frontier mandelbrotSet ∧
      ¬IsPreconnected (mandelbrotSet \ {(f x : ℂ)}) ∧
      ¬IsPreconnected (frontier mandelbrotSet \ {(f x : ℂ)}) ∧
      (parameterRays (f x)).encard = 2 ∧
      ∃ z : M, mandelbrotTuning.InfRen z ∧ (z : ℂ) = f x := by
  obtain ⟨i, hp, hi⟩ := exists_real_mandelbrot_letter_of_prime Nat.prime_two
  obtain ⟨j, hq, hj⟩ := exists_real_mandelbrot_letter_of_prime Nat.prime_three
  have hij : i ≠ j := by
    rintro rfl
    rw [hq] at hp
    contradiction
  exact Tuning.exists_real_cantor_two_rays tendsto_diam_mandelbrot_copies
    mapsTo_centres_mandelbrotTuning hij hi hj hd

/-- There is a Cantor set of transcendental real parameters where
exactly two external rays land and deletion leaves two components. -/
theorem exists_transcendental_mandelbrot_cut_points :
    ∃ f : (ℕ → Bool) → ℝ, IsClosedEmbedding f ∧ ∀ x,
      Transcendental ℚ (f x) ∧ (f x : ℂ) ∈ frontier mandelbrotSet ∧
      (parameterRays (f x)).encard = 2 ∧
      (connectedComponentIn (mandelbrotSet \ {(f x : ℂ)}) ''
        (mandelbrotSet \ {(f x : ℂ)})).encard = 2 := by
  obtain ⟨f, hf, h⟩ := exists_mandelbrot_cantor_two_rays (Algebraic.countable ℚ ℝ)
  refine ⟨f, hf, fun x ↦ ?_⟩
  obtain ⟨hn, hb, -, -, ht, -⟩ := h x
  exact ⟨hn, hb, ht, two_components_of_two_parameterRays hb ht⟩

end TopologyByExample
