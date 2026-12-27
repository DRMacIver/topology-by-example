/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierCut
public import TopologyByExample.Theorems.PlaneTopology.FrontierImage
import TauCetiPlane.Topology.ClusterSet

/-!
# Extending maps with small crosscuts

For a continuous open injection into a planar domain with locally connected
complement, small image crosscuts near each boundary point suffice for a
continuous extension. The source can be any metric space. A crosscut here
means the intersection with a metric sphere, with no requirement that it
be connected or even nonempty.

Two fixed interior points witness that the image of the far side cannot be
small. Hence the image of the near side is small, giving the Cauchy criterion
for the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Metric Set

namespace TopologyByExample

/-- An open injection with arbitrarily small image crosscuts extends
continuously to the closure if its image has compact frontier and locally
connected complement. -/
theorem exists_continuousOn_closure_eqOn_of_small_crosscuts
    {X : Type*} [MetricSpace X] {U : Set X} {f : X → ℂ}
    (ho : IsOpen U) (hu : IsPreconnected U) (hc : ContinuousOn f U)
    (hi : InjOn f U) (hop : ∀ V ⊆ U, IsOpen V → IsOpen (f '' V))
    (hf : IsCompact (frontier (f '' U))) [LocallyConnectedSpace ↥((f '' U)ᶜ)]
    (hcut : ∀ ζ ∈ frontier U, ∀ ε > 0, ∀ R > 0, ∃ ρ ∈ Ioo 0 R,
      IsBounded (f '' (U ∩ sphere ζ ρ)) ∧ diam (f '' (U ∩ sphere ζ ρ)) ≤ ε) :
    ∃ F : X → ℂ, ContinuousOn F (closure U) ∧ EqOn F f U := by
  refine TauCeti.exists_continuousOn_closure_eqOn_of_forall_exists hc fun ζ hζ ε hε ↦ ?_
  rcases U.subsingleton_or_nontrivial with hs | ⟨x, hx, y, hy, hxy⟩
  · refine ⟨1, zero_lt_one, fun x hx y hy ↦ ?_⟩
    rw [hs hx.1 hy.1, dist_self]
    exact hε.le
  have hζU : ζ ∉ U := (ho.frontier_eq ▸ hζ : ζ ∈ closure U \ U).2
  have hR := lt_min (dist_pos.mpr (ne_of_mem_of_not_mem hx hζU))
    (dist_pos.mpr (ne_of_mem_of_not_mem hy hζU))
  have hd := dist_pos.mpr ((hi.ne_iff hx hy).mpr hxy)
  obtain ⟨δ, hδ, hside⟩ := exists_small_side_of_locallyConnectedSpace_compl
    (hop _ Subset.rfl ho) (hu.image f hc) hf (lt_min hε (half_pos hd))
  obtain ⟨ρ, hρ, hb, hdia⟩ := hcut ζ hζ _ (half_pos hδ) _ hR
  let A := f '' (U ∩ ball ζ ρ)
  have hfront : f '' U ∩ frontier A ⊆ f '' (U ∩ sphere ζ ρ) :=
    (inter_frontier_image_inter_subset ho hi hop _).trans
      (image_mono (inter_subset_inter_right _ frontier_ball_subset_sphere))
  have hfar (z : X) (hz : z ∈ U) (hzρ : ρ < dist z ζ) : f z ∈ f '' U \ A := by
    refine ⟨mem_image_of_mem _ hz, ?_⟩
    rintro ⟨w, hw, he⟩
    exact hzρ.not_ge ((hi hw.1 hz he) ▸ (mem_ball.mp hw.2).le)
  have hsmall : IsBounded A ∧ diam A ≤ min ε (dist (f x) (f y) / 2) := by
    refine (hside A (image_mono inter_subset_left) (hb.subset hfront)
      (((diam_mono hfront hb).trans hdia).trans_lt (half_lt_self hδ))).resolve_right ?_
    rintro ⟨hbound, hdiam⟩
    have he := dist_le_diam_of_mem hbound (hfar x hx (lt_min_iff.mp hρ.2).1)
      (hfar y hy (lt_min_iff.mp hρ.2).2)
    exact (half_lt_self hd).not_ge ((he.trans hdiam).trans (min_le_right ..))
  exact ⟨ρ, hρ.1, fun _ hp _ hq ↦
    (dist_le_diam_of_mem hsmall.1 (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)).trans
      (hsmall.2.trans (min_le_left ..))⟩

end TopologyByExample
