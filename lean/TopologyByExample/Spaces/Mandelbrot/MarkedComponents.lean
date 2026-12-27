/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaPlaneMotion
public import TopologyByExample.Theorems.ComplexDynamics.MarkedSections
public import TopologyByExample.Theorems.PlaneTopology.PlaneMotionSections
public import TopologyByExample.Theorems.DisconnectedDichotomy
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.ComplexDynamics.JuliaSelectionObstruction
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor

/-!
# Connected subsets of marked parameter loci

Outside the Mandelbrot set the filled Julia sets move locally as
a Cantor set. An entire marking can never follow that motion on
any open set, since it would then be bounded on the whole exterior.
Thus all nontrivial connected subsets lie inside the Mandelbrot set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {A : Set ℂ} {c : ℂ}

/-- No continuous marking is bounded on the entire exterior. -/
theorem nonempty_compl_sdiff_quadraticSectionLocus (hg : Continuous g) :
    (mandelbrotSetᶜ \ quadraticSectionLocus g).Nonempty := by
  obtain ⟨b, hb, hn⟩ := exists_escape_on_circle (show (2 : ℝ) < 3 by norm_num) hg.continuousOn
  refine ⟨b, fun hm ↦ ?_, hn⟩
  have h := mem_closedBall.mp (mandelbrotSet_subset hm)
  rw [mem_sphere.mp hb] at h
  norm_num at h

/-- In each exterior chart a holomorphic marking either follows
a label throughout or is bounded on a totally disconnected subset. -/
theorem quadraticSectionLocus_alternatives (hg : Differentiable ℂ g)
    (c : ℂ) (hc : c ∈ mandelbrotSetᶜ) :
    ∃ U, IsOpen U ∧ c ∈ U ∧ (U ⊆ quadraticSectionLocus g ∨
      IsTotallyDisconnected (U ∩ quadraticSectionLocus g)) := by
  have hn : c ∉ frontier mandelbrotSet :=
    fun h ↦ hc (isCompact_mandelbrotSet.isClosed.frontier_subset h)
  obtain ⟨r, hr, -, H, hm, he⟩ := exists_planeMotion_juliaSet hn one_pos
  refine ⟨ball c r, isOpen_ball, mem_ball_self hr, ?_⟩
  rcases hm.exists_label_or_isTotallyDisconnected isOpen_ball (convex_ball _ _).isPreconnected
    (isTotallyDisconnected_filledJuliaSet_of_notMem hc) hg.differentiableOn with ⟨z, hz, ht⟩ | h
  · left
    intro b hb
    change g b ∈ filledJuliaSet b
    rw [ht b hb, ← (he b hb).2.1]
    exact mem_image_of_mem _ hz
  right
  refine fun A ha hA ↦ h A (fun b hb ↦ ⟨(ha hb).1, ?_⟩) hA
  rw [(he b (ha hb).1).2.1]
  exact (ha hb).2

/-- The boundedness locus of an entire marking is locally totally
disconnected at all points of the exterior. -/
theorem exists_totallyDisconnected_patch_quadraticSectionLocus (hg : Differentiable ℂ g)
    (hc : c ∉ mandelbrotSet) :
    ∃ U, IsOpen U ∧ c ∈ U ∧ IsTotallyDisconnected (U ∩ quadraticSectionLocus g) :=
  exists_totallyDisconnected_patch_of_local_alternatives
    isConnected_compl_mandelbrotSet.isPreconnected
    (nonempty_compl_sdiff_quadraticSectionLocus hg.continuous)
    (quadraticSectionLocus_alternatives hg) c hc

/-- All nontrivial connected sets of bounded marked parameters
lie entirely inside the ordinary Mandelbrot set. -/
theorem subset_mandelbrotSet_of_quadraticSectionLocus (hg : Differentiable ℂ g)
    (ha : IsPreconnected A) (hn : A.Nontrivial) (hs : A ⊆ quadraticSectionLocus g) :
    A ⊆ mandelbrotSet := by
  simpa only [compl_compl] using subset_compl_of_local_alternatives
    isConnected_compl_mandelbrotSet.isPreconnected
    (nonempty_compl_sdiff_quadraticSectionLocus hg.continuous)
    (isClosed_quadraticSectionLocus hg.continuous) (quadraticSectionLocus_alternatives hg)
    ha hn hs

/-- Interior stability of an entire marking is possible only over
the interior of the Mandelbrot set. -/
theorem interior_quadraticSectionLocus_subset (hg : Differentiable ℂ g) :
    interior (quadraticSectionLocus g) ⊆ interior mandelbrotSet := by
  refine interior_maximal (fun b hb ↦ ?_) isOpen_interior
  by_contra hn
  obtain ⟨U, hu, hbu, ht⟩ := exists_totallyDisconnected_patch_quadraticSectionLocus hg hn
  have he := interior_eq_empty_of_isTotallyDisconnected ht
  rw [interior_inter, hu.interior_eq] at he
  exact (show (U ∩ interior (quadraticSectionLocus g)).Nonempty from
    ⟨b, hbu, hb⟩).ne_empty he

end TopologyByExample
