/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedComponents
import TopologyByExample.Theorems.CountablePerfectClosure
import Mathlib.Analysis.InnerProductSpace.Basic
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Cantor parameter sets from large markings

The intersection with the ordinary Mandelbrot set controls total
disconnectedness of any entire marked parameter locus. For compact
nonempty loci this gives a criterion for the Cantor topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {z : ℂ}

/-- The ordinary Mandelbrot set detects all connected subsets
of the marked locus with more than one point. -/
theorem isTotallyDisconnected_quadraticSectionLocus_iff (hg : Differentiable ℂ g) :
    IsTotallyDisconnected (quadraticSectionLocus g) ↔
      IsTotallyDisconnected (mandelbrotSet ∩ quadraticSectionLocus g) := by
  refine ⟨fun ht A hA ↦ ht A (hA.trans inter_subset_right), fun ht A hs ha ↦ ?_⟩
  exact (A.subsingleton_or_nontrivial).elim id fun h ↦ ht A
    (subset_inter (subset_mandelbrotSet_of_quadraticSectionLocus hg ha h hs) hs) ha

/-- A compact nonempty marked locus with totally disconnected
intersection with the Mandelbrot set is a Cantor space. -/
theorem homeomorph_cantor_quadraticSectionLocus (hg : Differentiable ℂ g)
    (hk : IsCompact (quadraticSectionLocus g)) (hn : (quadraticSectionLocus g).Nonempty)
    (ht : IsTotallyDisconnected (mandelbrotSet ∩ quadraticSectionLocus g)) :
    Nonempty (quadraticSectionLocus g ≃ₜ (ℕ → Bool)) := by
  have : CompactSpace (quadraticSectionLocus g) := isCompact_iff_compactSpace.mp hk
  have : Nonempty (quadraticSectionLocus g) := hn.to_subtype
  have : TotallyDisconnectedSpace (quadraticSectionLocus g) :=
    totallyDisconnectedSpace_subtype_iff.mpr
      ((isTotallyDisconnected_quadraticSectionLocus_iff hg).mpr ht)
  apply PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
  rintro ⟨x, hx⟩
  exact not_isOpen_singleton_of_preperfect (perfect_quadraticSectionLocus hg).preperfect x hx

/-- The only parameter of modulus two in the Mandelbrot set is
the left endpoint of its real interval. -/
theorem eq_neg_two_of_two_le_norm_of_mem_mandelbrotSet {c : ℂ}
    (hc : c ∈ mandelbrotSet) (h : 2 ≤ ‖c‖) : c = -2 := by
  have h₂ := mem_closedBall_zero_iff.mp (mandelbrotSet_subset hc)
  have hs := mem_mandelbrotSet_iff.mp hc 2
  have hs' : ‖c * (c + 1)‖ ≤ 2 := by
    simpa [quadraticMap, MLC.f, Function.iterate_succ_apply, mul_add, sq] using hs
  rw [norm_mul, le_antisymm h₂ h] at hs'
  have hp := parallelogram_law_with_norm ℂ (c + 1) 1
  rw [add_sub_cancel_right, add_assoc, one_add_one_eq_two, norm_one, le_antisymm h₂ h] at hp
  have hz : ‖c + 2‖ = 0 := by nlinarith [norm_nonneg (c + 1), norm_nonneg (c + 2)]
  exact eq_neg_of_add_eq_zero_left (norm_eq_zero.mp hz)

/-- If a starting point on or outside the radius-two circle is
bounded for a parameter in the Mandelbrot set, that parameter is minus two. -/
theorem eq_neg_two_of_large_mark {c : ℂ} (hc : c ∈ mandelbrotSet) (hz : 2 ≤ ‖z‖)
    (hb : c ∈ markedMandelbrotSet z) : c = -2 := by
  refine eq_neg_two_of_two_le_norm_of_mem_mandelbrotSet hc ?_
  by_contra! hn
  have h := mem_filledJuliaSet_iff.mp (show z ∈ filledJuliaSet c from hb) 1
  change ‖z ^ 2 + c‖ ≤ max 2 ‖c‖ at h
  rw [max_eq_left hn.le] at h
  have ht := norm_sub_le (z ^ 2 + c) c
  rw [add_sub_cancel_right, norm_pow] at ht
  nlinarith

/-- Every marking on or outside the circle of radius two gives
a Cantor set of parameters. -/
theorem homeomorph_cantor_markedMandelbrotSet (hz : 2 ≤ ‖z‖) :
    Nonempty (markedMandelbrotSet z ≃ₜ (ℕ → Bool)) := by
  refine homeomorph_cantor_quadraticSectionLocus (differentiable_const z)
    (isCompact_markedMandelbrotSet z) (nonempty_markedMandelbrotSet z) ?_
  intro A hs _ c hc d hd
  exact (eq_neg_two_of_large_mark (hs hc).1 hz (hs hc).2).trans
    (eq_neg_two_of_large_mark (hs hd).1 hz (hs hd).2).symm

end TopologyByExample
