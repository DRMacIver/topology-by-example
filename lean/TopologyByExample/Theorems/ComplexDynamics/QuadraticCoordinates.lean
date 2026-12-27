/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics

/-!
# Real coordinates for quadratic orbits

The max norm on a product need not agree with the complex norm. We use the real-linear
homeomorphism of the planes and compare the squared Euclidean norms of the iterates
directly, without changing the bornology of either space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- For a family of complex numbers, a uniform bound on the sum of the
squares of the coordinates is equivalent to boundedness. -/
theorem isBounded_range_complex_iff {ι : Type*} (z : ι → ℂ) :
    Bornology.IsBounded (range z) ↔ ∃ M : ℝ, ∀ i, (z i).re ^ 2 + (z i).im ^ 2 ≤ M := by
  rw [isBounded_iff_forall_norm_le]
  have he (i : ι) : (z i).re ^ 2 + (z i).im ^ 2 = ‖z i‖ ^ 2 := by
    linarith only [Complex.sq_norm_sub_sq_re (z i)]
  constructor
  · rintro ⟨R, h⟩
    exact ⟨R ^ 2, fun i ↦ (he i).le.trans
      (pow_le_pow_left₀ (norm_nonneg _) (h _ (mem_range_self i)) 2)⟩
  · rintro ⟨M, h⟩
    refine ⟨M + 1, ?_⟩
    rintro _ ⟨i, rfl⟩
    linarith only [he i, h i, sq_nonneg (‖z i‖ - 1 / 2)]

/-- The critical orbit in Cartesian coordinates. These are the only two equations
needed of a real-coordinate implementation. -/
structure IsQuadraticCriticalOrbit (q : ℝ × ℝ → ℕ → ℝ × ℝ) : Prop where
  /-- The initial point is the critical point. -/
  zero : ∀ c, q c 0 = (0, 0)
  /-- Square the last point and add the parameter. -/
  succ : ∀ c n, q c (n + 1) =
    ((q c n).1 ^ 2 - (q c n).2 ^ 2 + c.1, 2 * (q c n).1 * (q c n).2 + c.2)

namespace IsQuadraticCriticalOrbit

variable {q : ℝ × ℝ → ℕ → ℝ × ℝ}

/-- The two descriptions give identical real and imaginary parts at each finite time. -/
theorem apply (h : IsQuadraticCriticalOrbit q) (c : ℂ) (n : ℕ) :
    q (c.re, c.im) n = (((quadraticMap c)^[n] 0).re, ((quadraticMap c)^[n] 0).im) := by
  induction n with
  | zero => rw [h.zero]; rfl
  | succ n ih =>
    rw [h.succ, ih, iterate_succ_apply']
    simp only [quadraticMap, MLC.f, pow_two, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Prod.mk.injEq]
    exact ⟨trivial, by ring⟩

/-- Change coordinates in the parameter plane and restrict to the two bounded loci. -/
noncomputable def homeomorph (h : IsQuadraticCriticalOrbit q) :
    mandelbrotSet ≃ₜ {c : ℝ × ℝ | ∃ M : ℝ, ∀ n, (q c n).1 ^ 2 + (q c n).2 ^ 2 ≤ M} :=
  Complex.equivRealProdCLM.toHomeomorph.subtype fun c ↦ by
    change c ∈ mandelbrotSet ↔
      ∃ M : ℝ, ∀ n, (q (c.re, c.im) n).1 ^ 2 + (q (c.re, c.im) n).2 ^ 2 ≤ M
    rw [mem_mandelbrotSet_iff_isBounded, isBounded_range_complex_iff]
    simp only [h.apply]

end IsQuadraticCriticalOrbit

end TopologyByExample
