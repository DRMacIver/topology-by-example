/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import TauCetiPlane.Analysis.Complex.Conformal.Removability.Circle
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Topology.Piecewise

/-!
# Boundary values on open arcs

A holomorphic function inside or outside a disc, continuous up to the
circle, cannot take an omitted value along an open arc. As in Tau Ceti's
boundary uniqueness argument for bounded discs, the key is removability
across a circle. We glue the omitted value on the other side and use the
identity theorem in a ball straddling the arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Metric Set Topology

namespace TopologyByExample

/-- Let a regular open set have frontier contained in a circle. For a
holomorphic map extending continuously to the frontier, the boundary
fibre over any omitted point has empty relative interior. -/
theorem frontier_subset_closure_sdiff_preimage_of_differentiableOn
    {D : Set ℂ} {F : ℂ → ℂ} {p c : ℂ} {R : ℝ}
    (ho : IsOpen D) (hreg : interior (closure D) ⊆ D)
    (hs : frontier D ⊆ sphere c R) (hfc : ContinuousOn F (closure D))
    (hd : DifferentiableOn ℂ F D) (hp : p ∉ F '' D) :
    frontier D ⊆ closure (frontier D \ F ⁻¹' {p}) := by
  classical
  intro x hx
  by_contra h
  obtain ⟨r, hr, hrx⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl x h
  let G := D.piecewise F (fun _ ↦ p)
  have hgc : ContinuousOn G (ball x r) := by
    refine ContinuousOn.piecewise (fun z hz ↦ ?_) (hfc.mono inter_subset_right)
      continuousOn_const
    by_contra hz'
    exact hrx hz.1 (subset_closure ⟨hz.2, hz'⟩)
  have he : EqOn G F D := D.piecewise_eqOn _ _
  have he' : EqOn G (fun _ ↦ p) (closure D)ᶜ :=
    (D.piecewise_eqOn_compl _ _).mono (compl_subset_compl.mpr subset_closure)
  have hgd : DifferentiableOn ℂ G (ball x r \ sphere c R) := by
    intro z hz
    by_cases hzc : z ∈ closure D
    · have hzD : z ∈ D := by
        by_contra hzD
        exact hz.2 (hs ⟨hzc, fun hi ↦ hzD (interior_subset hi)⟩)
      exact ((hd z hzD).differentiableAt (ho.mem_nhds hzD) |>.congr_of_eventuallyEq
        (he.eventuallyEq_of_mem (ho.mem_nhds hzD))).differentiableWithinAt
    · have hm := isClosed_closure.isOpen_compl.mem_nhds hzc
      exact ((differentiableAt_const p).congr_of_eventuallyEq
        (he'.eventuallyEq_of_mem hm)).differentiableWithinAt
  have ha := (TauCeti.differentiableOn_of_continuousOn_of_differentiableOn_diff_sphere
    isOpen_ball hgc hgd).analyticOnNhd isOpen_ball
  have hxD : x ∈ closure D := hx.1
  have hxD' : x ∈ closure (closure D)ᶜ := by
    rw [closure_compl]
    exact fun hi ↦ hx.2 (ho.interior_eq.symm ▸ hreg hi)
  obtain ⟨w, hw, hw'⟩ := _root_.mem_closure_iff.mp hxD' _ isOpen_ball (mem_ball_self hr)
  obtain ⟨z, hz, hz'⟩ := _root_.mem_closure_iff.mp hxD _ isOpen_ball (mem_ball_self hr)
  have heq := ha.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_const
    (convex_ball _ _).isPreconnected hw
    (he'.eventuallyEq_of_mem (isClosed_closure.isOpen_compl.mem_nhds hw'))
  exact hp ⟨z, hz', (he hz').symm.trans (heq hz)⟩

end TopologyByExample
