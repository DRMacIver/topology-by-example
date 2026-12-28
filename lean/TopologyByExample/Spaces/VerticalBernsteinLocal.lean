/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinBalls
public import TopologyByExample.Spaces.VerticalBernsteinConnected

/-!
# Connected open patches of a section

Lift connected open sets from the base, cutting the fibres with a common ball.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein Metric

variable {X : Set V} {S : Set ℂ}

theorem section_local (h : Bernstein X) :
    LocallyConnectedSpace (sectionSet X S) ↔ LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected,
    locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  constructor
  · intro hy z U hu
    obtain ⟨x, rfl⟩ := onto_project h z
    obtain ⟨W, hw, ho, hx, hc⟩ := hy x _ (continuous_project.continuousAt.preimage_mem_nhds hu)
    exact ⟨_, image_subset_iff.mpr hw, open_project h _ ho,
      mem_image_of_mem _ hx, hc.image project continuous_project.continuousOn⟩
  · intro hs x U hu
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨Z, hz, ho, hx, hc⟩ := hs (project x) _ (ball_mem_nhds _ hr)
    let W : Set (sectionSet X S) := {p | p.val.2 ∈ ball x.val.2 r}
    have hw : IsOpen W := isOpen_ball.preimage continuous_subtypeVal.snd
    have hv (z : S) : IsPreconnected (into (X := X) z ⁻¹' W) := by
      have := fibre_ball h z.val x.val.2 hr
      exact isPreconnected_iff_preconnectedSpace.mpr
        (RadialMore.connected (X := (Subtype.val ⁻¹' ball x.val.2 r : Set (fibre X z.val))))
    have he : Z ⊆ project '' W := by
      intro z _
      obtain ⟨v, hv, hh⟩ := (fibre_dense h z.val).inter_open_nonempty (ball x.val.2 r)
        isOpen_ball ⟨_, mem_ball_self hr⟩
      exact ⟨into z ⟨v, hh⟩, hv, rfl⟩
    have hy : x ∈ project ⁻¹' Z ∩ W := ⟨hx, mem_ball_self hr⟩
    refine ⟨_, ?_, (ho.preimage continuous_project).inter hw, hy,
      ⟨⟨x, hy⟩, connected_patch h hc.isPreconnected hw he hv⟩⟩
    rintro y ⟨hh, hm⟩
    apply hsub
    change dist y.val x.val < r
    rw [Prod.dist_eq]
    exact max_lt (hz hh) hm

end TopologyByExample.VerticalBernstein
