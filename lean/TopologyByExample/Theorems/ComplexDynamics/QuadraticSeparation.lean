/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCompactFamilies
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.CompactFibreBounds
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Uniform Hausdorff separation of the two quadratic families

Julia sets contain opposite pairs. Every marked parameter set is
confined to a disc centred at the negative square of the mark, with
radius growing only linearly. For large marks this forces separation.
For bounded marks use compactness and the rigidity theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TopologicalSpace

namespace TopologyByExample

variable {z c : ℂ} {A B : NonemptyCompacts ℂ}

/-- Opposite points have identical images, so membership in the Julia
set is invariant under a half turn. -/
theorem neg_mem_juliaSet_iff : -z ∈ juliaSet c ↔ z ∈ juliaSet c := by
  rw [← quadraticMap_mem_juliaSet_iff, ← quadraticMap_mem_juliaSet_iff (z := z)]
  simp only [quadraticMap, MLC.f, neg_sq]

/-- The parameter set of a mark has a linear radius about a quadratic centre. -/
theorem norm_add_sq_le_of_mem_markedMandelbrotSet (h : c ∈ markedMandelbrotSet z) :
    ‖c + z ^ 2‖ ≤ max 4 (2 * ‖z‖) := by
  rw [add_comm]
  exact norm_le_of_mem_markedMandelbrotSet h
    (map_mem_boundedOrbitSet_iff (f := quadraticMap c) (x := z) |>.mpr h)

/-- A compactum containing opposite points can be within unit
Hausdorff distance of a marked compactum only for a bounded mark. -/
theorem norm_mark_lt_three_of_dist_lt_one {w : ℂ} (hw : w ∈ A) (hn : -w ∈ A)
    (hb : (B : Set ℂ) ⊆ markedMandelbrotSet z) (hd : dist A B < 1) : ‖z‖ < 3 := by
  have hl (a : ℂ) (ha : a ∈ A) : ‖a + z ^ 2‖ < 1 + max 4 (2 * ‖z‖) := by
    obtain ⟨b, h, he⟩ := exists_mem_dist_lt_of_dist_nonemptyCompacts_lt ha hd
    rw [dist_comm, dist_eq_norm] at he
    have hh := (norm_add_le (a - b) (b + z ^ 2)).trans_lt
      (add_lt_add_of_lt_of_le he (norm_add_sq_le_of_mem_markedMandelbrotSet (hb h)))
    rwa [← add_assoc, sub_add_cancel] at hh
  have ht := (norm_add_le (w + z ^ 2) (-w + z ^ 2)).trans_lt
    (add_lt_add (hl _ hw) (hl _ hn))
  rw [show w + z ^ 2 + (-w + z ^ 2) = 2 * z ^ 2 by ring, norm_mul, Complex.norm_ofNat,
    norm_pow] at ht
  by_contra! h
  rw [max_eq_right (by linarith)] at ht
  nlinarith

/-- Marked compacta close to the Julia family stay in one fixed bounded disc. -/
theorem subset_closedBall_of_dist_quadraticJuliaFamily_lt_one (ha : A ∈ quadraticJuliaFamily)
    (hb : B ∈ markedMandelbrotFamily) (hd : dist A B < 1) :
    (B : Set ℂ) ⊆ closedBall 0 18 := by
  obtain ⟨c, -, hc, -⟩ := ha
  obtain ⟨z, -, -, hz⟩ := hb
  obtain ⟨w, hw⟩ := (nontrivial_juliaSet c).nonempty
  have ht := norm_mark_lt_three_of_dist_lt_one (hc hw) (hc (neg_mem_juliaSet_iff.mpr hw)) hz hd
  intro b h
  rw [mem_closedBall_zero_iff]
  exact (norm_parameter_le_of_mem_filledJuliaSet (z := z) (hz h)).trans
    (max_le (by norm_num) (by nlinarith [norm_nonneg z]))

/-- One positive lower bound separates every Julia compactum from
every marked compactum, including all partial fillings. -/
theorem exists_pos_le_dist_quadratic_families :
    ∃ δ : ℝ, 0 < δ ∧ ∀ A ∈ quadraticJuliaFamily, ∀ B ∈ markedMandelbrotFamily, δ ≤ dist A B := by
  have hk := (NonemptyCompacts.isCompact_subsets_of_isCompact
    (isCompact_closedBall (0 : ℂ) 18)).inter_right isClosed_markedMandelbrotFamily
  obtain ⟨δ, hd, hs⟩ := hk.exists_thickening_subset_open isClosed_quadraticJuliaFamily.isOpen_compl
    (fun _ h hn ↦ disjoint_left.mp disjoint_quadraticJuliaFamily_markedMandelbrotFamily hn h.2)
  refine ⟨min 1 δ, lt_min one_pos hd, fun A ha B hb ↦ le_of_not_gt fun h ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp h
  exact hs (mem_thickening_iff.mpr
    ⟨B, ⟨subset_closedBall_of_dist_quadraticJuliaFamily_lt_one ha hb h₁, hb⟩, h₂⟩) ha

end TopologyByExample
