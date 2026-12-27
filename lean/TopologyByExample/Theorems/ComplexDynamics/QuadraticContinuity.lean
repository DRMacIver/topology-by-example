/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSemicontinuity
public import Mathlib.Topology.MetricSpace.Closeds
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor

/-!
# Hausdorff continuity of quadratic Julia sets

When there is no bounded Fatou domain, lower semicontinuity
of the Julia set meets upper semicontinuity of the filled Julia
set. Conversely at a boundary parameter simultaneous continuity
of the two compact sets forces them to agree by approximation
from the escape locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Set TopologicalSpace Topology

namespace TopologyByExample

variable {c : ℂ}

/-- The Julia set as a point of the Hausdorff metric space of
nonempty compact sets. -/
noncomputable def quadraticJuliaCompact (c : ℂ) : NonemptyCompacts ℂ :=
  ⟨⟨juliaSet c, isCompact_juliaSet c⟩, (nontrivial_juliaSet c).nonempty⟩

/-- The filled Julia set as a point of the same space. -/
noncomputable def quadraticFilledJuliaCompact (c : ℂ) : NonemptyCompacts ℂ :=
  ⟨⟨filledJuliaSet c, isCompact_filledJuliaSet c⟩, nonempty_filledJuliaSet c⟩

/-- The Julia set lies in the filled Julia set. -/
theorem juliaSet_subset_filledJuliaSet (c : ℂ) : juliaSet c ⊆ filledJuliaSet c :=
  (isCompact_filledJuliaSet c).isClosed.frontier_subset

/-- Equality of Julia and filled Julia sets means exactly the absence
of an interior. -/
theorem juliaSet_eq_filledJuliaSet_iff :
    juliaSet c = filledJuliaSet c ↔ interior (filledJuliaSet c) = ∅ := by
  rw [juliaSet, frontier, (isCompact_filledJuliaSet c).isClosed.closure_eq]
  constructor
  · intro h
    exact eq_empty_iff_forall_notMem.mpr fun z hz ↦
      (h.ge (interior_subset hz)).2 hz
  · rintro h
    rw [h, sdiff_empty]

/-- Simultaneous continuity of both compact sets in the Hausdorff
metric whenever they agree. -/
theorem continuousAt_quadraticJuliaCompact_of_eq (h : juliaSet c = filledJuliaSet c) :
    ContinuousAt quadraticJuliaCompact c ∧ ContinuousAt quadraticFilledJuliaCompact c := by
  have ha (U : Set ℂ) (hu : IsOpen U) (hU : (juliaSet c ∩ U).Nonempty) :
      ∀ᶠ b in 𝓝 c, (juliaSet b ∩ U).Nonempty :=
    (isOpen_setOf_juliaSet_inter_nonempty hu).mem_nhds hU
  have hb (U : Set ℂ) (hu : IsOpen U) (hU : juliaSet c ⊆ U) :
      ∀ᶠ b in 𝓝 c, filledJuliaSet b ⊆ U :=
    (isOpen_setOf_filledJuliaSet_subset hu).mem_nhds
      (show filledJuliaSet c ⊆ U by rw [← h]; exact hU)
  constructor
  · exact tendsto_nonemptyCompacts_of_between
      (Eventually.of_forall fun b ↦ ⟨Subset.rfl, juliaSet_subset_filledJuliaSet b⟩) ha hb
  · have he : quadraticJuliaCompact c = quadraticFilledJuliaCompact c := SetLike.coe_injective h
    rw [ContinuousAt, ← he]
    exact tendsto_nonemptyCompacts_of_between
      (Eventually.of_forall fun b ↦ ⟨juliaSet_subset_filledJuliaSet b, Subset.rfl⟩) ha hb

/-- On the Mandelbrot boundary the converse holds. Simultaneous
continuity is equivalent to having no bounded Fatou domain. -/
theorem continuousAt_quadraticJuliaCompact_iff_of_mem_frontier
    (hc : c ∈ frontier mandelbrotSet) :
    ContinuousAt quadraticJuliaCompact c ∧ ContinuousAt quadraticFilledJuliaCompact c ↔
      interior (filledJuliaSet c) = ∅ := by
  rw [← juliaSet_eq_filledJuliaSet_iff]
  refine ⟨fun ⟨hj, hk⟩ ↦ ?_, continuousAt_quadraticJuliaCompact_of_eq⟩
  rw [frontier_eq_closure_inter_closure] at hc
  have he : ∃ᶠ b in 𝓝 c, quadraticJuliaCompact b = quadraticFilledJuliaCompact b :=
    (mem_closure_iff_frequently.mp hc.2).mono fun b hb ↦
      SetLike.coe_injective (juliaSet_eq_filledJuliaSet_of_notMem hb)
  exact congrArg (fun K : NonemptyCompacts ℂ ↦ (K : Set ℂ))
    (tendsto_nhds_unique_of_frequently_eq hj hk he)

/-- On the escape locus the common compact set varies continuously. -/
theorem continuousAt_quadraticJuliaCompact_of_notMem (hc : c ∉ mandelbrotSet) :
    ContinuousAt quadraticJuliaCompact c ∧ ContinuousAt quadraticFilledJuliaCompact c :=
  continuousAt_quadraticJuliaCompact_of_eq (juliaSet_eq_filledJuliaSet_of_notMem hc)

end TopologyByExample
