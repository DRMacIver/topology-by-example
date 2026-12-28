/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepellingBranches
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoincidences
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor

/-!
# Julia sets passing through a prescribed point

Keep the starting point fixed and vary the parameter. On the
boundary of the parameters retaining that point, Schottky's theorem
forces its orbit to hit a repelling point of period one or two at
nearby parameters. On the boundary of the Mandelbrot set, every
point in the filled Julia set belongs to Julia sets at arbitrarily
nearby parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

/-- The parameter locus on which a specified starting point
has bounded orbit. The marked point zero gives the Mandelbrot set. -/
def markedMandelbrotSet (z : ℂ) : Set ℂ := {c | z ∈ filledJuliaSet c}

/-- The critical marking recovers the usual parameter set. -/
theorem markedMandelbrotSet_zero : markedMandelbrotSet 0 = mandelbrotSet := rfl

variable {c z : ℂ}

/-- All marked parameter loci are closed. -/
theorem isClosed_markedMandelbrotSet (z : ℂ) : IsClosed (markedMandelbrotSet z) :=
  isClosed_setOf_mem_filledJuliaSet z

/-- A point belongs to the Julia set if any one of its iterates does. -/
theorem iterate_quadraticMap_mem_juliaSet_iff (n : ℕ) :
    (quadraticMap c)^[n] z ∈ juliaSet c ↔ z ∈ juliaSet c := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', quadraticMap_mem_juliaSet_iff, ih]

/-- At the boundary of a marked locus one can approximate the
parameter by ones where the marked point is in the Julia set
and eventually lands on a short repelling cycle. -/
theorem mem_closure_short_repelling_of_mem_frontier_markedMandelbrotSet
    (hc : c ∈ frontier (markedMandelbrotSet z)) :
    c ∈ closure {b | z ∈ juliaSet b ∧ ∃ n p : ℕ, (p = 1 ∨ p = 2) ∧
      IsPeriodicPt (quadraticMap b) p ((quadraticMap b)^[n] z) ∧
        1 < ‖deriv ((quadraticMap b)^[p]) ((quadraticMap b)^[n] z)‖} := by
  obtain ⟨p, hp, U, hu, g, hg, h⟩ := exists_repelling_julia_targets c
  refine mem_closure_of_frontier_boundedLocus (F := fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] z)
    plane_schottky hu (fun n ↦ (differentiable_quadraticMap_parameter z n).differentiableOn)
    hg hg.neg (fun b hb ↦ (h b hb).2.2.2.2) ?_
    ((isClosed_markedMandelbrotSet z).frontier_subset hc) hc
  intro b hb n hn
  obtain ⟨ht, he, hj, hj', -⟩ := h b hb
  constructor
  · rw [← iterate_quadraticMap_mem_juliaSet_iff n]
    exact hn.elim (fun h₁ ↦ h₁.symm ▸ hj) (fun h₂ ↦ h₂.symm ▸ hj')
  · rcases hn with hn | hn
    · exact ⟨n, p, hp, by rw [hn]; exact ht, by rw [hn]; exact he⟩
    have hnext : quadraticMap b ((quadraticMap b)^[n] z) = quadraticMap b (g b) := by
      rw [hn]
      exact congrArg (· + b) (neg_sq _)
    have hper : (quadraticMap b)^[p] ((quadraticMap b)^[n] z) = g b := by
      have hpos : 0 < p := by rcases hp with rfl | rfl <;> decide
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
      rw [iterate_succ_apply, hnext, ← iterate_succ_apply (quadraticMap b) k]
      exact ht
    refine ⟨p + n, p, hp, ?_⟩
    rw [iterate_add_apply, hper]
    exact ⟨ht, he⟩

/-- Each prescribed point of a filled Julia set over the
Mandelbrot boundary belongs, without being moved, to Julia sets
over arbitrarily nearby parameters. -/
theorem mem_closure_setOf_mem_juliaSet_of_mem_frontier
    (hc : c ∈ frontier mandelbrotSet) (hz : z ∈ filledJuliaSet c) :
    c ∈ closure {b | z ∈ juliaSet b} := by
  by_cases hi : c ∈ interior (markedMandelbrotSet z)
  · rw [frontier_eq_closure_inter_closure] at hc
    rw [mem_closure_iff_nhds]
    intro V hv
    obtain ⟨b, ⟨hb, hbz⟩, hn⟩ := mem_closure_iff_nhds.mp hc.2 _
      (inter_mem hv (mem_interior_iff_mem_nhds.mp hi))
    exact ⟨b, hb, show z ∈ juliaSet b by rw [juliaSet_eq_filledJuliaSet_of_notMem hn]; exact hbz⟩
  · refine closure_mono ?_
      (mem_closure_short_repelling_of_mem_frontier_markedMandelbrotSet
        (z := z) ⟨subset_closure hz, hi⟩)
    exact fun _ h ↦ h.1

end TopologyByExample
