/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Schedule
public import TopologyByExample.Spaces.CarpetPolygon.Quotient

/-!
# Coordinate systems for the matching construction

Three parameter maps suffice. On two marked disks use identity charts. On a
matched annulus use its changing plane homeomorphism. On the quotient use the
inverse radial map away from the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

variable {A : Set P} {x : P} {n : ℕ}

theorem Level.marked_region (L : Level {x} n) (hx : L.H x = o) :
    L.H '' L.region = interior L.image \ {o} := by
  rw [Native.region, image_sdiff L.H.injective, image_singleton, hx, L.interior_image]

namespace Placement

/-- Identity coordinates on a marked disk with the marked point omitted. -/
def disk (L : Level {x} n) (hx : L.H x = o) (he : L.image = A) :
    Placement L (interior A \ {o}) id where
  back := id
  inverse _ _ := rfl
  regular := RegularOn.mono L.regular (subset_univ _)
  continuous := L.H.continuous.continuousOn
  image := by simpa [he] using L.marked_region hx

/-- Inverse ambient coordinates on the source of an annulus matching. -/
def source (L : Level ∅ n) (g : P ≃ₜ P) (hg : Regular g) (he : L.image = g '' A) :
    Placement L (interior A) g where
  back := g.symm
  inverse z _ := g.apply_symm_apply (L.H z)
  regular := RegularOn.mono (L.regular.trans hg.symm) (subset_univ _)
  continuous := (g.symm.continuous.comp L.H.continuous).continuousOn
  image := by
    rw [image_comp, Native.region, sdiff_empty, ← L.interior_image, he, ← g.image_interior]
    rw [← image_comp]
    have h : g.symm ∘ g = id := funext g.symm_apply_apply
    rw [h, image_id]

/-- Inverse radial coordinates on the collapsed side of the matching. -/
def target (L : Level {x} n) (hx : L.H x = o) (ha : A ⊆ annulus) (he : L.image = q '' A) :
    Placement L (interior A) q where
  back := CarpetPolygon.back
  inverse z hz := by
    have hv : L.H z ∈ L.H '' L.region := mem_image_of_mem _ hz
    rw [L.marked_region hx, he] at hv
    exact q_back (q_maps.image_subset ((image_mono ha) (interior_subset hv.1))) hv.2
  regular := by
    apply RegularOn.comp (h := CarpetPolygon.back) (f := L.H) regular_back
      (RegularOn.mono L.regular (subset_univ _))
    change L.region ⊆ L.H ⁻¹' outer.disk
    rw [← image_subset_iff, L.marked_region hx, he]
    exact sdiff_subset.trans (interior_subset.trans
      ((image_mono ha).trans q_maps.image_subset))
  continuous := by
    intro z hz
    have hn : L.H z ≠ o := fun h ↦
      hz.2 (L.H.injective (h.trans hx.symm))
    exact ((back_continuousAt hn).comp L.H.continuous.continuousAt).continuousWithinAt
  image := by
    rw [image_comp, L.marked_region hx, he]
    refine Subset.antisymm (image_subset_iff.mpr fun _ hz ↦ back_expand ha hz) ?_
    intro z hz
    exact ⟨q z, q_expand ha hz, back_q (ha (interior_subset hz))
      ((interior_annulus.mp (interior_mono ha hz)).2.ne)⟩

end Placement

end TopologyByExample.CarpetMatching
