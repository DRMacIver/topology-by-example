/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Annulus
public import TopologyByExample.Spaces.CarpetPolygon.Regions
import Mathlib.Tactic.Linarith

/-!
# The radial quotient away from the collapsed rim

Restricted to the interiors and away from the image of the outer rim, the quotient
and the radial inverse give mutually inverse local charts. Removing a subset of the
annulus interior removes exactly its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

variable {x y : P} {B S : Set P}

private theorem reversal_generated : Generated (axis reversal) := by
  let k := (Homeomorph.refl ℝ).prodCongr reversal
  have h : Vertical (k.trans flipY) := by
    refine ⟨fun _ ↦ rfl, ?_⟩
    intro a u v huv
    change -reversal u < -reversal v
    rw [reversal_apply, reversal_apply]
    linarith
  have he : k = (k.trans flipY).trans flipY := by
    ext x
    · rfl
    · exact (neg_neg _).symm
  have hk : Generated k := he ▸ ((Generated.vertical h).trans (.rigid flipY_isometry))
  exact (generated_exchange.trans hk).trans generated_exchange

theorem regular_back : RegularOn back outer.disk := by
  apply radial_regularOn (h := reversal.symm)
  · exact reversal_generated.symm
  intro x hx _
  rw [reversal_symm]
  linarith [show dist x o ≤ 1 / 2 from hx]

theorem interior_annulus :
    x ∈ interior annulus ↔ 1 / 6 < dist x o ∧ dist x o < 1 / 2 := by
  rw [annulus, interiors (finite_singleton _)]
  simp [outer, centre, Square.hole, Square.disk, and_comm]

theorem q_nonzero (hx : x ∈ interior annulus) : q x ≠ o := by
  have h := (interior_annulus.mp hx).2
  exact mt (q_eq (interior_subset hx)).mp h.ne

theorem q_maps_interior (hx : x ∈ interior annulus) : q x ∈ outer.hole := by
  change dist (q x) o < 1 / 2
  rw [q_dist (interior_subset hx)]
  linarith [(interior_annulus.mp hx).1]

theorem back_maps_interior (hy : y ∈ outer.hole) (hne : y ≠ o) :
    back y ∈ interior annulus := by
  rw [interior_annulus, back_dist (outer.hole_subset hy) hne]
  change dist y o < 1 / 2 at hy
  constructor <;> linarith [dist_pos.mpr hne]

theorem q_expand (h : B ⊆ annulus) (hx : x ∈ interior B) :
    q x ∈ interior (q '' B) \ {o} := by
  have hv := interior_mono h hx
  have hn := q_nonzero hv
  have hb := back_q (interior_subset hv) ((interior_annulus.mp hv).2.ne)
  refine ⟨mem_interior_iff_mem_nhds.mpr ?_, hn⟩
  have hm : B ∈ 𝓝 (back (q x)) := by rwa [hb, ← mem_interior_iff_mem_nhds]
  filter_upwards [(back_continuousAt hn).preimage_mem_nhds hm,
    outer.open_hole.mem_nhds (q_maps_interior hv), isOpen_compl_singleton.mem_nhds hn]
    with z hz hz' hz''
  exact ⟨_, hz, q_back (outer.hole_subset hz') hz''⟩

theorem back_expand (h : B ⊆ annulus) (hy : y ∈ interior (q '' B) \ {o}) :
    back y ∈ interior B := by
  have hv : y ∈ outer.hole := by
    rw [← outer.interior_disk]
    exact interior_mono ((image_mono h).trans q_maps.image_subset) hy.1
  have hx := back_maps_interior hv hy.2
  have hm : q '' B ∈ 𝓝 (q (back y)) := by
    rw [q_back (outer.hole_subset hv) hy.2, ← mem_interior_iff_mem_nhds]
    exact hy.1
  have hc := q_continuousAt (off_centre (interior_subset hx))
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [hc.preimage_mem_nhds hm, isOpen_interior.mem_nhds hx] with z hz hz'
  obtain ⟨w, hw, he⟩ := hz
  rcases q_fibre (h hw) (interior_subset hz') he with rfl | hd
  · exact hw
  exact ((interior_annulus.mp hz').2.ne hd.2).elim

theorem q_remove (h : B ⊆ annulus) (hs : S ⊆ interior B) :
    q '' (B \ S) = q '' B \ q '' S := by
  ext y
  constructor
  · rintro ⟨z, ⟨hz, hn⟩, rfl⟩
    refine ⟨mem_image_of_mem q hz, ?_⟩
    rintro ⟨w, hw, he⟩
    have hw' := interior_mono h (hs hw)
    rcases q_fibre (interior_subset hw') (h hz) he with rfl | he'
    · exact hn hw
    exact (interior_annulus.mp hw').2.ne he'.1
  · rintro ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, fun h ↦ hn (mem_image_of_mem q h)⟩, rfl⟩

end TopologyByExample.CarpetPolygon
