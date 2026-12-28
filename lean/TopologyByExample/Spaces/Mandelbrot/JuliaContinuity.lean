/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Hyperbolicity
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticContinuity
public import TopologyByExample.Theorems.ComplexDynamics.JuliaSections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTrapping
import TopologyByExample.Theorems.InteriorStability
import TopologyByExample.Spaces.Mandelbrot.ResidualInterior

/-!
# Continuity and discontinuity of the quadratic Julia sets

Off the Mandelbrot boundary expansion guarantees stable interior
points. On the boundary, nearby Julia sets pass through each point
of the filled set. This gives an exact classification of continuity
of the Julia-set map in the Hausdorff metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {c z : ℂ}

/-- An expanding parameter is a point of continuity for both the
Julia set and the filled Julia set. -/
theorem IsExpandingQuadratic.continuousAt_juliaSets (hc : IsExpandingQuadratic c) :
    ContinuousAt quadraticJuliaCompact c ∧ ContinuousAt quadraticFilledJuliaCompact c := by
  refine continuousAt_nonemptyCompacts_of_stable_interior (fun _ ↦ rfl) ?_ ?_
    (fun _ h ↦ hc.mem_interior_family h)
  · exact fun _ ho h ↦ (isOpen_setOf_juliaSet_inter_nonempty ho).mem_nhds h
  · exact fun _ ho h ↦ (isOpen_setOf_filledJuliaSet_subset ho).mem_nhds h

/-- Continuity off the Mandelbrot boundary. -/
theorem continuousAt_juliaSets_of_notMem_frontier (hc : c ∉ frontier mandelbrotSet) :
    ContinuousAt quadraticJuliaCompact c ∧ ContinuousAt quadraticFilledJuliaCompact c :=
  (isExpandingQuadratic_iff_notMem_frontier.mpr hc).continuousAt_juliaSets

/-- At a point of Hausdorff continuity every point lying on Julia
sets for arbitrarily nearby parameters lies on the given Julia set. -/
theorem mem_juliaSet_of_mem_closure_of_continuousAt
    (hc : ContinuousAt quadraticJuliaCompact c) (h : c ∈ closure {b | z ∈ juliaSet b}) :
    z ∈ juliaSet c := by
  by_contra hn
  have ho := NonemptyCompacts.isOpen_subsets_of_isOpen
    (isOpen_compl_singleton (x := z))
  have hs : (quadraticJuliaCompact c : Set ℂ) ⊆ {z}ᶜ := by
    rintro w hw rfl
    exact hn hw
  obtain ⟨b, hb, hbz⟩ := mem_closure_iff_nhds.mp h _ (hc.preimage_mem_nhds (ho.mem_nhds hs))
  exact hb hbz rfl

/-- The Julia-set map is Hausdorff-continuous exactly off the
Mandelbrot boundary and at boundary parameters with empty filled
interior. -/
theorem continuousAt_quadraticJuliaCompact_iff :
    ContinuousAt quadraticJuliaCompact c ↔
      c ∉ frontier mandelbrotSet ∨ interior (filledJuliaSet c) = ∅ := by
  constructor
  · intro hj
    by_cases hc : c ∈ frontier mandelbrotSet
    · right
      apply juliaSet_eq_filledJuliaSet_iff.mp
      exact (juliaSet_subset_filledJuliaSet c).antisymm fun _ hz ↦
        mem_juliaSet_of_mem_closure_of_continuousAt hj
          (mem_closure_setOf_mem_juliaSet_of_mem_frontier hc hz)
    · exact Or.inl hc
  · rintro (hc | he)
    · exact (continuousAt_juliaSets_of_notMem_frontier hc).1
    · exact (continuousAt_quadraticJuliaCompact_of_eq
        (juliaSet_eq_filledJuliaSet_iff.mpr he)).1

/-- Continuity of the Julia set implies continuity of the filled set. -/
theorem continuousAt_quadraticFilledJuliaCompact_of_continuousAt
    (hc : ContinuousAt quadraticJuliaCompact c) : ContinuousAt quadraticFilledJuliaCompact c := by
  rcases continuousAt_quadraticJuliaCompact_iff.mp hc with h | h
  · exact (continuousAt_juliaSets_of_notMem_frontier h).2
  · exact (continuousAt_quadraticJuliaCompact_of_eq
      (juliaSet_eq_filledJuliaSet_iff.mpr h)).2

/-- For a generic boundary parameter, both compact sets are continuous
even with respect to unrestricted perturbations in the plane. -/
theorem MandelbrotBoundary.residual_continuousAt_juliaSets :
    ∀ᶠ b : MandelbrotBoundary in residual _,
      ContinuousAt quadraticJuliaCompact b.val ∧ ContinuousAt quadraticFilledJuliaCompact b.val :=
  residual_juliaSet_eq_filledJuliaSet.mono fun _ h ↦ continuousAt_quadraticJuliaCompact_of_eq h

end TopologyByExample
