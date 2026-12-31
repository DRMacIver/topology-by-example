/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCompactInverse
public import TopologyByExample.Theorems.SurfaceCollarSide
public import TopologyByExample.Theorems.SurfaceLoopCoordinate

/-!
# An exterior collar in smooth coordinates

A smooth plane map taking a level circle bijectively to the unit
circle embeds an exterior collar in the atlas. Choose the exterior
side by inverting the target if needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

namespace Atlas

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {F : X → ℂ} {x : X} {J : ℂ → ℂ}

theorem RegularAt.post (h : A.RegularAt F x) (hj : Regular J (F x)) :
    A.RegularAt (J ∘ F) x := by
  obtain ⟨e, he, hr⟩ := h
  have h' : Regular J ((F ∘ e.symm) (e x)) := by
    rw [comp_apply, e.left_inv (admits_source he)]
    exact hj
  exact ⟨e, he, h'.comp hr⟩

variable {B : Atlas ℂ} {f : ℂ → ℝ} {φ : ℂ ≃ₜ ℂ}

theorem Level.collar (h : B.Level f (loop φ)) :
    ∃ (r : ℝ) (G : ℂ → ℂ), 1 < r ∧ CollarMap r (G ∘ φ) ∧
      ∀ z ∈ Surface.collar r, B.RegularAt G (φ z) := by
  obtain ⟨F, hb, hr⟩ := h.loop_coordinate
  obtain ⟨U, ho, hu, hi, hr'⟩ := regular_neighbourhood (isCompact_loop φ) hb.injOn hr
  let V := U ∩ interior {x | F x ≠ 0}
  have hv : loop φ ⊆ V := by
    intro x hx
    have hn : F x ≠ 0 := Circle.coe_ne_zero (⟨F x, hb.mapsTo hx⟩ : Circle)
    exact ⟨hu hx, mem_interior_iff_mem_nhds.mpr ((hr x hx).continuousAt.eventually_ne hn)⟩
  obtain ⟨r, hR, hs⟩ := exists_collar ((ho.inter isOpen_interior).preimage φ.continuous)
    (image_subset_iff.mp hv)
  have hm : MapsTo φ (Surface.collar r) U := fun _ hz ↦ (hs hz).1
  have hc : ContinuousOn F U := fun z hz ↦ (hr' z hz).continuousAt.continuousWithinAt
  have hb' : BijOn φ (sphere 0 1) (loop φ) := φ.injective.injOn.bijOn_image
  obtain ⟨J, hJ, hJ'⟩ := choose_side hR (hb.comp hb') (hi.comp φ.injective.injOn hm)
    (hc.comp φ.continuous.continuousOn hm) (fun _ hz ↦ interior_subset (hs hz).2)
  exact ⟨r, J ∘ F, hR, hJ, fun z hz ↦ (hr' _ (hm hz)).post (hJ' z hz)⟩

end Atlas

end TopologyByExample.FixedPointIndex.Surface
