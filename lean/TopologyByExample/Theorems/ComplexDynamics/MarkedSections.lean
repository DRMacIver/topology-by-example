/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedParameters
public import TopologyByExample.Theorems.ComplexDynamics.MissedJuliaSections
import TopologyByExample.Theorems.ComplexDynamics.LateCoincidences
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia

/-!
# Late visits for holomorphic markings

At a boundary parameter of a marked boundedness locus we find
nearby parameters with an eventually periodic marked Julia point.
The orbit can be made to visit any prescribed open part of the
central Julia set after any prescribed time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

/-- Parameters where the point specified by a marking has bounded orbit. -/
def quadraticSectionLocus (g : ℂ → ℂ) : Set ℂ := {b | g b ∈ filledJuliaSet b}

variable {c z : ℂ} {g : ℂ → ℂ} {U V : Set ℂ}

/-- Constant markings give the individual marked parameter sets. -/
theorem quadraticSectionLocus_const (z : ℂ) :
    quadraticSectionLocus (fun _ ↦ z) = markedMandelbrotSet z := rfl

/-- A continuous marking has a closed boundedness locus. -/
theorem isClosed_quadraticSectionLocus (hg : Continuous g) : IsClosed (quadraticSectionLocus g) :=
  isClosed_graph_filledJuliaSet.preimage (continuous_id.prodMk hg)

/-- An iterate of a holomorphic marking varies holomorphically. -/
theorem differentiableOn_iterate_quadraticSection (hg : DifferentiableOn ℂ g U) (n : ℕ) :
    DifferentiableOn ℂ (fun b ↦ (quadraticMap b)^[n] (g b)) U := by
  induction n with
  | zero => exact hg
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact (ih.pow 2).add differentiableOn_id

/-- Nearby distinct parameters with a late visit to an open set
meeting the Julia set and a marked orbit eventually of period dividing two. -/
theorem exists_late_quadraticSection_visit (hu : U ∈ 𝓝 c) (hg : DifferentiableOn ℂ g U)
    (hc : c ∈ quadraticSectionLocus g) (hf : c ∈ frontier (quadraticSectionLocus g))
    (hv : IsOpen V) (hj : (juliaSet c ∩ V).Nonempty) (N : ℕ) :
    ∃ b ∈ U, b ≠ c ∧ g b ∈ juliaSet b ∧
      (∃ j ≥ N, (quadraticMap b)^[j] (g b) ∈ V) ∧
      ∃ n, IsPeriodicPt (quadraticMap b) 2 ((quadraticMap b)^[n] (g b)) := by
  obtain ⟨W, hw, a, d, ha, hd, hs, hm, ht⟩ :=
    exists_pair_julia_sections_avoiding_orbit (g c) hv hj
  obtain ⟨b, ⟨hb, hb'⟩, hne, j, hj', he⟩ :=
    exists_coincidence_outside_of_frontier_boundedLocus
      (F := fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b)) plane_schottky (inter_mem hu hw)
      (fun n ↦ (differentiableOn_iterate_quadraticSection hg n).mono inter_subset_left)
      (ha.mono inter_subset_right) (hd.mono inter_subset_right)
      (fun b h ↦ hs b h.2) hm hc hf (finite_Iio N)
  obtain ⟨⟨h₁, h₂⟩, n, h₃⟩ := ht b hb' ((quadraticMap b)^[j] (g b)) he
  exact ⟨b, hb, hne, (iterate_quadraticMap_mem_juliaSet_iff j).mp h₁,
    ⟨j, le_of_not_gt hj', h₂⟩, n + j, by rw [iterate_add_apply]; exact h₃⟩

/-- The marked boundedness locus of any entire section has no
isolated points, including at parameters where the section is active. -/
theorem perfect_quadraticSectionLocus (hg : Differentiable ℂ g) :
    Perfect (quadraticSectionLocus g) := by
  refine ⟨isClosed_quadraticSectionLocus hg.continuous, preperfect_iff_nhds.mpr ?_⟩
  intro c hc U hu
  by_cases hi : c ∈ interior (quadraticSectionLocus g)
  · obtain ⟨b, ⟨hb, hb'⟩, hn⟩ := preperfect_iff_nhds.mp isOpen_interior.preperfect c hi U hu
    exact ⟨b, ⟨hb, interior_subset hb'⟩, hn⟩
  obtain ⟨b, hb, hn, hj, -⟩ := exists_late_quadraticSection_visit hu hg.differentiableOn hc
    ⟨subset_closure hc, hi⟩ isOpen_univ ((nontrivial_juliaSet c).nonempty.mono
      (subset_inter Subset.rfl (subset_univ _))) 0
  exact ⟨b, ⟨hb, (isCompact_filledJuliaSet b).isClosed.frontier_subset hj⟩, hn⟩

/-- No marked Mandelbrot set has isolated points. -/
theorem perfect_markedMandelbrotSet (z : ℂ) : Perfect (markedMandelbrotSet z) :=
  perfect_quadraticSectionLocus (differentiable_const z)

end TopologyByExample
