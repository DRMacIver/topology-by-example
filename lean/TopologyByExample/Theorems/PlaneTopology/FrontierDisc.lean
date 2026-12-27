/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierExtension
public import TopologyByExample.Theorems.PlaneTopology.FrontierTrace
import TauCetiPlane.Analysis.Complex.Conformal.ShortCrosscut
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Carathéodory extension from the disc

For a bounded conformal image of the disc, local connectedness of the
complement suffices for continuous extension to the circle. The proof
combines the length–area estimate for short crosscuts with the small-cut
criterion for a planar domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti Topology

namespace TopologyByExample

variable {φ : ℂ → ℂ}

/-- A bounded conformal map of the disc extends to the circle when its
image has locally connected complement. The extension takes the circle
onto the whole frontier. -/
theorem exists_continuousOn_closedBall_eqOn_of_locallyConnectedSpace_compl
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1))
    (hb : IsBounded (φ '' ball 0 1)) [LocallyConnectedSpace ↥((φ '' ball 0 1)ᶜ)] :
    ∃ F : ℂ → ℂ, ContinuousOn F (closedBall 0 1) ∧ EqOn F φ (ball 0 1) ∧
      F '' sphere 0 1 = frontier (φ '' ball 0 1) := by
  have hf : IsCompact (frontier (φ '' ball 0 1)) :=
    hb.isCompact_closure.of_isClosed_subset isClosed_frontier frontier_subset_closure
  have hext := exists_continuousOn_closure_eqOn_of_small_crosscuts isOpen_ball
    (convex_ball (0 : ℂ) 1).isPreconnected hd.continuousOn hi
    (fun _ hs ho ↦ isOpen_image_of_differentiableOn_of_injOn ho (hd.mono hs) (hi.mono hs)) hf
  have he : ∃ F : ℂ → ℂ, ContinuousOn F (closedBall 0 1) ∧ EqOn F φ (ball 0 1) := by
    rw [← closure_ball _ one_ne_zero]
    apply hext
    intro ζ _ ε hε R hR
    obtain ⟨ρ, hρ, hdiam⟩ := exists_diam_image_ball_inter_sphere_le (ζ := ζ) hd hi hb hε hR
    exact ⟨ρ, hρ, hb.subset (image_mono inter_subset_left), hdiam⟩
  obtain ⟨F, hc, heq⟩ := he
  exact ⟨F, hc, heq, image_sphere_eq_frontier_image_of_continuousOn_closedBall hd hi hc heq⟩

/-- For a bounded conformal disc image, local connectedness of the
complement is equivalent to uniform convergence on radii from inside. -/
theorem locallyConnectedSpace_compl_iff_tendstoUniformlyOn_radial_ball
    (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1))
    (hb : IsBounded (φ '' ball 0 1)) :
    LocallyConnectedSpace ↥((φ '' ball 0 1)ᶜ) ↔
      ∃ g : ℂ → ℂ, TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) g
        (𝓝[<] 1) (sphere 0 1) := by
  constructor
  · intro h
    obtain ⟨F, hc, he, -⟩ :=
      exists_continuousOn_closedBall_eqOn_of_locallyConnectedSpace_compl hd hi hb
    exact ⟨F, (tendstoUniformlyOn_radial_iff_exists_continuousOn_closedBall
      hd.continuousOn).mpr ⟨F, hc, he, fun _ _ ↦ rfl⟩⟩
  · rintro ⟨g, hg⟩
    obtain ⟨F, hc, he, -⟩ :=
      (tendstoUniformlyOn_radial_iff_exists_continuousOn_closedBall hd.continuousOn).mp hg
    have h : LocallyConnectedSpace (frontier (φ '' ball 0 1)ᶜ) := by
      rw [frontier_compl]
      exact locallyConnectedSpace_frontier_image_of_continuousOn_closedBall hd hi hc he
    exact locallyConnectedSpace_of_frontier
      (isOpen_image_of_differentiableOn_of_injOn isOpen_ball hd hi).isClosed_compl

end TopologyByExample
