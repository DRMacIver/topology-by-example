/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Coherence of retracts

A section followed by saturation lifts compact saturated subsets of a
retract. The retraction recovers their binary intersections exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every retract of a coherent space is coherent. -/
theorem coherentSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (h : Function.LeftInverse r s) [CoherentSpace Y] :
    CoherentSpace X where
  isCompact_inter K L hk hks hl hls := by
    have lift {A : Set X} (ha : IsSaturated A) {y : Y}
        (hy : y ∈ saturation (s '' A)) : r y ∈ A := by
      obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := mem_saturation_iff.mp hy
      exact isSaturated_iff_forall_specLE.mp ha x hx _ (by simpa only [h x] using hxy.map hr)
    have he : r '' (saturation (s '' K) ∩ saturation (s '' L)) = K ∩ L := by
      refine Subset.antisymm (image_subset_iff.mpr fun _ hy ↦ ⟨lift hks hy.1, lift hls hy.2⟩)
        fun x hx ↦ ⟨s x, ⟨?_, ?_⟩, h x⟩
      · exact subset_saturation _ (mem_image_of_mem _ hx.1)
      · exact subset_saturation _ (mem_image_of_mem _ hx.2)
    rw [← he]
    exact (CoherentSpace.isCompact_inter _ _ (IsCompact.saturation (hk.image hs))
      (isSaturated_saturation _) (IsCompact.saturation (hl.image hs))
      (isSaturated_saturation _)).image hr

/-- Coherence of a countable power implies coherence of its factor. -/
theorem coherentSpace_of_countablePower (h : CoherentSpace (ℕ → X)) : CoherentSpace X :=
  coherentSpace_of_retract (fun x _ ↦ x) (fun f ↦ f 0) (continuous_pi fun _ ↦ continuous_id)
    (continuous_apply 0) (fun _ ↦ rfl)

/-- Both arms of a coherent closed-point wedge are coherent. -/
theorem ClosedPointWedge.reflectCoherent [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    (h : CoherentSpace (ClosedPointWedge X Y)) : CoherentSpace X ∧ CoherentSpace Y := by
  let a := ClosedPointWedge.canonicalBasepoint hx
  let b := ClosedPointWedge.canonicalBasepoint hy
  have : CoherentSpace (WedgeAt X Y a b) :=
    (Homeomorph.coherentSpace_iff ClosedPointWedge.equivWedgeAt).mp h
  exact ⟨coherentSpace_of_retract (WedgeAt.inl (x₀ := a) (y₀ := b)) WedgeAt.retractLeft
    WedgeAt.continuous_inl WedgeAt.continuous_retractLeft WedgeAt.retractLeft_inl,
    coherentSpace_of_retract (WedgeAt.inr (x₀ := a) (y₀ := b)) WedgeAt.retractRight
    WedgeAt.continuous_inr WedgeAt.continuous_retractRight WedgeAt.retractRight_inr⟩

end TopologyByExample
